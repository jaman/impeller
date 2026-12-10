defmodule Impeller.Session do
  @moduledoc """
  `GenServer` owning a single ETF socket connection to Blender via `_impeller_bridge`.

  ## Modes

  - `:headless` (default) — spawns a `blender --background` child process via a
    `Port` over a per-session `0600` Unix domain socket on macOS/Linux, or an
    ephemeral `127.0.0.1` loopback TCP socket on Windows. If the BEAM exits, the
    worker detects `stdin` EOF and terminates cleanly with no orphan Blender processes.
  - `:live` — connects to a running Blender GUI with the *Impeller Live Bridge*
    addon enabled (Unix domain socket `~/.impeller/live.sock` on macOS/Linux, or
    TCP loopback `127.0.0.1:41337` on Windows and optionally on any OS).
    Connection failures return `{:error, %Impeller.Error{kind: :disconnected}}`
    without crashing the calling process.

  ## Supervision Example

      children = [
        {Impeller.Session,
         name: MyApp.Blender,
         mode: :headless,
         sandbox: true,
         workspace_dir: "/tmp/my_app_blender"}
      ]

      Supervisor.start_link(children, strategy: :one_for_one)

  ## Security Options (`:headless`)

  Pass `sandbox: true` and `workspace_dir: path` to enable the immutable C-level
  sandbox (module allowlist, dunder/escape-hatch blocking, C-level path jailing,
  and isolated `TMPDIR`). `--disable-autoexec` is enabled by default so embedded
  `.blend` scripts do not auto-run. Use `kill/1` to `SIGKILL` a hung worker.
  """

  use GenServer
  require Logger

  alias Impeller.{Blender, Error, Protocol}

  @default_call_timeout 30_000
  @default_startup_timeout 20_000
  @accept_poll_ms 100

  defstruct [
    :mode,
    :socket,
    :socket_path,
    :port,
    :os_pid,
    :next_req_id,
    :pending,
    :shutting_down,
    :log_output
  ]

  @doc """
  Starts a linked Blender session.

  Options:
  - `:mode` — `:headless` (default) or `:live`
  - `:name` — optional GenServer registration name
  - `:blender_bin` — explicit path to Blender executable (`:headless`)
  - `:factory_startup` — pass `--factory-startup` to headless Blender (default: `true`)
  - `:disable_autoexec` — pass `--disable-autoexec` to headless Blender (default: `true`)
  - `:sandbox` — enable immutable C-level sandbox in headless worker (default: `false`)
  - `:workspace_dir` — jailed directory for sandbox path validation and isolated `TMPDIR`
  - `:allowed_modules` — module allowlist when `:sandbox` is `true`
  - `:blender_args` — extra CLI flags passed to headless Blender (default: `[]`)
  - `:env` — extra `{key, value}` environment variables passed to headless Blender
  - `:startup_timeout` — milliseconds to wait for Blender startup/connect (default: `20_000`)
  - `:socket` — Unix socket path (`:live`, defaults to `~/.impeller/live.sock`)
  - `:host` / `:port` — TCP target (`:live`, overrides `:socket` when `:port` is set)
  - `:log_output` — log Blender stdout/stderr at debug level (default: `false`)
  """
  @spec start_link(keyword()) :: GenServer.on_start()
  def start_link(opts \\ []) do
    {gen_opts, session_opts} = Keyword.split(opts, [:name])
    mode = Keyword.get(session_opts, :mode, :headless)

    case mode do
      :live ->
        start_live_link(session_opts, gen_opts)

      :headless ->
        GenServer.start_link(__MODULE__, session_opts, gen_opts)
    end
  end

  @doc """
  Sends a raw protocol command tuple/atom to the Blender session and waits for its result.
  """
  @spec request(GenServer.server(), term(), timeout()) :: {:ok, term()} | {:error, Error.t()}
  def request(session, command, timeout \\ @default_call_timeout) do
    GenServer.call(session, {:request, command}, timeout)
  end

  @doc """
  Returns the OS PID of the underlying headless Blender process, or `nil` in `:live` mode.
  """
  @spec os_pid(GenServer.server()) :: pos_integer() | nil
  def os_pid(session) do
    GenServer.call(session, :os_pid)
  end

  @doc """
  Gracefully stops the Blender session and closes its socket/child process.
  """
  @spec stop(GenServer.server(), timeout()) :: :ok
  def stop(session, timeout \\ 5_000) do
    GenServer.stop(session, :normal, timeout)
  end

  @doc """
  Forcefully kills the underlying headless Blender OS process with `SIGKILL`
  and stops the session. Use when recovering from hung Blender operations.
  """
  @spec kill(GenServer.server()) :: :ok
  def kill(session) do
    case GenServer.whereis(session) do
      nil ->
        :ok

      pid ->
        GenServer.cast(pid, :force_kill)
        :ok
    end
  end

  @doc false
  @spec headless_transport(Blender.os_type()) :: :unix | :tcp
  def headless_transport(os_type \\ :os.type())
  def headless_transport({:win32, :nt}), do: :tcp
  def headless_transport(_os_type), do: :unix

  @doc false
  @spec build_headless_args({:unix, String.t()} | {:tcp, String.t(), pos_integer()}, keyword()) ::
          [String.t()]
  def build_headless_args(endpoint, opts \\ []) do
    factory_args =
      if Keyword.get(opts, :factory_startup, true), do: ["--factory-startup"], else: []

    autoexec_args =
      if Keyword.get(opts, :disable_autoexec, true), do: ["--disable-autoexec"], else: []

    extra_args = Keyword.get(opts, :blender_args, [])

    worker_args =
      ["--priv", Blender.priv_dir()] ++
        endpoint_worker_args(endpoint) ++
        build_sandbox_worker_args(opts)

    ["--background"] ++
      factory_args ++
      autoexec_args ++
      extra_args ++
      ["--python", Blender.headless_worker_script(), "--"] ++
      worker_args
  end

  @doc false
  @spec resolve_live_endpoint(keyword(), Blender.os_type()) ::
          {:unix, String.t()} | {:tcp, String.t(), pos_integer()}
  def resolve_live_endpoint(opts, os_type \\ :os.type()) do
    case Keyword.get(opts, :port) do
      port when is_integer(port) and port > 0 ->
        {:tcp, Keyword.get(opts, :host, "127.0.0.1"), port}

      nil ->
        case Keyword.get(opts, :socket) do
          path when is_binary(path) -> {:unix, Path.expand(path)}
          nil -> Blender.default_live_endpoint(os_type)
        end
    end
  end

  @impl true
  def init({:connected_live, socket, log_output}) do
    Process.flag(:trap_exit, true)

    state = %__MODULE__{
      mode: :live,
      socket: socket,
      socket_path: nil,
      port: nil,
      os_pid: nil,
      next_req_id: 1,
      pending: %{},
      shutting_down: false,
      log_output: log_output
    }

    {:ok, state}
  end

  def init(opts) do
    Process.flag(:trap_exit, true)
    mode = Keyword.get(opts, :mode, :headless)
    log_output = Keyword.get(opts, :log_output, false)

    case start_transport(mode, opts) do
      {:ok, transport} ->
        state = %__MODULE__{
          mode: mode,
          socket: transport.socket,
          socket_path: transport.socket_path,
          port: transport.port,
          os_pid: transport.os_pid,
          next_req_id: 1,
          pending: %{},
          shutting_down: false,
          log_output: log_output
        }

        {:ok, state}

      {:error, %Error{} = error} ->
        {:stop, error}
    end
  end

  @impl true
  def handle_call(:os_pid, _from, state) do
    {:reply, state.os_pid, state}
  end

  def handle_call({:request, _command}, _from, %__MODULE__{socket: nil} = state) do
    {:reply, {:error, %Error{kind: :disconnected, message: "session is disconnected"}}, state}
  end

  def handle_call({:request, command}, from, state) do
    req_id = state.next_req_id
    frame = Protocol.encode_frame(req_id, command)

    case :gen_tcp.send(state.socket, frame) do
      :ok ->
        pending = Map.put(state.pending, req_id, from)
        {:noreply, %{state | next_req_id: req_id + 1, pending: pending}}

      {:error, reason} ->
        error = %Error{kind: :disconnected, message: "socket send failed: #{inspect(reason)}"}
        {:reply, {:error, error}, state}
    end
  end

  @impl true
  def handle_cast(:force_kill, state) do
    kill_os_process(state.os_pid)
    fail_all_pending(state.pending, %Error{kind: :disconnected, message: "session force-killed"})
    cleanup_resources(state)
    {:stop, {:shutdown, :killed}, %{state | socket: nil, port: nil, os_pid: nil, pending: %{}}}
  end

  @impl true
  def handle_info({:tcp, socket, frame}, %__MODULE__{socket: socket} = state) do
    case Protocol.decode_frame(frame, self()) do
      {:ok, req_id, {:ok, value}} ->
        {reply_to, pending} = Map.pop(state.pending, req_id)
        maybe_reply(reply_to, {:ok, value})
        {:noreply, %{state | pending: pending}}

      {:ok, req_id, {:error, reason}} ->
        {reply_to, pending} = Map.pop(state.pending, req_id)
        maybe_reply(reply_to, {:error, Error.from_wire(reason)})
        {:noreply, %{state | pending: pending}}

      {:error, reason} ->
        Logger.warning("Impeller received invalid ETF frame: #{inspect(reason)}")
        {:noreply, state}
    end
  end

  def handle_info({:tcp_closed, socket}, %__MODULE__{socket: socket} = state) do
    handle_disconnect(state, "Blender bridge closed the connection")
  end

  def handle_info({:tcp_error, socket, reason}, %__MODULE__{socket: socket} = state) do
    handle_disconnect(state, "socket error: #{inspect(reason)}")
  end

  def handle_info({port, {:data, chunk}}, %__MODULE__{port: port} = state) do
    if state.log_output do
      Logger.debug("[Impeller/Blender] #{String.trim_trailing(chunk)}")
    end

    {:noreply, state}
  end

  def handle_info({port, {:exit_status, status}}, %__MODULE__{port: port} = state) do
    handle_disconnect(
      %{state | port: nil, os_pid: nil},
      "Blender headless worker exited with status #{status}"
    )
  end

  def handle_info({:EXIT, _pid, _reason}, state) do
    {:noreply, state}
  end

  @impl true
  def terminate(:normal, state) do
    send_shutdown_best_effort(state)
    fail_all_pending(state.pending, %Error{kind: :disconnected, message: "session stopped"})
    cleanup_resources(state)
    :ok
  end

  def terminate(:shutdown, state) do
    send_shutdown_best_effort(state)
    fail_all_pending(state.pending, %Error{kind: :disconnected, message: "session stopped"})
    cleanup_resources(state)
    :ok
  end

  def terminate(_reason, state) do
    kill_os_process(state.os_pid)
    cleanup_resources(state)
    :ok
  end

  defp handle_disconnect(%__MODULE__{shutting_down: true} = state, _message) do
    cleanup_resources(state)
    {:stop, :normal, %{state | socket: nil, port: nil, os_pid: nil}}
  end

  defp handle_disconnect(state, message) do
    error = %Error{kind: :disconnected, message: message}
    fail_all_pending(state.pending, error)
    cleanup_resources(state)

    {:stop, {:shutdown, :disconnected},
     %{state | socket: nil, port: nil, os_pid: nil, pending: %{}}}
  end

  defp start_live_link(session_opts, gen_opts) do
    log_output = Keyword.get(session_opts, :log_output, false)

    with {:ok, %{socket: socket}} <- start_transport(:live, session_opts),
         {:ok, pid} <-
           GenServer.start_link(__MODULE__, {:connected_live, socket, log_output}, gen_opts),
         :ok <- :gen_tcp.controlling_process(socket, pid),
         :ok <- :inet.setopts(socket, active: true) do
      {:ok, pid}
    else
      {:error, %Error{} = error} ->
        {:error, error}

      {:error, reason} ->
        {:error, reason}
    end
  end

  defp start_transport(:headless, opts) do
    timeout = Keyword.get(opts, :startup_timeout, @default_startup_timeout)

    with {:ok, blender_bin} <- Blender.find_executable(opts) do
      start_headless_transport(headless_transport(), blender_bin, opts, timeout)
    end
  end

  defp start_transport(:live, opts) do
    timeout = Keyword.get(opts, :startup_timeout, @default_startup_timeout)

    case resolve_live_endpoint(opts) do
      {:tcp, host, port} ->
        connect_tcp(String.to_charlist(host), port, timeout)

      {:unix, path} ->
        connect_unix(path, timeout)
    end
  end

  defp start_headless_transport(:unix, blender_bin, opts, timeout) do
    with {:ok, socket_path} <- allocate_socket_path(),
         {:ok, listen_sock} <- listen_unix(socket_path) do
      port = spawn_headless_blender(blender_bin, {:unix, socket_path}, opts)
      os_pid = extract_os_pid(port)
      deadline = System.monotonic_time(:millisecond) + timeout

      case accept_with_port_watch(listen_sock, port, deadline, []) do
        {:ok, client_sock} ->
          :gen_tcp.close(listen_sock)
          :ok = :inet.setopts(client_sock, active: true)
          {:ok, %{socket: client_sock, socket_path: socket_path, port: port, os_pid: os_pid}}

        {:error, %Error{} = error} ->
          :gen_tcp.close(listen_sock)
          kill_os_process(os_pid)
          close_port_safely(port)
          File.rm(socket_path)
          {:error, error}
      end
    end
  end

  defp start_headless_transport(:tcp, blender_bin, opts, timeout) do
    with {:ok, listen_sock, tcp_port} <- listen_tcp_loopback() do
      port = spawn_headless_blender(blender_bin, {:tcp, "127.0.0.1", tcp_port}, opts)
      os_pid = extract_os_pid(port)
      deadline = System.monotonic_time(:millisecond) + timeout

      case accept_with_port_watch(listen_sock, port, deadline, []) do
        {:ok, client_sock} ->
          :gen_tcp.close(listen_sock)
          :ok = :inet.setopts(client_sock, active: true)
          {:ok, %{socket: client_sock, socket_path: nil, port: port, os_pid: os_pid}}

        {:error, %Error{} = error} ->
          :gen_tcp.close(listen_sock)
          kill_os_process(os_pid)
          close_port_safely(port)
          {:error, error}
      end
    end
  end

  defp connect_unix(path, timeout) do
    tcp_opts = [:binary, {:packet, 4}, {:active, false}]

    case :gen_tcp.connect({:local, String.to_charlist(path)}, 0, tcp_opts, timeout) do
      {:ok, socket} ->
        {:ok, %{socket: socket, socket_path: nil, port: nil, os_pid: nil}}

      {:error, reason} ->
        {:error,
         %Error{
           kind: :disconnected,
           message: "failed to connect to live Blender socket #{path}: #{inspect(reason)}"
         }}
    end
  end

  defp connect_tcp(host, port, timeout) do
    tcp_opts = [:binary, {:packet, 4}, {:active, false}]

    case :gen_tcp.connect(host, port, tcp_opts, timeout) do
      {:ok, socket} ->
        {:ok, %{socket: socket, socket_path: nil, port: nil, os_pid: nil}}

      {:error, reason} ->
        {:error,
         %Error{
           kind: :disconnected,
           message: "failed to connect to live Blender at #{host}:#{port}: #{inspect(reason)}"
         }}
    end
  end

  defp allocate_socket_path do
    unique = :erlang.unique_integer([:positive, :monotonic])
    path = Path.join(System.tmp_dir!(), "impeller_#{System.pid()}_#{unique}.sock")
    File.rm(path)
    {:ok, path}
  end

  defp listen_unix(socket_path) do
    opts = [
      :binary,
      {:ifaddr, {:local, String.to_charlist(socket_path)}},
      {:packet, 4},
      {:active, false},
      {:reuseaddr, true}
    ]

    case :gen_tcp.listen(0, opts) do
      {:ok, listen_sock} ->
        File.chmod(socket_path, 0o600)
        {:ok, listen_sock}

      {:error, reason} ->
        {:error,
         %Error{
           kind: :startup_failed,
           message: "failed to bind unix socket #{socket_path}: #{inspect(reason)}"
         }}
    end
  end

  defp listen_tcp_loopback do
    with {:ok, listen_sock} <- open_tcp_listener(),
         {:ok, tcp_port} <- resolve_tcp_port(listen_sock) do
      {:ok, listen_sock, tcp_port}
    end
  end

  defp open_tcp_listener do
    opts = [
      :binary,
      {:ip, {127, 0, 0, 1}},
      {:packet, 4},
      {:active, false},
      {:reuseaddr, true}
    ]

    case :gen_tcp.listen(0, opts) do
      {:ok, listen_sock} ->
        {:ok, listen_sock}

      {:error, reason} ->
        {:error,
         %Error{
           kind: :startup_failed,
           message: "failed to bind loopback TCP socket: #{inspect(reason)}"
         }}
    end
  end

  defp resolve_tcp_port(listen_sock) do
    case :inet.port(listen_sock) do
      {:ok, tcp_port} ->
        {:ok, tcp_port}

      {:error, reason} ->
        :gen_tcp.close(listen_sock)

        {:error,
         %Error{
           kind: :startup_failed,
           message: "failed to inspect loopback TCP port: #{inspect(reason)}"
         }}
    end
  end

  defp spawn_headless_blender(blender_bin, endpoint, opts) do
    args = build_headless_args(endpoint, opts)
    env = build_headless_env(opts)

    port_opts = [
      :binary,
      :exit_status,
      :stderr_to_stdout,
      args: args
    ]

    port_opts = if env == [], do: port_opts, else: [{:env, env} | port_opts]
    Port.open({:spawn_executable, blender_bin}, port_opts)
  end

  defp endpoint_worker_args({:unix, socket_path}), do: ["--socket", socket_path]

  defp endpoint_worker_args({:tcp, host, tcp_port}) do
    ["--host", host, "--port", Integer.to_string(tcp_port)]
  end

  defp build_sandbox_worker_args(opts) do
    if Keyword.get(opts, :sandbox, false) do
      dir_args =
        case Keyword.get(opts, :workspace_dir) do
          dir when is_binary(dir) -> ["--workspace-dir", Path.expand(dir)]
          _ -> []
        end

      module_args =
        opts
        |> Keyword.get(:allowed_modules, [])
        |> Enum.flat_map(fn mod -> ["--allow-module", to_string(mod)] end)

      ["--sandbox"] ++ dir_args ++ module_args
    else
      []
    end
  end

  defp build_headless_env(opts) do
    workspace_env =
      case Keyword.get(opts, :workspace_dir) do
        dir when is_binary(dir) ->
          tmp_dir = Path.join(Path.expand(dir), ".tmp")
          File.mkdir_p!(tmp_dir)
          workspace_tmp_env(tmp_dir, :os.type())

        _ ->
          []
      end

    extra_env = Keyword.get(opts, :env, [])

    (workspace_env ++ extra_env)
    |> Enum.map(fn {k, v} ->
      {String.to_charlist(to_string(k)), String.to_charlist(to_string(v))}
    end)
  end

  defp workspace_tmp_env(tmp_dir, {:win32, :nt}) do
    [{"TMPDIR", tmp_dir}, {"TEMP", tmp_dir}, {"TMP", tmp_dir}]
  end

  defp workspace_tmp_env(tmp_dir, _os_type), do: [{"TMPDIR", tmp_dir}]

  defp accept_with_port_watch(listen_sock, port, deadline, output_acc) do
    remaining = deadline - System.monotonic_time(:millisecond)

    if remaining <= 0 do
      {:error,
       %Error{
         kind: :timeout,
         message:
           "timed out waiting for headless Blender worker to connect: #{format_output(output_acc)}"
       }}
    else
      wait_ms = min(remaining, @accept_poll_ms)

      case :gen_tcp.accept(listen_sock, wait_ms) do
        {:ok, client_sock} ->
          {:ok, client_sock}

        {:error, :timeout} ->
          drain_startup_port(listen_sock, port, deadline, output_acc)

        {:error, reason} ->
          {:error, %Error{kind: :startup_failed, message: "accept failed: #{inspect(reason)}"}}
      end
    end
  end

  defp drain_startup_port(listen_sock, port, deadline, output_acc) do
    receive do
      {^port, {:data, chunk}} ->
        drain_startup_port(listen_sock, port, deadline, [chunk | output_acc])

      {^port, {:exit_status, code}} ->
        {:error,
         %Error{
           kind: :startup_failed,
           message:
             "headless Blender exited during startup (status #{code}): #{format_output(output_acc)}"
         }}
    after
      0 ->
        accept_with_port_watch(listen_sock, port, deadline, output_acc)
    end
  end

  defp format_output(chunks) do
    chunks
    |> Enum.reverse()
    |> IO.iodata_to_binary()
    |> String.trim()
  end

  defp extract_os_pid(port) do
    case Port.info(port, :os_pid) do
      {:os_pid, os_pid} -> os_pid
      nil -> nil
    end
  end

  defp kill_os_process(nil), do: :ok

  defp kill_os_process(os_pid) when is_integer(os_pid) do
    kill_os_process(os_pid, :os.type())
  end

  defp kill_os_process(os_pid, {:win32, :nt}) do
    System.cmd("taskkill", ["/F", "/T", "/PID", Integer.to_string(os_pid)],
      stderr_to_stdout: true
    )

    :ok
  end

  defp kill_os_process(os_pid, _os_type) do
    System.cmd("kill", ["-9", Integer.to_string(os_pid)], stderr_to_stdout: true)
    :ok
  end

  defp send_shutdown_best_effort(%__MODULE__{socket: nil}), do: :ok

  defp send_shutdown_best_effort(%__MODULE__{
         mode: :headless,
         socket: socket,
         next_req_id: req_id
       }) do
    frame = Protocol.encode_frame(req_id, :shutdown)
    :gen_tcp.send(socket, frame)
    :ok
  end

  defp send_shutdown_best_effort(%__MODULE__{mode: :live}), do: :ok

  defp cleanup_resources(state) do
    if state.socket != nil, do: :gen_tcp.close(state.socket)
    close_port_safely(state.port)
    if state.socket_path != nil, do: File.rm(state.socket_path)
    :ok
  end

  defp close_port_safely(nil), do: :ok

  defp close_port_safely(port) do
    if Port.info(port) != nil do
      Port.close(port)
    end

    :ok
  end

  defp maybe_reply(nil, _reply), do: :ok
  defp maybe_reply(from, reply), do: GenServer.reply(from, reply)

  defp fail_all_pending(pending, error) do
    Enum.each(pending, fn {_req_id, from} -> GenServer.reply(from, {:error, error}) end)
  end
end
