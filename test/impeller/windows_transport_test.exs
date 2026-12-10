defmodule Impeller.WindowsTransportTest do
  use ExUnit.Case, async: true

  alias Impeller.{Blender, Protocol, Session}

  describe "headless transport selection" do
    test "selects :tcp on Windows and :unix on macOS and Linux" do
      assert Session.headless_transport({:win32, :nt}) == :tcp
      assert Session.headless_transport({:unix, :darwin}) == :unix
      assert Session.headless_transport({:unix, :linux}) == :unix
    end
  end

  describe "live endpoint resolution" do
    test "defaults to TCP loopback on Windows and Unix socket on macOS/Linux" do
      assert Blender.default_live_tcp() == {"127.0.0.1", 41_337}
      assert Blender.default_live_endpoint({:win32, :nt}) == {:tcp, "127.0.0.1", 41_337}

      assert Blender.default_live_endpoint({:unix, :darwin}) ==
               {:unix, Blender.default_live_socket()}

      assert Blender.default_live_endpoint({:unix, :linux}) ==
               {:unix, Blender.default_live_socket()}

      assert Session.resolve_live_endpoint([], {:win32, :nt}) == {:tcp, "127.0.0.1", 41_337}

      assert Session.resolve_live_endpoint([], {:unix, :darwin}) ==
               {:unix, Blender.default_live_socket()}

      assert Session.resolve_live_endpoint([host: "127.0.0.1", port: 50_123], {:unix, :darwin}) ==
               {:tcp, "127.0.0.1", 50_123}

      assert Session.resolve_live_endpoint([socket: "/tmp/custom.sock"], {:win32, :nt}) ==
               {:unix, "/tmp/custom.sock"}
    end
  end

  describe "Blender executable candidate discovery" do
    test "preserves macOS and Linux candidate paths unchanged" do
      expected = [
        "/Applications/Blender.app/Contents/MacOS/blender",
        "/usr/bin/blender",
        "/usr/local/bin/blender",
        "/snap/bin/blender"
      ]

      assert Blender.candidate_paths({:unix, :darwin}) == expected
      assert Blender.candidate_paths({:unix, :linux}) == expected
    end

    test "discovers Windows blender.exe installs via wildcard in descending version order" do
      test_pid = self()

      stub_wildcard = fn pattern ->
        send(test_pid, {:wildcard_pattern, pattern})

        [
          "C:/Program Files/Blender Foundation/Blender 4.2/blender.exe",
          "C:/Program Files/Blender Foundation/Blender 5.0/blender.exe",
          "C:/Program Files/Blender Foundation/Blender 4.3/blender.exe"
        ]
      end

      paths = Blender.candidate_paths({:win32, :nt}, stub_wildcard)

      assert_received {:wildcard_pattern,
                       "C:/Program Files/Blender Foundation/Blender */blender.exe"}

      assert paths == [
               "C:/Program Files/Blender Foundation/Blender 5.0/blender.exe",
               "C:/Program Files/Blender Foundation/Blender 4.3/blender.exe",
               "C:/Program Files/Blender Foundation/Blender 4.2/blender.exe"
             ]

      candidates =
        Blender.executable_candidates(
          [blender_bin: "D:/Tools/Blender/blender.exe"],
          {:win32, :nt},
          stub_wildcard
        )

      assert hd(candidates) == "D:/Tools/Blender/blender.exe"
      assert "C:/Program Files/Blender Foundation/Blender 5.0/blender.exe" in candidates
      refute "/Applications/Blender.app/Contents/MacOS/blender" in candidates
    end
  end

  describe "headless CLI argument construction" do
    test "builds Unix socket worker args on POSIX" do
      args = Session.build_headless_args({:unix, "/tmp/impeller_test.sock"}, [])

      assert "--background" in args
      assert "--factory-startup" in args
      assert "--disable-autoexec" in args
      assert "--socket" in args
      assert "/tmp/impeller_test.sock" in args
      refute "--port" in args
      refute "--host" in args
    end

    test "builds TCP loopback worker args for Windows headless transport" do
      args =
        Session.build_headless_args(
          {:tcp, "127.0.0.1", 54_321},
          sandbox: true,
          workspace_dir: "/tmp/ws_test",
          allowed_modules: ["bpy", "math"],
          factory_startup: false,
          disable_autoexec: false
        )

      assert "--background" in args
      refute "--factory-startup" in args
      refute "--disable-autoexec" in args
      refute "--socket" in args
      assert "--host" in args
      assert "127.0.0.1" in args
      assert "--port" in args
      assert "54321" in args
      assert "--sandbox" in args
      assert "--workspace-dir" in args
      assert "--allow-module" in args
    end
  end

  describe "headless TCP loopback bridge end-to-end" do
    test "connects headless_worker.py over loopback TCP and serves ETF commands" do
      {:ok, bin} = Blender.find_executable()

      {:ok, listen_sock} =
        :gen_tcp.listen(0, [
          :binary,
          {:ip, {127, 0, 0, 1}},
          {:packet, 4},
          {:active, false},
          {:reuseaddr, true}
        ])

      {:ok, tcp_port} = :inet.port(listen_sock)

      args = Session.build_headless_args({:tcp, "127.0.0.1", tcp_port}, [])

      port =
        Port.open({:spawn_executable, bin}, [
          :binary,
          :exit_status,
          :stderr_to_stdout,
          args: args
        ])

      on_exit(fn ->
        :gen_tcp.close(listen_sock)
        if Port.info(port) != nil, do: Port.close(port)
      end)

      assert {:ok, client_sock} = :gen_tcp.accept(listen_sock, 20_000)

      on_exit(fn -> :gen_tcp.close(client_sock) end)

      :ok = :gen_tcp.send(client_sock, Protocol.encode_frame(1, :ping))
      assert {:ok, frame} = :gen_tcp.recv(client_sock, 0, 10_000)
      assert {:ok, 1, {:ok, {:pong, 1}}} = Protocol.decode_frame(frame, self())

      :ok = :gen_tcp.send(client_sock, Protocol.encode_frame(2, :shutdown))
      assert {:ok, shutdown_frame} = :gen_tcp.recv(client_sock, 0, 10_000)
      assert {:ok, 2, {:ok, :ok}} = Protocol.decode_frame(shutdown_frame, self())
    end
  end
end
