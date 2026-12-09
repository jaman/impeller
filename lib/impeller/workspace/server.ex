defmodule Impeller.Workspace.Server do
  @moduledoc false

  use GenServer

  alias Impeller.{Error, Mesh, Sandbox, Scene, Session}

  @autosave_filename ".impeller_autosave.blend"
  @default_idle_timeout_ms 600_000
  @default_job_timeout_ms 60_000

  defstruct [
    :id,
    :owner,
    :members,
    :workspace_dir,
    :session,
    :session_opts,
    :status,
    :idle_timeout_ms,
    :idle_timer_ref,
    :job_timeout_ms,
    :on_event
  ]

  @type role :: :owner | :editor | :viewer

  @doc """
  Starts a linked workspace server.
  """
  @spec start_link(keyword()) :: GenServer.on_start()
  def start_link(opts) do
    {gen_opts, server_opts} = Keyword.split(opts, [:name])
    GenServer.start_link(__MODULE__, server_opts, gen_opts)
  end

  @doc """
  Invites or updates a collaborator role (`:editor` or `:viewer`). Owner only.
  """
  @spec invite(GenServer.server(), String.t(), String.t(), :editor | :viewer) ::
          :ok | {:error, Error.t()}
  def invite(server, actor_id, target_id, role) when role in [:editor, :viewer] do
    GenServer.call(server, {:invite, actor_id, target_id, role})
  end

  @doc """
  Revokes a collaborator's access to the workspace. Owner only.
  """
  @spec revoke(GenServer.server(), String.t(), String.t()) :: :ok | {:error, Error.t()}
  def revoke(server, actor_id, target_id) do
    GenServer.call(server, {:revoke, actor_id, target_id})
  end

  @doc """
  Returns the workspace member map for any authorized member.
  """
  @spec members(GenServer.server(), String.t()) ::
          {:ok, %{String.t() => role()}} | {:error, Error.t()}
  def members(server, actor_id) do
    GenServer.call(server, {:members, actor_id})
  end

  @doc """
  Returns workspace metadata (`id`, `owner`, `members`, `status`, `workspace_dir`, `os_pid`).
  """
  @spec info(GenServer.server(), String.t()) :: {:ok, map()} | {:error, Error.t()}
  def info(server, actor_id) do
    GenServer.call(server, {:info, actor_id})
  end

  @doc """
  Executes a role-checked operation (`:read` or `:write`) on the workspace's
  isolated headless Blender process.
  """
  @spec execute(
          GenServer.server(),
          String.t(),
          :read | :write,
          atom(),
          (pid(), String.t() -> term()),
          timeout()
        ) ::
          {:ok, term()} | {:error, Error.t()}
  def execute(server, actor_id, permission, action_name, fun, timeout \\ 70_000)
      when permission in [:read, :write] and is_function(fun, 2) do
    GenServer.call(server, {:execute, actor_id, permission, action_name, fun}, timeout)
  end

  @doc """
  Immediately hibernates the workspace, saving `.impeller_autosave.blend` and
  stopping its headless Blender OS process to reclaim memory.
  """
  @spec hibernate(GenServer.server(), String.t()) :: :ok | {:error, Error.t()}
  def hibernate(server, actor_id) do
    GenServer.call(server, {:hibernate, actor_id}, 30_000)
  end

  @doc """
  Stops the workspace server. Owner only.
  """
  @spec destroy(GenServer.server(), String.t(), keyword()) :: :ok | {:error, Error.t()}
  def destroy(server, actor_id, opts \\ []) do
    GenServer.call(server, {:destroy, actor_id, opts}, 15_000)
  end

  @impl true
  def init(opts) do
    Process.flag(:trap_exit, true)
    id = Keyword.fetch!(opts, :id)
    owner = Keyword.fetch!(opts, :owner)
    workspace_dir = Keyword.fetch!(opts, :workspace_dir) |> Path.expand()
    File.mkdir_p!(workspace_dir)

    session_opts = build_secure_session_opts(workspace_dir, Keyword.get(opts, :session_opts, []))
    idle_timeout_ms = Keyword.get(opts, :idle_timeout_ms, @default_idle_timeout_ms)
    job_timeout_ms = Keyword.get(opts, :job_timeout_ms, @default_job_timeout_ms)
    on_event = Keyword.get(opts, :on_event)
    lazy = Keyword.get(opts, :lazy, false)

    base_state = %__MODULE__{
      id: id,
      owner: owner,
      members: %{owner => :owner},
      workspace_dir: workspace_dir,
      session: nil,
      session_opts: session_opts,
      status: :hibernated,
      idle_timeout_ms: idle_timeout_ms,
      idle_timer_ref: nil,
      job_timeout_ms: job_timeout_ms,
      on_event: on_event
    }

    if lazy do
      {:ok, base_state}
    else
      case ensure_awake(base_state) do
        {:ok, awake_state} -> {:ok, schedule_idle_timer(awake_state)}
        {:error, reason} -> {:stop, reason}
      end
    end
  end

  @impl true
  def handle_call({:invite, actor_id, target_id, role}, _from, state) do
    case authorize_owner(state, actor_id) do
      :ok when target_id == state.owner ->
        {:reply,
         {:error, %Error{kind: :unauthorized, message: "cannot change workspace owner role"}},
         state}

      :ok ->
        members = Map.put(state.members, target_id, role)
        next = %{state | members: members}
        emit_event(next, actor_id, :member_invited, %{target: target_id, role: role})
        {:reply, :ok, next}

      {:error, error} ->
        {:reply, {:error, error}, state}
    end
  end

  def handle_call({:revoke, actor_id, target_id}, _from, state) do
    case authorize_owner(state, actor_id) do
      :ok when target_id == state.owner ->
        {:reply, {:error, %Error{kind: :unauthorized, message: "cannot revoke workspace owner"}},
         state}

      :ok ->
        members = Map.delete(state.members, target_id)
        next = %{state | members: members}
        emit_event(next, actor_id, :member_revoked, %{target: target_id})
        {:reply, :ok, next}

      {:error, error} ->
        {:reply, {:error, error}, state}
    end
  end

  def handle_call({:members, actor_id}, _from, state) do
    case authorize(state, actor_id, :read) do
      :ok -> {:reply, {:ok, state.members}, state}
      {:error, error} -> {:reply, {:error, error}, state}
    end
  end

  def handle_call({:info, actor_id}, _from, state) do
    case authorize(state, actor_id, :read) do
      :ok ->
        os_pid =
          if state.session && Process.alive?(state.session),
            do: Session.os_pid(state.session),
            else: nil

        reply = %{
          id: state.id,
          owner: state.owner,
          members: state.members,
          status: state.status,
          workspace_dir: state.workspace_dir,
          os_pid: os_pid
        }

        {:reply, {:ok, reply}, state}

      {:error, error} ->
        {:reply, {:error, error}, state}
    end
  end

  def handle_call({:hibernate, actor_id}, _from, state) do
    case authorize_owner(state, actor_id) do
      :ok ->
        next = do_hibernate(state)
        emit_event(next, actor_id, :hibernated, %{})
        {:reply, :ok, next}

      {:error, error} ->
        {:reply, {:error, error}, state}
    end
  end

  def handle_call({:destroy, actor_id, opts}, _from, state) do
    case authorize_owner(state, actor_id) do
      :ok ->
        next = stop_session(state)

        if Keyword.get(opts, :delete_files, false) do
          File.rm_rf(next.workspace_dir)
        end

        emit_event(next, actor_id, :destroyed, %{})
        {:stop, :normal, :ok, next}

      {:error, error} ->
        {:reply, {:error, error}, state}
    end
  end

  def handle_call({:execute, actor_id, permission, action_name, fun}, _from, state) do
    with :ok <- authorize(state, actor_id, permission),
         {:ok, awake_state} <- ensure_awake(state) do
      awake_state = cancel_idle_timer(awake_state)
      {result, post_state} = run_with_timeout(awake_state, fun)

      if permission == :write and match?({:ok, _}, result) do
        emit_event(post_state, actor_id, action_name, %{})
      end

      {:reply, result, schedule_idle_timer(post_state)}
    else
      {:error, %Error{} = error} ->
        {:reply, {:error, error}, state}
    end
  end

  @impl true
  def handle_info(:hibernate_idle, state) do
    next = do_hibernate(%{state | idle_timer_ref: nil})
    {:noreply, next}
  end

  def handle_info({:EXIT, pid, _reason}, %__MODULE__{session: pid} = state) do
    {:noreply, %{state | session: nil, status: :hibernated}}
  end

  def handle_info({:EXIT, _pid, _reason}, state) do
    {:noreply, state}
  end

  @impl true
  def terminate(_reason, state) do
    stop_session(state)
    :ok
  end

  defp build_secure_session_opts(workspace_dir, user_opts) do
    user_opts
    |> Keyword.put(:mode, :headless)
    |> Keyword.put(:sandbox, true)
    |> Keyword.put(:factory_startup, true)
    |> Keyword.put(:disable_autoexec, true)
    |> Keyword.put(:workspace_dir, workspace_dir)
  end

  defp authorize_owner(%__MODULE__{owner: owner}, owner), do: :ok

  defp authorize_owner(%__MODULE__{id: id}, actor_id) do
    {:error,
     %Error{
       kind: :unauthorized,
       message: "actor #{inspect(actor_id)} is not the owner of workspace #{inspect(id)}"
     }}
  end

  defp authorize(%__MODULE__{members: members, id: id}, actor_id, permission) do
    case {Map.get(members, actor_id), permission} do
      {:owner, _} ->
        :ok

      {:editor, _} ->
        :ok

      {:viewer, :read} ->
        :ok

      {:viewer, :write} ->
        {:error,
         %Error{
           kind: :unauthorized,
           message: "viewer #{inspect(actor_id)} has read-only access to workspace #{inspect(id)}"
         }}

      {nil, _} ->
        {:error,
         %Error{
           kind: :unauthorized,
           message: "actor #{inspect(actor_id)} does not have access to workspace #{inspect(id)}"
         }}
    end
  end

  defp ensure_awake(%__MODULE__{session: pid} = state) when is_pid(pid) do
    if Process.alive?(pid) do
      {:ok, state}
    else
      boot_and_restore(%{state | session: nil, status: :hibernated})
    end
  end

  defp ensure_awake(state), do: boot_and_restore(state)

  defp boot_and_restore(state) do
    case Session.start_link(state.session_opts) do
      {:ok, session} ->
        maybe_restore_autosave(session, state.workspace_dir)
        {:ok, %{state | session: session, status: :active}}

      {:error, %Error{} = error} ->
        {:error, error}

      {:error, reason} ->
        {:error, Error.from_wire(reason)}
    end
  end

  defp maybe_restore_autosave(session, workspace_dir) do
    autosave_path = Path.join(workspace_dir, @autosave_filename)

    if File.regular?(autosave_path) do
      Scene.open_blend(session, autosave_path)
    else
      Scene.reset(session, use_empty: true)
    end
  end

  defp do_hibernate(%__MODULE__{session: nil} = state) do
    %{state | status: :hibernated}
  end

  defp do_hibernate(%__MODULE__{session: session} = state) do
    if Process.alive?(session) do
      autosave_path = Path.join(state.workspace_dir, @autosave_filename)
      Scene.save_blend(session, autosave_path)
    end

    stop_session(state)
  end

  defp stop_session(%__MODULE__{session: nil} = state) do
    state |> cancel_idle_timer() |> Map.put(:status, :hibernated)
  end

  defp stop_session(%__MODULE__{session: session} = state) do
    if Process.alive?(session) do
      Session.stop(session)
    end

    state
    |> cancel_idle_timer()
    |> Map.merge(%{session: nil, status: :hibernated})
  end

  defp run_with_timeout(state, fun) do
    session = state.session
    workspace_dir = state.workspace_dir
    task = Task.async(fn -> fun.(session, workspace_dir) end)

    case Task.yield(task, state.job_timeout_ms) || Task.shutdown(task, :brutal_kill) do
      {:ok, {:ok, value}} ->
        {{:ok, value}, state}

      {:ok, {:error, %Error{} = error}} ->
        {{:error, error}, state}

      {:ok, {:error, reason}} ->
        {{:error, Error.from_wire(reason)}, state}

      {:ok, other} ->
        {{:ok, other}, state}

      {:exit, reason} ->
        {{:error,
          %Error{kind: :internal_error, message: "workspace job exited: #{inspect(reason)}"}},
         state}

      nil ->
        Session.kill(session)

        error = %Error{
          kind: :timeout,
          message: "workspace job exceeded #{state.job_timeout_ms}ms and worker was killed"
        }

        {{:error, error}, %{state | session: nil, status: :hibernated}}
    end
  end

  defp schedule_idle_timer(%__MODULE__{idle_timeout_ms: :infinity} = state), do: state
  defp schedule_idle_timer(%__MODULE__{status: :hibernated} = state), do: state

  defp schedule_idle_timer(state) do
    state = cancel_idle_timer(state)
    ref = Process.send_after(self(), :hibernate_idle, state.idle_timeout_ms)
    %{state | idle_timer_ref: ref}
  end

  defp cancel_idle_timer(%__MODULE__{idle_timer_ref: nil} = state), do: state

  defp cancel_idle_timer(%__MODULE__{idle_timer_ref: ref} = state) do
    Process.cancel_timer(ref)
    %{state | idle_timer_ref: nil}
  end

  defp emit_event(%__MODULE__{on_event: nil}, _actor, _action, _meta), do: :ok

  defp emit_event(%__MODULE__{on_event: cb, id: id}, actor, action, meta)
       when is_function(cb, 1) do
    event = %{
      workspace_id: id,
      actor: actor,
      action: action,
      meta: meta,
      at: DateTime.utc_now()
    }

    cb.(event)
    :ok
  end

  @doc false
  def export_glb_jailed(session, workspace_dir, relative_path, kwargs) do
    with {:ok, safe_path} <- Sandbox.resolve_path(workspace_dir, relative_path) do
      File.mkdir_p!(Path.dirname(safe_path))
      Mesh.export_glb(session, safe_path, kwargs)
    end
  end

  @doc false
  def import_glb_jailed(session, workspace_dir, relative_path, kwargs) do
    with {:ok, safe_path} <- Sandbox.resolve_path(workspace_dir, relative_path) do
      Mesh.import_glb(session, safe_path, kwargs)
    end
  end

  @doc false
  def save_blend_jailed(session, workspace_dir, relative_path) do
    with {:ok, safe_path} <- Sandbox.resolve_path(workspace_dir, relative_path) do
      File.mkdir_p!(Path.dirname(safe_path))
      Scene.save_blend(session, safe_path)
    end
  end

  @doc false
  def open_blend_jailed(session, workspace_dir, relative_path) do
    with {:ok, safe_path} <- Sandbox.resolve_path(workspace_dir, relative_path) do
      Scene.open_blend(session, safe_path)
    end
  end
end
