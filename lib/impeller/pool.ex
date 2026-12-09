defmodule Impeller.Pool do
  @moduledoc """
  Supervised pool of headless `Impeller.Session` Blender workers for parallel
  batch jobs.

  Each `run/3` call checks out exclusive access to one Blender OS process and
  returns it automatically when the callback finishes or raises. If a Blender
  worker crashes mid-job, the pool replaces it transparently to maintain capacity.

  ## Adding to a Supervision Tree

      children = [
        {Impeller.Pool,
         name: MyApp.BlenderPool,
         size: 4,
         session_opts: [sandbox: true, workspace_dir: "/tmp/batch_work"]}
      ]

      Supervisor.start_link(children, strategy: :one_for_one)

  ## Running Parallel Batch Jobs

      assets
      |> Task.async_stream(fn asset ->
        Impeller.Pool.run(MyApp.BlenderPool, fn session ->
          {:ok, _} = Impeller.Scene.reset(session)
          {:ok, _} = Impeller.Mesh.import_glb(session, asset.input)
          {:ok, _} = Impeller.Mesh.export_glb(session, asset.output)
        end)
      end, timeout: 60_000)
      |> Enum.to_list()
  """

  use GenServer

  alias Impeller.{Error, Session}

  defstruct [
    :size,
    :session_opts,
    :worker_sup,
    :available,
    :checked_out,
    :waiters,
    :workers
  ]

  @doc """
  Starts a linked pool of headless Blender sessions.

  Options:
  - `:size` — number of headless Blender workers (default: `2`)
  - `:name` — optional GenServer name for the pool
  - `:session_opts` — keyword options forwarded to `Impeller.Session.start_link/1`
  """
  @spec start_link(keyword()) :: GenServer.on_start()
  def start_link(opts \\ []) do
    {gen_opts, pool_opts} = Keyword.split(opts, [:name])
    GenServer.start_link(__MODULE__, pool_opts, gen_opts)
  end

  @doc """
  Checks out a headless Blender session, runs `fun.(session)`, and returns the
  worker to the pool even if `fun` raises or exits.
  """
  @spec run(GenServer.server(), (pid() -> result), timeout()) :: result | {:error, Error.t()}
        when result: var
  def run(pool, fun, timeout \\ 60_000) when is_function(fun, 1) do
    case GenServer.call(pool, :checkout, timeout) do
      {:ok, worker} ->
        try do
          fun.(worker)
        after
          GenServer.cast(pool, {:checkin, worker})
        end

      {:error, _reason} = error ->
        error
    end
  end

  @doc """
  Returns current pool metrics (`size`, `available`, `checked_out`, `waiting`).
  """
  @spec status(GenServer.server()) :: map()
  def status(pool) do
    GenServer.call(pool, :status)
  end

  @doc """
  Stops the pool and terminates all headless Blender worker processes.
  """
  @spec stop(GenServer.server(), timeout()) :: :ok
  def stop(pool, timeout \\ 10_000) do
    GenServer.stop(pool, :normal, timeout)
  end

  @impl true
  def init(opts) do
    size = Keyword.get(opts, :size, 2)
    session_opts = opts |> Keyword.get(:session_opts, []) |> Keyword.put(:mode, :headless)

    {:ok, worker_sup} = DynamicSupervisor.start_link(strategy: :one_for_one)

    case start_initial_workers(worker_sup, session_opts, size) do
      {:ok, worker_pids} ->
        workers =
          Map.new(worker_pids, fn pid ->
            ref = Process.monitor(pid)
            {pid, ref}
          end)

        state = %__MODULE__{
          size: size,
          session_opts: session_opts,
          worker_sup: worker_sup,
          available: :queue.from_list(worker_pids),
          checked_out: %{},
          waiters: :queue.new(),
          workers: workers
        }

        {:ok, state}

      {:error, reason} ->
        DynamicSupervisor.stop(worker_sup)
        {:stop, reason}
    end
  end

  @impl true
  def handle_call(:checkout, {caller_pid, _tag} = from, state) do
    case :queue.out(state.available) do
      {{:value, worker}, rest} ->
        caller_ref = Process.monitor(caller_pid)
        checked_out = Map.put(state.checked_out, worker, {caller_pid, caller_ref})
        {:reply, {:ok, worker}, %{state | available: rest, checked_out: checked_out}}

      {:empty, _} ->
        waiters = :queue.in(from, state.waiters)
        {:noreply, %{state | waiters: waiters}}
    end
  end

  def handle_call(:status, _from, state) do
    reply = %{
      size: state.size,
      workers: map_size(state.workers),
      available: :queue.len(state.available),
      checked_out: map_size(state.checked_out),
      waiting: :queue.len(state.waiters)
    }

    {:reply, reply, state}
  end

  @impl true
  def handle_cast({:checkin, worker}, state) do
    case Map.pop(state.checked_out, worker) do
      {{_caller_pid, caller_ref}, checked_out} ->
        Process.demonitor(caller_ref, [:flush])
        next_state = %{state | checked_out: checked_out}

        if Map.has_key?(next_state.workers, worker) do
          {:noreply, dispatch_or_park(worker, next_state)}
        else
          {:noreply, next_state}
        end

      {nil, _} ->
        {:noreply, state}
    end
  end

  @impl true
  def handle_info({:DOWN, ref, :process, pid, _reason}, state) do
    if Map.get(state.workers, pid) == ref do
      {:noreply, handle_worker_down(pid, state)}
    else
      {:noreply, handle_caller_down(ref, state)}
    end
  end

  @impl true
  def terminate(_reason, state) do
    Enum.each(Map.keys(state.workers), fn worker ->
      if Process.alive?(worker), do: Session.stop(worker)
    end)

    if Process.alive?(state.worker_sup) do
      DynamicSupervisor.stop(state.worker_sup)
    end

    :ok
  end

  defp handle_worker_down(worker, state) do
    workers = Map.delete(state.workers, worker)
    available = filter_queue(state.available, worker)

    checked_out =
      case Map.pop(state.checked_out, worker) do
        {{_caller, caller_ref}, rest} ->
          Process.demonitor(caller_ref, [:flush])
          rest

        {nil, rest} ->
          rest
      end

    base_state = %{state | workers: workers, available: available, checked_out: checked_out}
    maybe_replace_worker(base_state)
  end

  defp handle_caller_down(caller_ref, state) do
    case Enum.find(state.checked_out, fn {_w, {_c, ref}} -> ref == caller_ref end) do
      {worker, _} ->
        checked_out = Map.delete(state.checked_out, worker)
        next_state = %{state | checked_out: checked_out}

        if Map.has_key?(next_state.workers, worker) do
          dispatch_or_park(worker, next_state)
        else
          next_state
        end

      nil ->
        state
    end
  end

  defp maybe_replace_worker(state) do
    case start_worker(state.worker_sup, state.session_opts) do
      {:ok, new_worker} ->
        ref = Process.monitor(new_worker)
        workers = Map.put(state.workers, new_worker, ref)
        dispatch_or_park(new_worker, %{state | workers: workers})

      {:error, _reason} ->
        state
    end
  end

  defp dispatch_or_park(worker, state) do
    case :queue.out(state.waiters) do
      {{:value, {caller_pid, _tag} = from}, rest_waiters} ->
        caller_ref = Process.monitor(caller_pid)
        checked_out = Map.put(state.checked_out, worker, {caller_pid, caller_ref})
        GenServer.reply(from, {:ok, worker})
        %{state | waiters: rest_waiters, checked_out: checked_out}

      {:empty, _} ->
        %{state | available: :queue.in(worker, state.available)}
    end
  end

  defp start_initial_workers(worker_sup, session_opts, size) do
    results =
      1..size
      |> Task.async_stream(
        fn _ -> start_worker(worker_sup, session_opts) end,
        ordered: false,
        timeout: Keyword.get(session_opts, :startup_timeout, 20_000) + 5_000
      )
      |> Enum.map(fn {:ok, res} -> res end)

    case Enum.find(results, &match?({:error, _}, &1)) do
      nil ->
        {:ok, Enum.map(results, fn {:ok, pid} -> pid end)}

      {:error, reason} ->
        Enum.each(results, fn
          {:ok, pid} -> Session.stop(pid)
          _ -> :ok
        end)

        {:error, reason}
    end
  end

  defp start_worker(worker_sup, session_opts) do
    spec = %{
      id: Session,
      start: {Session, :start_link, [session_opts]},
      restart: :temporary
    }

    DynamicSupervisor.start_child(worker_sup, spec)
  end

  defp filter_queue(queue, worker) do
    queue
    |> :queue.to_list()
    |> Enum.reject(&(&1 == worker))
    |> :queue.from_list()
  end
end
