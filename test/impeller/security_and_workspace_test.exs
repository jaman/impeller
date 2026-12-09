defmodule Impeller.SecurityAndWorkspaceTest do
  use ExUnit.Case, async: false

  alias Impeller.{Blender, Error, Ops, Ref, Sandbox, Session, Transaction, Workspace}

  describe "Impeller.Sandbox path jailing" do
    test "validates workspace identifiers and blocks traversal and symlink escapes" do
      assert {:ok, "studio-project_01"} = Sandbox.validate_workspace_id("studio-project_01")
      assert {:error, %Error{kind: :security_violation}} = Sandbox.validate_workspace_id("../etc")
      assert {:error, %Error{kind: :security_violation}} = Sandbox.validate_workspace_id("a/b")
      assert {:error, %Error{kind: :security_violation}} = Sandbox.validate_workspace_id("")

      tmp_base =
        Path.join(System.tmp_dir!(), "impeller_jail_#{System.unique_integer([:positive])}")

      ws_dir = Path.join(tmp_base, "ws")
      outside_dir = Path.join(tmp_base, "outside")
      File.mkdir_p!(ws_dir)
      File.mkdir_p!(outside_dir)
      on_exit(fn -> File.rm_rf(tmp_base) end)

      assert {:ok, safe} = Sandbox.resolve_path(ws_dir, "exports/model.glb")
      assert String.ends_with?(safe, "/ws/exports/model.glb")

      assert {:error, %Error{kind: :security_violation}} =
               Sandbox.resolve_path(ws_dir, "../outside/secret.glb")

      assert {:error, %Error{kind: :security_violation}} =
               Sandbox.resolve_path(ws_dir, "/etc/passwd")

      assert {:error, %Error{kind: :security_violation}} =
               Sandbox.resolve_path(ws_dir, "bad\0name.glb")

      symlink_path = Path.join(ws_dir, "escape_link")
      :ok = File.ln_s(outside_dir, symlink_path)

      assert {:error, %Error{kind: :security_violation}} =
               Sandbox.resolve_path(ws_dir, "escape_link/secret.glb")
    end
  end

  describe "C-level sandbox enforcement" do
    test "blocks disallowed imports, dunder escapes, and out-of-jail filepaths directly in C" do
      ws_dir =
        Path.join(System.tmp_dir!(), "impeller_csandbox_#{System.unique_integer([:positive])}")

      File.mkdir_p!(ws_dir)
      on_exit(fn -> File.rm_rf(ws_dir) end)

      session =
        start_supervised!(
          {Session, mode: :headless, sandbox: true, workspace_dir: ws_dir},
          id: :sandboxed_session
        )

      assert {:ok, %Ref{} = bpy} = Impeller.import_module(session, "bpy")
      assert {:ok, %Ref{}} = Impeller.import_module(session, "math")

      assert {:error, %Error{kind: :security_violation}} = Impeller.import_module(session, "os")

      assert {:error, %Error{kind: :security_violation}} =
               Impeller.import_module(session, "subprocess")

      assert {:error, %Error{kind: :security_violation}} =
               Impeller.import_module(session, "builtins")

      assert {:error, %Error{kind: :security_violation}} =
               Impeller.getattr(bpy, "__class__")

      assert {:error, %Error{kind: :security_violation}} =
               Impeller.getattr(bpy, "__dict__")

      outside_blend = Path.join(System.tmp_dir!(), "impeller_escape_attempt.blend")

      assert {:error, %Error{kind: :security_violation}} =
               Impeller.op(session, :wm, :save_as_mainfile, filepath: outside_blend)

      refute File.exists?(outside_blend)

      inside_blend = Path.join(ws_dir, "allowed.blend")
      assert {:ok, status} = Impeller.op(session, :wm, :save_as_mainfile, filepath: inside_blend)
      assert MapSet.member?(status, "FINISHED")
      assert File.regular?(inside_blend)
    end
  end

  describe "per-client handle ownership and auto-GC in live multi-client mode" do
    test "isolates handles per client, enforces 0600 socket mode, and frees handles on disconnect" do
      sock_path =
        Path.join(System.tmp_dir!(), "impeller_own_#{System.unique_integer([:positive])}.sock")

      port = spawn_live_blender(["--socket", sock_path])

      on_exit(fn ->
        close_port(port)
        File.rm(sock_path)
      end)

      assert :ok = wait_for_ready_line(port, "IMPELLER_LIVE_READY unix")

      %File.Stat{mode: mode} = File.stat!(sock_path)
      assert Bitwise.band(mode, 0o777) == 0o600

      {:ok, client_a} = Impeller.connect_live(socket: sock_path)
      client_b = start_supervised!({Session, mode: :live, socket: sock_path}, id: :own_b)

      assert {:ok, %Ref{} = bpy_a} = Impeller.import_module(client_a, "bpy")
      assert {:ok, %Ref{} = data_a} = Impeller.getattr(bpy_a, :data)
      assert {:ok, %Ref{} = bpy_b} = Impeller.import_module(client_b, "bpy")

      stolen_ref = %Ref{data_a | session: client_b}

      assert {:error, %Error{kind: :unauthorized_handle}} =
               Impeller.getattr(stolen_ref, :objects)

      assert {:ok, stats_before} = Impeller.stats(client_b)
      assert stats_before.active_handles >= 3

      assert :ok = Impeller.stop(client_a)
      wait_until_handles_drop(client_b, stats_before.active_handles, 30)

      assert {:ok, stats_after} = Impeller.stats(client_b)
      assert stats_after.active_handles < stats_before.active_handles
      assert {:ok, %Ref{}} = Impeller.getattr(bpy_b, :data)
    end
  end

  describe "Impeller.Workspace process isolation, opt-in RBAC, hibernation, and timeout recovery" do
    test "isolates private workspaces, enforces viewer/editor RBAC, hibernates, and recovers on timeout" do
      root_dir =
        Path.join(System.tmp_dir!(), "impeller_ws_root_#{System.unique_integer([:positive])}")

      on_exit(fn -> File.rm_rf(root_dir) end)

      test_pid = self()
      manager = :"impeller_ws_mgr_#{System.unique_integer([:positive])}"

      start_supervised!(
        {Workspace,
         name: manager, root_dir: root_dir, on_event: fn ev -> send(test_pid, {:ws_event, ev}) end}
      )

      assert {:ok, _} = Workspace.create(manager, "alice_studio", owner: "alice")
      assert {:ok, _} = Workspace.create(manager, "bob_studio", owner: "bob")

      assert {:ok, alice_info} = Workspace.info(manager, "alice_studio", "alice")
      assert {:ok, bob_info} = Workspace.info(manager, "bob_studio", "bob")
      assert is_integer(alice_info.os_pid)
      assert is_integer(bob_info.os_pid)
      assert alice_info.os_pid != bob_info.os_pid

      assert {:error, %Error{kind: :unauthorized}} =
               Workspace.object_names(manager, "alice_studio", "bob")

      assert {:error, %Error{kind: :unauthorized}} =
               Workspace.op(manager, "alice_studio", "bob", :mesh, :primitive_cube_add)

      assert {:ok, _} =
               Workspace.op(manager, "alice_studio", "alice", :mesh, :primitive_cube_add,
                 size: 2.0
               )

      assert {:ok, ["Cube"]} = Workspace.object_names(manager, "alice_studio", "alice")
      assert {:ok, []} = Workspace.object_names(manager, "bob_studio", "bob")

      assert :ok = Workspace.invite(manager, "alice_studio", "alice", "bob", role: :viewer)

      assert_receive {:ws_event,
                      %{workspace_id: "alice_studio", actor: "alice", action: :member_invited}}

      assert {:ok, ["Cube"]} = Workspace.object_names(manager, "alice_studio", "bob")
      assert {:ok, 8} = Workspace.vertex_count(manager, "alice_studio", "bob", "Cube")

      assert {:error, %Error{kind: :unauthorized}} =
               Workspace.op(manager, "alice_studio", "bob", :mesh, :primitive_uv_sphere_add)

      assert {:error, %Error{kind: :unauthorized}} =
               Workspace.export_glb(manager, "alice_studio", "bob", "nope.glb")

      assert :ok = Workspace.invite(manager, "alice_studio", "alice", "bob", role: :editor)

      assert {:ok, _} =
               Workspace.transaction(manager, "alice_studio", "bob", [], fn tx ->
                 tx
                 |> Ops.Mesh.tx_primitive_ico_sphere_add(subdivisions: 2)
                 |> Transaction.get_path(:bpy, [:context, :active_object], as: :ico)
                 |> Transaction.setattr(:ico, :name, "CollabSphere")
               end)

      assert_receive {:ws_event,
                      %{workspace_id: "alice_studio", actor: "bob", action: :transaction}}

      assert {:ok, names} = Workspace.object_names(manager, "alice_studio", "alice")
      assert Enum.sort(names) == ["CollabSphere", "Cube"]

      assert {:error, %Error{kind: :security_violation}} =
               Workspace.transaction(manager, "alice_studio", "bob", [], fn tx ->
                 Transaction.import_module(tx, "os")
               end)

      assert {:error, %Error{kind: :security_violation}} =
               Workspace.export_glb(manager, "alice_studio", "bob", "../escape.glb")

      assert {:ok, exp_status} =
               Workspace.export_glb(manager, "alice_studio", "bob", "exports/collab.glb")

      assert MapSet.member?(exp_status, "FINISHED")
      assert File.regular?(Path.join([root_dir, "alice_studio", "exports", "collab.glb"]))

      assert {:error, %Error{kind: :unauthorized}} =
               Workspace.invite(manager, "alice_studio", "bob", "mallory", role: :editor)

      assert :ok = Workspace.hibernate(manager, "alice_studio", "alice")

      assert {:ok, %{status: :hibernated, os_pid: nil}} =
               Workspace.info(manager, "alice_studio", "alice")

      assert {:ok, restored_names} = Workspace.object_names(manager, "alice_studio", "bob")
      assert Enum.sort(restored_names) == ["CollabSphere", "Cube"]

      assert {:ok, %{status: :active, os_pid: woken_pid}} =
               Workspace.info(manager, "alice_studio", "alice")

      assert is_integer(woken_pid) and woken_pid != alice_info.os_pid

      assert :ok = Workspace.revoke(manager, "alice_studio", "alice", "bob")

      assert {:error, %Error{kind: :unauthorized}} =
               Workspace.object_names(manager, "alice_studio", "bob")

      assert {:ok, _} =
               Workspace.create(manager, "timeout_ws",
                 owner: "alice",
                 job_timeout_ms: 400,
                 session_opts: [allowed_modules: ["bpy", "time"]]
               )

      assert {:ok, %{os_pid: pid_before_hang}} = Workspace.info(manager, "timeout_ws", "alice")

      assert {:error, %Error{kind: :timeout}} =
               Workspace.transaction(manager, "timeout_ws", "alice", [], fn tx ->
                 tx
                 |> Transaction.import_module("time", as: :t)
                 |> Transaction.call_method(:t, :sleep, [5.0])
               end)

      assert {:ok, []} = Workspace.object_names(manager, "timeout_ws", "alice")
      assert {:ok, %{os_pid: pid_after_hang}} = Workspace.info(manager, "timeout_ws", "alice")
      assert is_integer(pid_after_hang) and pid_after_hang != pid_before_hang

      assert :ok = Workspace.destroy(manager, "alice_studio", "alice", delete_files: true)
      refute File.exists?(Path.join(root_dir, "alice_studio"))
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

  defp wait_until_handles_drop(session, previous_count, attempts) when attempts > 0 do
    case Impeller.stats(session) do
      {:ok, %{active_handles: count}} when count < previous_count ->
        :ok

      _ ->
        Process.sleep(30)
        wait_until_handles_drop(session, previous_count, attempts - 1)
    end
  end

  defp wait_until_handles_drop(_session, _previous_count, 0), do: :timeout

  defp close_port(port) do
    if Port.info(port) != nil, do: Port.close(port)
    :ok
  end
end
