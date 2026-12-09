defmodule Impeller do
  @moduledoc """
  Direct Blender automation and interactive control from Elixir via the Python C API.

  Impeller loads a CPython Stable ABI (`abi3`) C extension (`_impeller_bridge`)
  inside your installed Blender and communicates over framed Erlang External Term
  Format (ETF) sockets — without generating Python source strings or calling `eval`.

  ## Choosing a Session Mode

  1. **Headless batch automation** — spawn a supervised `blender --background` worker:

         {:ok, session} = Impeller.start_headless()
         {:ok, _} = Impeller.Scene.reset(session)
         {:ok, _} = Impeller.Ops.Mesh.primitive_cube_add(session, size: 2.0)
         {:ok, _} = Impeller.Mesh.export_glb(session, "cube.glb")
         :ok = Impeller.stop(session)

  2. **Live interactive Blender GUI** — run `mix impeller.install_addon`, enable
     *Impeller Live Bridge* in Blender Preferences, and connect from `iex`:

         {:ok, session} = Impeller.connect_live()

         Impeller.transaction(session, [undo: "Add Monkey"], fn tx ->
           Impeller.Ops.Mesh.tx_primitive_monkey_add(tx, size: 2.0, location: {0.0, 0.0, 1.0})
         end)

  3. **Parallel batch jobs** — see `Impeller.Pool` for a supervised pool of headless workers.
  4. **Multi-user shared servers** — see `Impeller.Workspace` for process-isolated,
     sandboxed workspaces with opt-in `:viewer` / `:editor` collaboration.

  ## Direct C-API Operations vs. Transactions

  Use individual functions (`import_module/2`, `getattr/3`, `call_method/5`,
  `to_term/3`, `get_buffer/2`, `foreach_get/5`) for interactive exploration in `iex`:

      {:ok, math} = Impeller.import_module(session, "math")
      {:ok, 12.0} = Impeller.call_method(math, :sqrt, [144])

  Use `transaction/3` (or `Impeller.Transaction`) when chaining multiple steps so
  they execute atomically on Blender's main thread in a single IPC round-trip and
  record a single `Cmd+Z` / `Ctrl+Z` undo step in live GUI mode.
  """

  alias Impeller.{Error, Protocol, Ref, Session, Transaction}

  @default_timeout 30_000

  @doc """
  Starts a linked headless Blender worker session.
  """
  @spec start_headless(keyword()) :: GenServer.on_start()
  def start_headless(opts \\ []) do
    Session.start_link(Keyword.put(opts, :mode, :headless))
  end

  @doc """
  Connects to a running live Blender GUI session listening on Unix socket or TCP.
  """
  @spec connect_live(keyword()) :: GenServer.on_start()
  def connect_live(opts \\ []) do
    Session.start_link(Keyword.put(opts, :mode, :live))
  end

  @doc """
  Gracefully stops a Blender session.
  """
  @spec stop(GenServer.server()) :: :ok
  def stop(session), do: Session.stop(session)

  @doc """
  Pings the Blender bridge and returns `{:ok, {:pong, generation}}`.
  """
  @spec ping(GenServer.server(), timeout()) ::
          {:ok, {:pong, non_neg_integer()}} | {:error, Error.t()}
  def ping(session, timeout \\ @default_timeout) do
    Session.request(session, :ping, timeout)
  end

  @doc """
  Returns bridge telemetry (`generation`, `active_handles`, `requests_served`, `python_version`).
  """
  @spec stats(GenServer.server(), timeout()) :: {:ok, map()} | {:error, Error.t()}
  def stats(session, timeout \\ @default_timeout) do
    Session.request(session, :stats, timeout)
  end

  @doc """
  Manually increments the scene generation and frees non-pinned handles.
  """
  @spec bump_generation(GenServer.server(), timeout()) ::
          {:ok, non_neg_integer()} | {:error, Error.t()}
  def bump_generation(session, timeout \\ @default_timeout) do
    Session.request(session, :bump_generation, timeout)
  end

  @doc """
  Imports a Python module via `PyImport_ImportModule` and returns a pinned `%Impeller.Ref{}`.
  """
  @spec import_module(GenServer.server(), String.t(), timeout()) ::
          {:ok, Ref.t()} | {:error, Error.t()}
  def import_module(session, module_name, timeout \\ @default_timeout)
      when is_binary(module_name) do
    Session.request(session, {:import, module_name}, timeout)
  end

  @doc """
  Reads an attribute from a Python object reference via `PyObject_GetAttrString`.
  """
  @spec getattr(Ref.t(), String.t() | atom(), timeout()) :: {:ok, term()} | {:error, Error.t()}
  def getattr(%Ref{session: session} = ref, attr, timeout \\ @default_timeout) do
    Session.request(session, {:getattr, Protocol.encode_value(ref), to_string(attr)}, timeout)
  end

  @doc """
  Sets an attribute on a Python object reference via `PyObject_SetAttrString`.
  """
  @spec setattr(Ref.t(), String.t() | atom(), term(), timeout()) ::
          {:ok, nil} | {:error, Error.t()}
  def setattr(%Ref{session: session} = ref, attr, value, timeout \\ @default_timeout) do
    cmd = {:setattr, Protocol.encode_value(ref), to_string(attr), Protocol.encode_value(value)}
    Session.request(session, cmd, timeout)
  end

  @doc """
  Calls a Python callable reference via `PyObject_Call`.
  """
  @spec call(Ref.t(), list(), keyword() | map(), timeout()) ::
          {:ok, term()} | {:error, Error.t()}
  def call(%Ref{session: session} = ref, args \\ [], kwargs \\ [], timeout \\ @default_timeout)
      when is_list(args) do
    cmd = {
      :call,
      Protocol.encode_value(ref),
      Protocol.encode_value(args),
      Protocol.encode_kwargs(kwargs)
    }

    Session.request(session, cmd, timeout)
  end

  @doc """
  Calls a named method on a Python object reference in one round-trip.
  """
  @spec call_method(Ref.t(), String.t() | atom(), list(), keyword() | map(), timeout()) ::
          {:ok, term()} | {:error, Error.t()}
  def call_method(
        %Ref{session: session} = ref,
        method,
        args \\ [],
        kwargs \\ [],
        timeout \\ @default_timeout
      )
      when is_list(args) do
    cmd = {
      :call_method,
      Protocol.encode_value(ref),
      to_string(method),
      Protocol.encode_value(args),
      Protocol.encode_kwargs(kwargs)
    }

    Session.request(session, cmd, timeout)
  end

  @doc """
  Calls a Blender operator `bpy.ops.<category>.<operator>(**kwargs)` directly on `session`.
  """
  @spec op(
          GenServer.server(),
          String.t() | atom(),
          String.t() | atom(),
          keyword() | map(),
          keyword()
        ) ::
          {:ok, term()} | {:error, Error.t()}
  def op(session, category, operator, kwargs \\ [], opts \\ []) do
    Transaction.new()
    |> Transaction.op(category, operator, kwargs)
    |> Transaction.commit(session, opts)
  end

  @doc """
  Reads `target[key]` via `PyObject_GetItem`.
  """
  @spec getitem(Ref.t(), term(), timeout()) :: {:ok, term()} | {:error, Error.t()}
  def getitem(%Ref{session: session} = ref, key, timeout \\ @default_timeout) do
    cmd = {:getitem, Protocol.encode_value(ref), Protocol.encode_value(key)}
    Session.request(session, cmd, timeout)
  end

  @doc """
  Writes `target[key] = value` via `PyObject_SetItem`.
  """
  @spec setitem(Ref.t(), term(), term(), timeout()) :: {:ok, nil} | {:error, Error.t()}
  def setitem(%Ref{session: session} = ref, key, value, timeout \\ @default_timeout) do
    cmd =
      {:setitem, Protocol.encode_value(ref), Protocol.encode_value(key),
       Protocol.encode_value(value)}

    Session.request(session, cmd, timeout)
  end

  @doc """
  Deletes `target[key]` via `PyObject_DelItem`.
  """
  @spec delitem(Ref.t(), term(), timeout()) :: {:ok, nil} | {:error, Error.t()}
  def delitem(%Ref{session: session} = ref, key, timeout \\ @default_timeout) do
    cmd = {:delitem, Protocol.encode_value(ref), Protocol.encode_value(key)}
    Session.request(session, cmd, timeout)
  end

  @doc """
  Returns `len(target)` via `PyObject_Length`.
  """
  @spec length(Ref.t(), timeout()) :: {:ok, non_neg_integer()} | {:error, Error.t()}
  def length(%Ref{session: session} = ref, timeout \\ @default_timeout) do
    Session.request(session, {:len, Protocol.encode_value(ref)}, timeout)
  end

  @doc """
  Returns attribute names (`dir(target)`) via `PyObject_Dir`.
  """
  @spec dir(Ref.t(), timeout()) :: {:ok, [String.t()]} | {:error, Error.t()}
  def dir(%Ref{session: session} = ref, timeout \\ @default_timeout) do
    Session.request(session, {:dir, Protocol.encode_value(ref)}, timeout)
  end

  @doc """
  Returns `repr(target)` via `PyObject_Repr`.
  """
  @spec repr(Ref.t(), timeout()) :: {:ok, String.t()} | {:error, Error.t()}
  def repr(%Ref{session: session} = ref, timeout \\ @default_timeout) do
    Session.request(session, {:repr, Protocol.encode_value(ref)}, timeout)
  end

  @doc """
  Returns the Python type name (`type(target).__name__`).
  """
  @spec type_name(Ref.t(), timeout()) :: {:ok, String.t()} | {:error, Error.t()}
  def type_name(%Ref{session: session} = ref, timeout \\ @default_timeout) do
    Session.request(session, {:type_name, Protocol.encode_value(ref)}, timeout)
  end

  @doc """
  Recursively converts a Python container or Blender sequence (`Vector`, `Euler`,
  `Color`, `Matrix`, `list`, `tuple`, `dict`) into native Elixir terms up to `max_depth`.
  """
  @spec to_term(Ref.t(), pos_integer(), timeout()) :: {:ok, term()} | {:error, Error.t()}
  def to_term(%Ref{session: session} = ref, max_depth \\ 16, timeout \\ @default_timeout) do
    Session.request(session, {:to_term, Protocol.encode_value(ref), max_depth}, timeout)
  end

  @doc """
  Reads a PEP 3118 buffer object (`array.array`, `bytearray`, `memoryview`, `numpy.ndarray`)
  into a raw Elixir binary and shape metadata using `PyObject_GetBuffer`.
  """
  @spec get_buffer(Ref.t(), timeout()) :: {:ok, map()} | {:error, Error.t()}
  def get_buffer(%Ref{session: session} = ref, timeout \\ @default_timeout) do
    Session.request(session, {:get_buffer, Protocol.encode_value(ref)}, timeout)
  end

  @doc """
  Writes a raw Elixir binary directly into a writable Python buffer via `PyObject_GetBuffer`.
  """
  @spec set_buffer(Ref.t(), binary(), timeout()) :: {:ok, nil} | {:error, Error.t()}
  def set_buffer(%Ref{session: session} = ref, binary, timeout \\ @default_timeout)
      when is_binary(binary) do
    cmd = {:set_buffer, Protocol.encode_value(ref), Protocol.bytes(binary)}
    Session.request(session, cmd, timeout)
  end

  @doc """
  Vectorized read from a Blender RNA collection using `collection.foreach_get(attr, array)`.
  Returns raw packed bytes matching `format_char` (e.g. `"f"` for float32, `"i"` for int32).
  """
  @spec foreach_get(Ref.t(), String.t(), String.t(), non_neg_integer(), timeout()) ::
          {:ok, binary()} | {:error, Error.t()}
  def foreach_get(
        %Ref{session: session} = ref,
        attr,
        format_char,
        count,
        timeout \\ @default_timeout
      ) do
    cmd = {:foreach_get, Protocol.encode_value(ref), attr, format_char, count}
    Session.request(session, cmd, timeout)
  end

  @doc """
  Vectorized write into a Blender RNA collection using `collection.foreach_set(attr, array)`.
  """
  @spec foreach_set(Ref.t(), String.t(), String.t(), binary(), timeout()) ::
          {:ok, nil} | {:error, Error.t()}
  def foreach_set(
        %Ref{session: session} = ref,
        attr,
        format_char,
        binary,
        timeout \\ @default_timeout
      )
      when is_binary(binary) do
    cmd = {:foreach_set, Protocol.encode_value(ref), attr, format_char, Protocol.bytes(binary)}
    Session.request(session, cmd, timeout)
  end

  @doc """
  Releases one or more remote Python object handles to immediately decrement their refcounts.
  """
  @spec release(Ref.t() | [Ref.t()], timeout()) :: {:ok, nil} | {:error, Error.t()}
  def release(ref_or_refs, timeout \\ @default_timeout)

  def release(%Ref{session: session, id: id}, timeout) do
    Session.request(session, {:release, [id]}, timeout)
  end

  def release([], _timeout), do: {:ok, nil}

  def release([%Ref{session: session} | _] = refs, timeout) do
    ids = Enum.map(refs, & &1.id)
    Session.request(session, {:release, ids}, timeout)
  end

  @doc """
  Builds and commits an atomic `Impeller.Transaction` on `session`.
  """
  @spec transaction(GenServer.server(), keyword(), (Transaction.t() -> Transaction.t())) ::
          {:ok, term()} | {:error, Error.t()}
  def transaction(session, opts \\ [], fun) when is_function(fun, 1) do
    Transaction.new()
    |> fun.()
    |> Transaction.commit(session, opts)
  end
end
