defmodule Impeller.Transaction do
  @moduledoc """
  Composable multi-step batch builder that executes atomically on Blender's
  main thread in a single ETF IPC round-trip.

  ## How to Build a Transaction

  1. Pipe steps starting from `new/0` (or inside `Impeller.transaction/3`).
  2. Reference the previous step with `:last`, or save any step under an atom name
     using `as: :name` (or `bind/2`) and pass that atom as a target or `{:bind, :name}`
     inside `args` / `kwargs`.
  3. Choose what to return via `commit/3`'s `:return` option:
     - `:last` (default) — result of the final step
     - `:all` — list of every step's result
     - `:binding_name` — result of a named binding
     - `{:to_term, target}` or `{:to_term, target, max_depth}` — recursively materialize
       Python containers or Blender vectors/matrices into Elixir terms
  4. In live GUI mode, pass `undo: "Label"` so `Cmd+Z` / `Ctrl+Z` reverts the entire
     transaction in one undo step.

  ## Examples

      iex> alias Impeller.Transaction
      iex> tx =
      ...>   Transaction.new()
      ...>   |> Transaction.op(:mesh, :primitive_cube_add, size: 2.0)
      ...>   |> Transaction.get_path(:bpy, [:context, :active_object], as: :cube)
      ...>   |> Transaction.set_attrs(:cube, name: "HeroCube", location: {1.0, 2.0, 3.0})
      iex> {:batch, ops, opts} = Transaction.compile(tx, undo: "Add cube", return: :cube)
      iex> opts
      %{return: {:step, 5}, undo: "Add cube"}
      iex> hd(ops)
      {:import, "bpy"}
      iex> Transaction.ref(tx, :cube)
      {:step, 5}
  """

  alias Impeller.{Error, Protocol, Ref, Session}

  defstruct ops: [], bindings: %{}, next_index: 0, bpy_step: nil

  @type target :: :last | atom() | {:step, non_neg_integer()} | Ref.t()
  @type t :: %__MODULE__{
          ops: [tuple()],
          bindings: %{optional(atom()) => non_neg_integer()},
          next_index: non_neg_integer(),
          bpy_step: non_neg_integer() | nil
        }

  @doc """
  Creates an empty transaction builder.
  """
  @spec new() :: t()
  def new, do: %__MODULE__{}

  @doc """
  Binds the most recently appended step to `name`.
  """
  @spec bind(t(), atom()) :: t()
  def bind(%__MODULE__{next_index: n} = tx, name) when is_atom(name) and n > 0 do
    %{tx | bindings: Map.put(tx.bindings, name, n - 1)}
  end

  @doc """
  Resolves a named binding to a `{:step, idx}` reference suitable for embedding
  inside `args` or `kwargs` of subsequent steps.
  """
  @spec ref(t(), atom()) :: {:step, non_neg_integer()}
  def ref(%__MODULE__{bindings: bindings}, name) when is_atom(name) do
    {:step, Map.fetch!(bindings, name)}
  end

  @doc """
  Imports a Python module inside the transaction.
  """
  @spec import_module(t(), String.t(), keyword()) :: t()
  def import_module(%__MODULE__{} = tx, module_name, opts \\ []) when is_binary(module_name) do
    append_op(tx, {:import, module_name}, opts)
  end

  @doc """
  Ensures `bpy` is imported once in this transaction and binds `:bpy`.
  """
  @spec ensure_bpy(t()) :: {t(), {:step, non_neg_integer()}}
  def ensure_bpy(%__MODULE__{bpy_step: idx} = tx) when is_integer(idx) do
    {tx, {:step, idx}}
  end

  def ensure_bpy(%__MODULE__{} = tx) do
    idx = tx.next_index
    tx = append_op(tx, {:import, "bpy"}, as: :bpy)
    {%{tx | bpy_step: idx}, {:step, idx}}
  end

  @doc """
  Appends an attribute lookup (`getattr`) step.
  """
  @spec getattr(t(), target(), String.t() | atom(), keyword()) :: t()
  def getattr(%__MODULE__{} = tx, target, attr, opts \\ []) do
    append_op(tx, {:getattr, resolve_target(tx, target), to_string(attr)}, opts)
  end

  @doc """
  Traverses a list of nested attributes starting from `target`.
  """
  @spec get_path(t(), target(), [String.t() | atom()], keyword()) :: t()
  def get_path(%__MODULE__{} = tx, target, attrs, opts \\ []) when is_list(attrs) do
    {last_opts, init_attrs, last_attr} = split_last_attr(attrs, opts)

    tx_after_init =
      Enum.reduce(init_attrs, {tx, target}, fn attr, {acc_tx, cur_target} ->
        {getattr(acc_tx, cur_target, attr), :last}
      end)

    case tx_after_init do
      {acc_tx, cur_target} ->
        getattr(acc_tx, cur_target, last_attr, last_opts)
    end
  end

  @doc """
  Appends an attribute assignment (`setattr`) step.
  """
  @spec setattr(t(), target(), String.t() | atom(), term()) :: t()
  def setattr(%__MODULE__{} = tx, target, attr, value) do
    append_op(
      tx,
      {:setattr, resolve_target(tx, target), to_string(attr), encode_arg(tx, value)},
      []
    )
  end

  @doc """
  Sets multiple attributes on `target` in sequence.
  """
  @spec set_attrs(t(), target(), keyword() | map()) :: t()
  def set_attrs(%__MODULE__{} = tx, target, attrs) do
    resolved = resolve_target(tx, target)

    Enum.reduce(attrs, tx, fn {attr, value}, acc ->
      append_op(acc, {:setattr, resolved, to_string(attr), encode_arg(acc, value)}, [])
    end)
  end

  @doc """
  Calls a Python callable step or reference with positional `args` and keyword `kwargs`.
  """
  @spec call(t(), target(), list(), keyword() | map(), keyword()) :: t()
  def call(%__MODULE__{} = tx, target, args \\ [], kwargs \\ [], opts \\ []) when is_list(args) do
    append_op(
      tx,
      {:call, resolve_target(tx, target), encode_args(tx, args), encode_kwargs(tx, kwargs)},
      opts
    )
  end

  @doc """
  Calls a named method on `target`.
  """
  @spec call_method(t(), target(), String.t() | atom(), list(), keyword() | map(), keyword()) ::
          t()
  def call_method(%__MODULE__{} = tx, target, method, args \\ [], kwargs \\ [], opts \\ [])
      when is_list(args) do
    append_op(
      tx,
      {:call_method, resolve_target(tx, target), to_string(method), encode_args(tx, args),
       encode_kwargs(tx, kwargs)},
      opts
    )
  end

  @doc """
  Calls a Blender operator `bpy.ops.<category>.<operator>(**kwargs)`.
  """
  @spec op(t(), String.t() | atom(), String.t() | atom(), keyword() | map(), keyword()) :: t()
  def op(%__MODULE__{} = tx, category, operator, kwargs \\ [], opts \\ []) do
    {tx, bpy} = ensure_bpy(tx)

    tx
    |> getattr(bpy, "ops")
    |> getattr(:last, to_string(category))
    |> call_method(:last, to_string(operator), [], kwargs, opts)
  end

  @doc """
  Appends a `getitem` (`target[key]`) lookup step.
  """
  @spec getitem(t(), target(), term(), keyword()) :: t()
  def getitem(%__MODULE__{} = tx, target, key, opts \\ []) do
    append_op(tx, {:getitem, resolve_target(tx, target), encode_arg(tx, key)}, opts)
  end

  @doc """
  Appends a `setitem` (`target[key] = value`) step.
  """
  @spec setitem(t(), target(), term(), term()) :: t()
  def setitem(%__MODULE__{} = tx, target, key, value) do
    append_op(
      tx,
      {:setitem, resolve_target(tx, target), encode_arg(tx, key), encode_arg(tx, value)},
      []
    )
  end

  @doc """
  Appends a `len(target)` step.
  """
  @spec length(t(), target(), keyword()) :: t()
  def length(%__MODULE__{} = tx, target, opts \\ []) do
    append_op(tx, {:len, resolve_target(tx, target)}, opts)
  end

  @doc """
  Appends a vectorized `foreach_get` read step returning raw binary bytes.
  """
  @spec foreach_get(t(), target(), String.t(), String.t(), non_neg_integer(), keyword()) :: t()
  def foreach_get(%__MODULE__{} = tx, target, attr, format_char, count, opts \\ []) do
    append_op(
      tx,
      {:foreach_get, resolve_target(tx, target), attr, format_char, count},
      opts
    )
  end

  @doc """
  Appends a vectorized `foreach_set` write step taking raw binary bytes.
  """
  @spec foreach_set(t(), target(), String.t(), String.t(), binary()) :: t()
  def foreach_set(%__MODULE__{} = tx, target, attr, format_char, binary) when is_binary(binary) do
    append_op(
      tx,
      {:foreach_set, resolve_target(tx, target), attr, format_char, Protocol.bytes(binary)},
      []
    )
  end

  @doc """
  Compiles the transaction into a wire `{:batch, ops, opts}` command.
  """
  @spec compile(t(), keyword()) :: {:batch, [tuple()], map()}
  def compile(%__MODULE__{} = tx, opts \\ []) do
    batch_opts = build_batch_opts(tx, opts)
    {:batch, Enum.reverse(tx.ops), batch_opts}
  end

  @doc """
  Compiles and executes the transaction atomically on `session`.

  Options:
  - `:undo` — optional undo step label pushed in live GUI mode via `bpy.ops.ed.undo_push`
  - `:return` — `:last` (default), `:all`, a bound atom name, `{:step, idx}`, or
    `{:to_term, target}` / `{:to_term, target, max_depth}`
  - `:timeout` — call timeout in milliseconds (default: `30_000`)
  """
  @spec commit(t(), GenServer.server(), keyword()) :: {:ok, term()} | {:error, Error.t()}
  def commit(%__MODULE__{} = tx, session, opts \\ []) do
    timeout = Keyword.get(opts, :timeout, 30_000)
    command = compile(tx, opts)
    Session.request(session, command, timeout)
  end

  defp append_op(%__MODULE__{} = tx, op, opts) do
    idx = tx.next_index

    bindings =
      case Keyword.get(opts, :as) do
        nil -> tx.bindings
        name when is_atom(name) -> Map.put(tx.bindings, name, idx)
      end

    %{tx | ops: [op | tx.ops], bindings: bindings, next_index: idx + 1}
  end

  defp resolve_target(%__MODULE__{next_index: n}, :last) when n > 0, do: {:step, n - 1}
  defp resolve_target(_tx, {:step, idx}), do: {:step, idx}
  defp resolve_target(_tx, %Ref{} = ref), do: Protocol.encode_value(ref)

  defp resolve_target(%__MODULE__{bindings: bindings}, name) when is_atom(name) do
    {:step, Map.fetch!(bindings, name)}
  end

  defp encode_args(tx, args) do
    Enum.map(args, &encode_arg(tx, &1))
  end

  defp encode_kwargs(_tx, nil), do: nil
  defp encode_kwargs(_tx, []), do: nil
  defp encode_kwargs(_tx, map) when is_map(map) and map_size(map) == 0, do: nil

  defp encode_kwargs(tx, kwargs) do
    Map.new(kwargs, fn {k, v} -> {to_string(k), encode_arg(tx, v)} end)
  end

  defp encode_arg(tx, {:bind, name}) when is_atom(name), do: ref(tx, name)
  defp encode_arg(_tx, {:step, idx}), do: {:step, idx}
  defp encode_arg(_tx, %Ref{} = ref), do: Protocol.encode_value(ref)
  defp encode_arg(_tx, {:bytes, bin}), do: {:bytes, bin}

  defp encode_arg(tx, list) when is_list(list) do
    Enum.map(list, &encode_arg(tx, &1))
  end

  defp encode_arg(tx, map) when is_map(map) and not is_struct(map) do
    Map.new(map, fn {k, v} -> {encode_map_key(k), encode_arg(tx, v)} end)
  end

  defp encode_arg(tx, tuple) when is_tuple(tuple) do
    tuple
    |> Tuple.to_list()
    |> Enum.map(&encode_arg(tx, &1))
    |> List.to_tuple()
  end

  defp encode_arg(_tx, value), do: Protocol.encode_value(value)

  defp encode_map_key(k) when is_atom(k), do: Atom.to_string(k)
  defp encode_map_key(k), do: k

  defp split_last_attr([single], opts), do: {opts, [], single}

  defp split_last_attr(attrs, opts) do
    {init, [last]} = Enum.split(attrs, -1)
    {opts, init, last}
  end

  defp build_batch_opts(tx, opts) do
    base = %{}

    base =
      case Keyword.get(opts, :undo) do
        label when is_binary(label) -> Map.put(base, :undo, label)
        _ -> base
      end

    case Keyword.get(opts, :return, :last) do
      :last ->
        base

      :all ->
        Map.put(base, :return, :all)

      {:step, idx} ->
        Map.put(base, :return, {:step, idx})

      {:to_term, target} ->
        {:step, idx} = resolve_target(tx, target)
        Map.put(base, :return, {:to_term, idx, 16})

      {:to_term, target, depth} ->
        {:step, idx} = resolve_target(tx, target)
        Map.put(base, :return, {:to_term, idx, depth})

      name when is_atom(name) ->
        {:step, idx} = resolve_target(tx, name)
        Map.put(base, :return, {:step, idx})
    end
  end
end
