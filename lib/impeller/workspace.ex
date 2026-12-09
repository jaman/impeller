defmodule Impeller.Workspace do
  @moduledoc """
  Multi-user, process-isolated Blender workspace manager with opt-in
  role-based collaboration (`:owner`, `:editor`, `:viewer`).

  Every workspace runs in its own sandboxed headless Blender OS process:
  - **Private by default** — only the `:owner` can read or mutate the workspace.
  - **Opt-in collaboration** — owners explicitly grant `:viewer` (read-only) or
    `:editor` (read/write inside the workspace jail) roles via `invite/5` and
    revoke them anytime via `revoke/4`.
  - **Defense in depth** — immutable C-level module allowlist + dunder blocking,
    dual-layer filesystem jailing (Elixir + C bridge) inside `<root_dir>/<workspace_id>/`,
    `--disable-autoexec`, `0600` Unix sockets, isolated `TMPDIR`, idle `.blend`
    hibernation/restore, and hard `SIGKILL` recovery on hung jobs.

  ## Supervision & Basic Usage

      children = [
        {Impeller.Workspace,
         name: MyApp.Workspaces,
         root_dir: "/var/lib/impeller/workspaces",
         idle_timeout_ms: :timer.minutes(10),
         job_timeout_ms: :timer.seconds(30),
         on_event: fn event -> Phoenix.PubSub.broadcast(MyApp.PubSub, "ws:\#{event.workspace_id}", event) end}
      ]

      Supervisor.start_link(children, strategy: :one_for_one)

      {:ok, _pid} = Impeller.Workspace.create(MyApp.Workspaces, "chair_v1", owner: "alice")
      {:ok, _} = Impeller.Workspace.op(MyApp.Workspaces, "chair_v1", "alice", :mesh, :primitive_cube_add, size: 2.0)

      # Opt-in read-only collaborator
      :ok = Impeller.Workspace.invite(MyApp.Workspaces, "chair_v1", "alice", "bob", role: :viewer)
      {:ok, ["Cube"]} = Impeller.Workspace.object_names(MyApp.Workspaces, "chair_v1", "bob")

      # Promote to editor and export inside the workspace jail
      :ok = Impeller.Workspace.invite(MyApp.Workspaces, "chair_v1", "alice", "bob", role: :editor)
      {:ok, _} = Impeller.Workspace.export_glb(MyApp.Workspaces, "chair_v1", "bob", "exports/chair.glb")

      # Revoke access
      :ok = Impeller.Workspace.revoke(MyApp.Workspaces, "chair_v1", "alice", "bob")
  """

  use Supervisor

  alias Impeller.{Error, Mesh, Sandbox, Scene}
  alias Impeller.Workspace.Server

  @doc """
  Starts a supervised workspace manager.

  Required options:
  - `:name` — unique atom name for this workspace manager
  - `:root_dir` — base directory under which jailed workspace directories are created

  Optional defaults applied to created workspaces:
  - `:idle_timeout_ms` — inactivity duration before auto-save & hibernation (default: `600_000`)
  - `:job_timeout_ms` — hard timeout before killing a hung Blender worker (default: `60_000`)
  - `:on_event` — optional 1-arity callback receiving collaboration/mutation events
  """
  @spec start_link(keyword()) :: Supervisor.on_start()
  def start_link(opts) do
    name = Keyword.fetch!(opts, :name)
    Supervisor.start_link(__MODULE__, opts, name: name)
  end

  @impl true
  def init(opts) do
    name = Keyword.fetch!(opts, :name)
    root_dir = Keyword.fetch!(opts, :root_dir) |> Path.expand()
    File.mkdir_p!(root_dir)

    config = %{
      root_dir: root_dir,
      idle_timeout_ms: Keyword.get(opts, :idle_timeout_ms, 600_000),
      job_timeout_ms: Keyword.get(opts, :job_timeout_ms, 60_000),
      on_event: Keyword.get(opts, :on_event)
    }

    children = [
      %{
        id: :config,
        start: {Agent, :start_link, [fn -> config end, [name: via_config(name)]]}
      },
      {DynamicSupervisor, name: via_sup(name), strategy: :one_for_one}
    ]

    Supervisor.init(children, strategy: :one_for_all)
  end

  @doc """
  Creates a new private, sandboxed workspace owned by `:owner`.
  """
  @spec create(atom(), String.t(), keyword()) :: {:ok, pid()} | {:error, Error.t()}
  def create(manager, workspace_id, opts) when is_atom(manager) and is_binary(workspace_id) do
    owner = Keyword.fetch!(opts, :owner)
    config = get_config(manager)

    with {:ok, safe_id} <- Sandbox.validate_workspace_id(workspace_id),
         :ok <- ensure_not_exists(manager, safe_id) do
      workspace_dir = Path.join(config.root_dir, safe_id)

      server_opts = [
        name: via_tuple(manager, safe_id),
        id: safe_id,
        owner: owner,
        workspace_dir: workspace_dir,
        idle_timeout_ms: Keyword.get(opts, :idle_timeout_ms, config.idle_timeout_ms),
        job_timeout_ms: Keyword.get(opts, :job_timeout_ms, config.job_timeout_ms),
        on_event: Keyword.get(opts, :on_event, config.on_event),
        lazy: Keyword.get(opts, :lazy, false),
        session_opts: Keyword.get(opts, :session_opts, [])
      ]

      spec = %{
        id: {Server, safe_id},
        start: {Server, :start_link, [server_opts]},
        restart: :temporary
      }

      case DynamicSupervisor.start_child(via_sup(manager), spec) do
        {:ok, pid} -> {:ok, pid}
        {:error, {:already_started, _pid}} -> {:error, already_exists_error(safe_id)}
        {:error, %Error{} = error} -> {:error, error}
        {:error, reason} -> {:error, Error.from_wire(reason)}
      end
    end
  end

  @doc """
  Opts a collaborator into a workspace with role `:editor` or `:viewer`. Owner only.
  """
  @spec invite(atom(), String.t(), String.t(), String.t(), keyword()) :: :ok | {:error, Error.t()}
  def invite(manager, workspace_id, actor_id, target_id, opts \\ []) do
    role = Keyword.get(opts, :role, :viewer)

    with {:ok, server} <- lookup(manager, workspace_id) do
      Server.invite(server, actor_id, target_id, role)
    end
  end

  @doc """
  Revokes a collaborator's access to a workspace. Owner only.
  """
  @spec revoke(atom(), String.t(), String.t(), String.t()) :: :ok | {:error, Error.t()}
  def revoke(manager, workspace_id, actor_id, target_id) do
    with {:ok, server} <- lookup(manager, workspace_id) do
      Server.revoke(server, actor_id, target_id)
    end
  end

  @doc """
  Lists workspace members and their roles. Requires `:viewer`, `:editor`, or `:owner`.
  """
  @spec members(atom(), String.t(), String.t()) :: {:ok, map()} | {:error, Error.t()}
  def members(manager, workspace_id, actor_id) do
    with {:ok, server} <- lookup(manager, workspace_id) do
      Server.members(server, actor_id)
    end
  end

  @doc """
  Returns workspace metadata and live/hibernated status.
  """
  @spec info(atom(), String.t(), String.t()) :: {:ok, map()} | {:error, Error.t()}
  def info(manager, workspace_id, actor_id) do
    with {:ok, server} <- lookup(manager, workspace_id) do
      Server.info(server, actor_id)
    end
  end

  @doc """
  Hibernates a workspace (autosaves `.blend` and stops its Blender process). Owner only.
  """
  @spec hibernate(atom(), String.t(), String.t()) :: :ok | {:error, Error.t()}
  def hibernate(manager, workspace_id, actor_id) do
    with {:ok, server} <- lookup(manager, workspace_id) do
      Server.hibernate(server, actor_id)
    end
  end

  @doc """
  Destroys a workspace and stops its Blender process. Owner only.
  """
  @spec destroy(atom(), String.t(), String.t(), keyword()) :: :ok | {:error, Error.t()}
  def destroy(manager, workspace_id, actor_id, opts \\ []) do
    with {:ok, server} <- lookup(manager, workspace_id) do
      Server.destroy(server, actor_id, opts)
    end
  end

  @doc """
  Lists object names in the workspace scene (`:viewer`, `:editor`, `:owner`).
  """
  @spec object_names(atom(), String.t(), String.t()) :: {:ok, [String.t()]} | {:error, Error.t()}
  def object_names(manager, workspace_id, actor_id) do
    run_op(manager, workspace_id, actor_id, :read, :object_names, fn session, _dir ->
      Scene.object_names(session)
    end)
  end

  @doc """
  Reads an object's transform (`:viewer`, `:editor`, `:owner`).
  """
  @spec get_transform(atom(), String.t(), String.t(), String.t()) ::
          {:ok, map()} | {:error, Error.t()}
  def get_transform(manager, workspace_id, actor_id, object_name) do
    run_op(manager, workspace_id, actor_id, :read, :get_transform, fn session, _dir ->
      Scene.get_transform(session, object_name)
    end)
  end

  @doc """
  Reads mesh vertices (`:viewer`, `:editor`, `:owner`).
  """
  @spec get_vertices(atom(), String.t(), String.t(), String.t()) ::
          {:ok, [{float(), float(), float()}]} | {:error, Error.t()}
  def get_vertices(manager, workspace_id, actor_id, object_name) do
    run_op(manager, workspace_id, actor_id, :read, :get_vertices, fn session, _dir ->
      Mesh.get_vertices(session, object_name)
    end)
  end

  @doc """
  Returns the vertex count of a mesh object (`:viewer`, `:editor`, `:owner`).
  """
  @spec vertex_count(atom(), String.t(), String.t(), String.t()) ::
          {:ok, non_neg_integer()} | {:error, Error.t()}
  def vertex_count(manager, workspace_id, actor_id, object_name) do
    run_op(manager, workspace_id, actor_id, :read, :vertex_count, fn session, _dir ->
      Mesh.vertex_count(session, object_name)
    end)
  end

  @doc """
  Returns bridge telemetry for the workspace (`:viewer`, `:editor`, `:owner`).
  """
  @spec stats(atom(), String.t(), String.t()) :: {:ok, map()} | {:error, Error.t()}
  def stats(manager, workspace_id, actor_id) do
    run_op(manager, workspace_id, actor_id, :read, :stats, fn session, _dir ->
      Impeller.stats(session)
    end)
  end

  @doc """
  Executes a sandboxed `Impeller.Transaction` on the workspace (`:editor` or `:owner`).
  """
  @spec transaction(atom(), String.t(), String.t(), keyword(), (Impeller.Transaction.t() ->
                                                                  Impeller.Transaction.t())) ::
          {:ok, term()} | {:error, Error.t()}
  def transaction(manager, workspace_id, actor_id, opts \\ [], fun) when is_function(fun, 1) do
    run_op(manager, workspace_id, actor_id, :write, :transaction, fn session, _dir ->
      Impeller.transaction(session, opts, fun)
    end)
  end

  @doc """
  Calls a Blender operator on the workspace (`:editor` or `:owner`).
  """
  @spec op(
          atom(),
          String.t(),
          String.t(),
          atom() | String.t(),
          atom() | String.t(),
          keyword(),
          keyword()
        ) ::
          {:ok, term()} | {:error, Error.t()}
  def op(manager, workspace_id, actor_id, category, operator, kwargs \\ [], opts \\ []) do
    run_op(manager, workspace_id, actor_id, :write, :op, fn session, _dir ->
      Impeller.op(session, category, operator, kwargs, opts)
    end)
  end

  @doc """
  Creates a mesh object inside the workspace (`:editor` or `:owner`).
  """
  @spec create_mesh(atom(), String.t(), String.t(), String.t(), list(), list(), list()) ::
          {:ok, Impeller.Ref.t()} | {:error, Error.t()}
  def create_mesh(manager, workspace_id, actor_id, name, vertices, edges \\ [], faces \\ []) do
    run_op(manager, workspace_id, actor_id, :write, :create_mesh, fn session, _dir ->
      Mesh.create(session, name, vertices, edges, faces)
    end)
  end

  @doc """
  Updates mesh vertices via `foreach_set` (`:editor` or `:owner`).
  """
  @spec set_vertices(atom(), String.t(), String.t(), String.t(), list()) ::
          {:ok, term()} | {:error, Error.t()}
  def set_vertices(manager, workspace_id, actor_id, object_name, vertices) do
    run_op(manager, workspace_id, actor_id, :write, :set_vertices, fn session, _dir ->
      Mesh.set_vertices(session, object_name, vertices)
    end)
  end

  @doc """
  Updates an object's transform (`:editor` or `:owner`).
  """
  @spec set_transform(atom(), String.t(), String.t(), String.t(), keyword()) ::
          {:ok, term()} | {:error, Error.t()}
  def set_transform(manager, workspace_id, actor_id, object_name, attrs) do
    run_op(manager, workspace_id, actor_id, :write, :set_transform, fn session, _dir ->
      Scene.set_transform(session, object_name, attrs)
    end)
  end

  @doc """
  Resets the workspace scene to empty (`:editor` or `:owner`).
  """
  @spec reset_scene(atom(), String.t(), String.t(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def reset_scene(manager, workspace_id, actor_id, opts \\ []) do
    run_op(manager, workspace_id, actor_id, :write, :reset_scene, fn session, _dir ->
      Scene.reset(session, opts)
    end)
  end

  @doc """
  Exports a GLB file strictly inside the workspace's jailed directory (`:editor` or `:owner`).
  """
  @spec export_glb(atom(), String.t(), String.t(), String.t(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def export_glb(manager, workspace_id, actor_id, relative_path, kwargs \\ []) do
    run_op(manager, workspace_id, actor_id, :write, :export_glb, fn session, dir ->
      Server.export_glb_jailed(session, dir, relative_path, kwargs)
    end)
  end

  @doc """
  Imports a GLB file strictly from inside the workspace's jailed directory (`:editor` or `:owner`).
  """
  @spec import_glb(atom(), String.t(), String.t(), String.t(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def import_glb(manager, workspace_id, actor_id, relative_path, kwargs \\ []) do
    run_op(manager, workspace_id, actor_id, :write, :import_glb, fn session, dir ->
      Server.import_glb_jailed(session, dir, relative_path, kwargs)
    end)
  end

  @doc """
  Saves a `.blend` file strictly inside the workspace's jailed directory (`:editor` or `:owner`).
  """
  @spec save_blend(atom(), String.t(), String.t(), String.t()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def save_blend(manager, workspace_id, actor_id, relative_path) do
    run_op(manager, workspace_id, actor_id, :write, :save_blend, fn session, dir ->
      Server.save_blend_jailed(session, dir, relative_path)
    end)
  end

  @doc """
  Opens a `.blend` file strictly from inside the workspace's jailed directory (`:editor` or `:owner`).
  """
  @spec open_blend(atom(), String.t(), String.t(), String.t()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def open_blend(manager, workspace_id, actor_id, relative_path) do
    run_op(manager, workspace_id, actor_id, :write, :open_blend, fn session, dir ->
      Server.open_blend_jailed(session, dir, relative_path)
    end)
  end

  defp run_op(manager, workspace_id, actor_id, permission, action_name, fun) do
    with {:ok, server} <- lookup(manager, workspace_id) do
      Server.execute(server, actor_id, permission, action_name, fun)
    end
  end

  defp lookup(manager, workspace_id) do
    case Registry.lookup(Impeller.WorkspaceRegistry, {manager, :workspace, workspace_id}) do
      [{pid, _}] ->
        {:ok, pid}

      [] ->
        {:error,
         %Error{
           kind: :not_found,
           message: "workspace #{inspect(workspace_id)} does not exist"
         }}
    end
  end

  defp ensure_not_exists(manager, workspace_id) do
    case Registry.lookup(Impeller.WorkspaceRegistry, {manager, :workspace, workspace_id}) do
      [] -> :ok
      [{_pid, _}] -> {:error, already_exists_error(workspace_id)}
    end
  end

  defp already_exists_error(workspace_id) do
    %Error{
      kind: :already_exists,
      message: "workspace #{inspect(workspace_id)} already exists"
    }
  end

  defp get_config(manager) do
    Agent.get(via_config(manager), & &1)
  end

  defp via_tuple(manager, workspace_id) do
    {:via, Registry, {Impeller.WorkspaceRegistry, {manager, :workspace, workspace_id}}}
  end

  defp via_config(manager) do
    {:via, Registry, {Impeller.WorkspaceRegistry, {manager, :config}}}
  end

  defp via_sup(manager) do
    {:via, Registry, {Impeller.WorkspaceRegistry, {manager, :sup}}}
  end
end
