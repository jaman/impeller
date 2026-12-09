defmodule Impeller.Protocol do
  @moduledoc """
  Encodes and decodes Elixir values for the Impeller Erlang External Term Format
  (ETF) wire protocol spoken by `_impeller_bridge`.

  ## Type Mapping

  | Elixir | Wire Tag | Python |
  | --- | --- | --- |
  | `nil` / `true` / `false` | atom | `None` / `True` / `False` |
  | `"text"` (UTF-8 binary) | binary | `str` |
  | `Impeller.Protocol.bytes(bin)` | `{:bytes, bin}` | `bytes` |
  | `{x, y, z}` | tuple | `tuple` |
  | `[1, 2, 3]` | list | `list` |
  | `MapSet.new(["FINISHED"])` | `{:set, [...]}` | `set` |
  | `%{key: val}` | map | `dict` |
  | `%Impeller.Ref{}` | `{:impeller_ref, gen, id}` | `PyObject*` lookup |

  ## Examples

      iex> ref = Impeller.Ref.new(self(), 2, 7)
      iex> Impeller.Protocol.encode_value(%{
      ...>   obj: ref,
      ...>   flags: MapSet.new(["FINISHED"]),
      ...>   raw: Impeller.Protocol.bytes(<<1, 2, 3>>),
      ...>   coords: {1.0, 2.0, 3.0}
      ...> })
      %{
        "coords" => {1.0, 2.0, 3.0},
        "flags" => {:set, ["FINISHED"]},
        "obj" => {:impeller_ref, 2, 7},
        "raw" => {:bytes, <<1, 2, 3>>}
      }

      iex> wire = :erlang.term_to_binary({42, {:ok, %{status: {:set, ["FINISHED"]}, data: {:bytes, <<0, 255>>}}}})
      iex> {:ok, 42, {:ok, decoded}} = Impeller.Protocol.decode_frame(wire, self())
      iex> {decoded.status, decoded.data}
      {MapSet.new(["FINISHED"]), <<0, 255>>}
  """

  alias Impeller.Ref

  @doc """
  Wraps raw binary bytes so the C bridge constructs a Python `bytes` object
  instead of a UTF-8 `str`.
  """
  @spec bytes(binary()) :: {:bytes, binary()}
  def bytes(binary) when is_binary(binary), do: {:bytes, binary}

  @doc """
  Encodes an Elixir term into the wire representation expected by `_impeller_bridge`.
  """
  @spec encode_value(term()) :: term()
  def encode_value(%Ref{generation: gen, id: id}), do: {:impeller_ref, gen, id}
  def encode_value(%MapSet{} = set), do: {:set, Enum.map(set, &encode_value/1)}
  def encode_value({:bytes, bin}) when is_binary(bin), do: {:bytes, bin}
  def encode_value({:step, idx}) when is_integer(idx) and idx >= 0, do: {:step, idx}

  def encode_value({:tuple, items}) when is_list(items),
    do: {:tuple, Enum.map(items, &encode_value/1)}

  def encode_value({:set, items}) when is_list(items),
    do: {:set, Enum.map(items, &encode_value/1)}

  def encode_value(map) when is_map(map) do
    Map.new(map, fn {k, v} -> {encode_map_key(k), encode_value(v)} end)
  end

  def encode_value(list) when is_list(list) do
    Enum.map(list, &encode_value/1)
  end

  def encode_value(tuple) when is_tuple(tuple) do
    tuple
    |> Tuple.to_list()
    |> Enum.map(&encode_value/1)
    |> List.to_tuple()
  end

  def encode_value(other), do: other

  @doc """
  Encodes keyword or map options into a Python kwargs map (or `nil` when empty).
  """
  @spec encode_kwargs(keyword() | map() | nil) :: map() | nil
  def encode_kwargs(nil), do: nil
  def encode_kwargs([]), do: nil
  def encode_kwargs(map) when is_map(map) and map_size(map) == 0, do: nil

  def encode_kwargs(opts) when is_list(opts) do
    Map.new(opts, fn {k, v} -> {encode_map_key(k), encode_value(v)} end)
  end

  def encode_kwargs(opts) when is_map(opts) do
    Map.new(opts, fn {k, v} -> {encode_map_key(k), encode_value(v)} end)
  end

  @doc """
  Encodes a `{req_id, command}` frame into Erlang External Term Format binary.
  """
  @spec encode_frame(pos_integer(), term()) :: binary()
  def encode_frame(req_id, command) when is_integer(req_id) and req_id > 0 do
    :erlang.term_to_binary({req_id, command})
  end

  @doc """
  Decodes an incoming ETF frame binary into `{req_id, {:ok, term} | {:error, reason}}`.
  """
  @spec decode_frame(binary(), GenServer.server()) ::
          {:ok, non_neg_integer(), {:ok, term()} | {:error, term()}} | {:error, term()}
  def decode_frame(binary, session) when is_binary(binary) do
    case :erlang.binary_to_term(binary) do
      {req_id, {:ok, value}} ->
        {:ok, req_id, {:ok, decode_value(value, session)}}

      {req_id, {:error, reason}} ->
        {:ok, req_id, {:error, reason}}

      other ->
        {:error, {:invalid_frame, other}}
    end
  end

  @doc """
  Recursively converts wire tags (`{:impeller_ref, gen, id}`, `{:set, list}`,
  `{:bytes, bin}`) into Elixir structs and native values.
  """
  @spec decode_value(term(), GenServer.server()) :: term()
  def decode_value({:impeller_ref, gen, id}, session), do: Ref.new(session, gen, id)
  def decode_value({:set, items}, session), do: MapSet.new(items, &decode_value(&1, session))
  def decode_value({:bytes, bin}, _session) when is_binary(bin), do: bin

  def decode_value(list, session) when is_list(list) do
    Enum.map(list, &decode_value(&1, session))
  end

  def decode_value(map, session) when is_map(map) do
    Map.new(map, fn {k, v} -> {decode_value(k, session), decode_value(v, session)} end)
  end

  def decode_value(tuple, session) when is_tuple(tuple) do
    tuple
    |> Tuple.to_list()
    |> Enum.map(&decode_value(&1, session))
    |> List.to_tuple()
  end

  def decode_value(other, _session), do: other

  defp encode_map_key(key) when is_atom(key), do: Atom.to_string(key)
  defp encode_map_key(key), do: encode_value(key)
end
