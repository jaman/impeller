defmodule Impeller.LiveAndPoolTest do
  use ExUnit.Case, async: false

  alias Impeller.{Blender, Mesh, Ops, Pool, Scene}

  describe "live server mode (Unix socket and TCP)" do
    test "serves multiple Elixir clients over Unix socket via poll() loop" do
      sock_path =
        Path.join(System.tmp_dir!(), "impeller_live_#{System.unique_integer([:positive])}.sock")

      port = spawn_live_blender(["--socket", sock_path])

      on_exit(fn ->
        close_port(port)
        File.rm(sock_path)
      end)

      assert :ok = wait_for_ready_line(port, "IMPELLER_LIVE_READY unix")

      client_a =
        start_supervised!({Impeller.Session, mode: :live, socket: sock_path}, id: :live_a)

      client_b =
        start_supervised!({Impeller.Session, mode: :live, socket: sock_path}, id: :live_b)

      assert {:ok, {:pong, _}} = Impeller.ping(client_a)
      assert {:ok, {:pong, _}} = Impeller.ping(client_b)

      assert {:ok, _} = Scene.reset(client_a, use_empty: true)
      assert {:ok, _} = Ops.Mesh.primitive_ico_sphere_add(client_a, subdivisions: 2)
      assert {:ok, ["Icosphere"]} = Scene.object_names(client_b)
      assert {:ok, 42} = Mesh.vertex_count(client_b, "Icosphere")
    end

    test "serves live mode over TCP with ephemeral port" do
      port = spawn_live_blender(["--tcp-host", "127.0.0.1", "--tcp-port", "0"])
      on_exit(fn -> close_port(port) end)

      assert {:ok, bound_port} = wait_for_tcp_port(port)

      session =
        start_supervised!({Impeller.Session, mode: :live, host: "127.0.0.1", port: bound_port},
          id: :live_tcp
        )

      assert {:ok, {:pong, _}} = Impeller.ping(session)
      assert {:ok, _} = Scene.reset(session, use_empty: true)
      assert {:ok, _} = Ops.Mesh.primitive_cube_add(session, size: 3.0)
      assert {:ok, 8} = Mesh.vertex_count(session, "Cube")
    end

    test "allows reconnecting cleanly after graceful stop, abrupt kill, and Scene.reset/1" do
      sock_path =
        Path.join(System.tmp_dir!(), "impeller_reconn_#{System.unique_integer([:positive])}.sock")

      port = spawn_live_blender(["--socket", sock_path])

      on_exit(fn ->
        close_port(port)
        File.rm(sock_path)
      end)

      assert :ok = wait_for_ready_line(port, "IMPELLER_LIVE_READY unix")

      {:ok, first} = Impeller.connect_live(socket: sock_path)
      assert {:ok, _} = Scene.reset(first, use_empty: true)
      assert {:ok, _} = Ops.Mesh.primitive_cube_add(first, size: 2.0)
      assert :ok = Impeller.stop(first)

      {:ok, second} = Impeller.connect_live(socket: sock_path)
      assert {:ok, ["Cube"]} = Scene.object_names(second)
      Process.unlink(second)
      Process.exit(second, :kill)
      Process.sleep(50)

      third = start_supervised!({Impeller.Session, mode: :live, socket: sock_path}, id: :reconn_3)
      assert {:ok, {:pong, _}} = Impeller.ping(third)
      assert {:ok, ["Cube"]} = Scene.object_names(third)
    end

    test "returns {:error, %Impeller.Error{}} without crashing caller when socket is missing" do
      missing =
        Path.join(
          System.tmp_dir!(),
          "impeller_missing_#{System.unique_integer([:positive])}.sock"
        )

      assert {:error, %Impeller.Error{kind: :disconnected}} =
               Impeller.connect_live(socket: missing)
    end
  end

  describe "Impeller.Pool parallel batch execution and crash recovery" do
    test "executes concurrent batch jobs across workers and recovers from worker crashes" do
      pool = start_supervised!({Pool, size: 2})

      assert %{size: 2, workers: 2, available: 2} = Pool.status(pool)

      results =
        1..4
        |> Task.async_stream(
          fn idx ->
            Pool.run(pool, fn session ->
              {:ok, _} = Scene.reset(session, use_empty: true)

              {:ok, _} =
                Ops.Mesh.primitive_uv_sphere_add(session, segments: 8 + idx * 2, ring_count: 6)

              {:ok, count} = Mesh.vertex_count(session, "Sphere")
              {idx, count}
            end)
          end,
          timeout: 30_000
        )
        |> Enum.map(fn {:ok, res} -> res end)
        |> Map.new()

      assert map_size(results) == 4
      assert Enum.all?(Map.values(results), &(&1 > 0))

      victim =
        Pool.run(pool, fn session ->
          session
        end)

      Process.exit(victim, :kill)
      wait_until_pool_recovered(pool, 50)

      assert %{size: 2, workers: 2, available: 2} = Pool.status(pool)

      assert {:ok, {:pong, _}} =
               Pool.run(pool, fn session ->
                 Impeller.ping(session)
               end)
    end
  end

  defp spawn_live_blender(extra_flags) do
    {:ok, bin} = Blender.find_executable()

    args =
      [
        "--background",
        "--factory-startup",
        "--python",
        Blender.live_server_script(),
        "--",
        "--priv",
        Blender.priv_dir(),
        "--blocking-poll"
      ] ++ extra_flags

    Port.open({:spawn_executable, bin}, [
      :binary,
      :exit_status,
      :stderr_to_stdout,
      args: args
    ])
  end

  defp wait_for_ready_line(port, prefix, acc \\ "") do
    receive do
      {^port, {:data, chunk}} ->
        combined = acc <> chunk

        if String.contains?(combined, prefix) do
          :ok
        else
          wait_for_ready_line(port, prefix, combined)
        end

      {^port, {:exit_status, code}} ->
        {:error, {:exited, code, acc}}
    after
      15_000 ->
        {:error, {:timeout, acc}}
    end
  end

  defp wait_for_tcp_port(port, acc \\ "") do
    receive do
      {^port, {:data, chunk}} ->
        combined = acc <> chunk

        case Regex.run(~r/IMPELLER_LIVE_READY tcp [^:]+:(\d+)/, combined) do
          [_, port_str] -> {:ok, String.to_integer(port_str)}
          nil -> wait_for_tcp_port(port, combined)
        end

      {^port, {:exit_status, code}} ->
        {:error, {:exited, code, acc}}
    after
      15_000 ->
        {:error, {:timeout, acc}}
    end
  end

  defp wait_until_pool_recovered(pool, attempts) when attempts > 0 do
    case Pool.status(pool) do
      %{workers: 2, available: 2} ->
        :ok

      _ ->
        Process.sleep(100)
        wait_until_pool_recovered(pool, attempts - 1)
    end
  end

  defp wait_until_pool_recovered(_pool, 0), do: :timeout

  defp close_port(port) do
    if Port.info(port) != nil, do: Port.close(port)
    :ok
  end
end
