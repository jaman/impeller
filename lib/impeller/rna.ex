defmodule Impeller.RNA do
  @moduledoc """
  Runtime introspector for Blender's RNA operator metadata (`bpy.ops`).

  Queries a connected Blender session directly via Python C-API transactions to
  discover operator categories, names, docstrings, property types, and enum values.
  Used by `Impeller.Codegen` and `mix impeller.gen.ops`.

  ## Usage

      {:ok, session} = Impeller.start_headless()
      {:ok, categories} = Impeller.RNA.operator_categories(session)
      {:ok, info} = Impeller.RNA.describe_operator(session, :mesh, :primitive_cube_add)
      info.properties |> Enum.map(&{&1.identifier, &1.type})
  """

  alias Impeller.{Error, Transaction}

  @type property_info :: %{
          identifier: String.t(),
          type: String.t(),
          description: String.t(),
          required: boolean(),
          enum_items: [String.t()]
        }

  @type operator_info :: %{
          category: String.t(),
          name: String.t(),
          identifier: String.t(),
          label: String.t(),
          description: String.t(),
          properties: [property_info()]
        }

  @doc """
  Lists all public `bpy.ops` category names available in the connected Blender instance.
  """
  @spec operator_categories(GenServer.server()) :: {:ok, [String.t()]} | {:error, Error.t()}
  def operator_categories(session) do
    with {:ok, ops_ref} <-
           Impeller.transaction(session, [], fn tx ->
             {tx, bpy} = Transaction.ensure_bpy(tx)
             Transaction.getattr(tx, bpy, :ops)
           end),
         {:ok, names} <- Impeller.dir(ops_ref) do
      Impeller.release(ops_ref)
      {:ok, names |> Enum.reject(&dunder?/1) |> Enum.sort()}
    end
  end

  @doc """
  Lists all public operator names inside `bpy.ops.<category>`.
  """
  @spec operators_in_category(GenServer.server(), String.t() | atom()) ::
          {:ok, [String.t()]} | {:error, Error.t()}
  def operators_in_category(session, category) do
    cat_str = to_string(category)

    with {:ok, cat_ref} <-
           Impeller.transaction(session, [], fn tx ->
             {tx, bpy} = Transaction.ensure_bpy(tx)
             Transaction.get_path(tx, bpy, [:ops, cat_str])
           end),
         {:ok, names} <- Impeller.dir(cat_ref) do
      Impeller.release(cat_ref)
      {:ok, names |> Enum.reject(&dunder?/1) |> Enum.sort()}
    end
  end

  @doc """
  Introspects a single Blender operator `bpy.ops.<category>.<operator_name>` and
  returns its RNA metadata and property specifications.
  """
  @spec describe_operator(GenServer.server(), String.t() | atom(), String.t() | atom()) ::
          {:ok, operator_info()} | {:error, Error.t()}
  def describe_operator(session, category, operator_name) do
    cat_str = to_string(category)
    op_str = to_string(operator_name)

    with {:ok, header} <- fetch_operator_header(session, cat_str, op_str),
         {:ok, properties} <-
           fetch_operator_properties(session, cat_str, op_str, header.prop_keys) do
      {:ok,
       %{
         category: cat_str,
         name: op_str,
         identifier: header.identifier,
         label: header.label,
         description: header.description,
         properties: properties
       }}
    end
  end

  @doc """
  Introspects all operators inside a `bpy.ops.<category>` namespace.
  """
  @spec describe_category(GenServer.server(), String.t() | atom()) ::
          {:ok, [operator_info()]} | {:error, Error.t()}
  def describe_category(session, category) do
    cat_str = to_string(category)

    with {:ok, op_names} <- operators_in_category(session, cat_str) do
      collect_operators(session, cat_str, op_names, [])
    end
  end

  defp collect_operators(_session, _cat, [], acc), do: {:ok, Enum.reverse(acc)}

  defp collect_operators(session, cat, [name | rest], acc) do
    case describe_operator(session, cat, name) do
      {:ok, info} -> collect_operators(session, cat, rest, [info | acc])
      {:error, _reason} -> collect_operators(session, cat, rest, acc)
    end
  end

  defp fetch_operator_header(session, cat_str, op_str) do
    with {:ok, results} <-
           Impeller.transaction(session, [return: :all], fn tx ->
             {tx, bpy} = Transaction.ensure_bpy(tx)

             tx
             |> Transaction.get_path(bpy, [:ops, cat_str, op_str])
             |> Transaction.call_method(:last, :get_rna_type, [], [], as: :rna)
             |> Transaction.getattr(:rna, :identifier)
             |> Transaction.getattr(:rna, :name)
             |> Transaction.getattr(:rna, :description)
             |> Transaction.getattr(:rna, :properties)
             |> Transaction.call_method(:last, :keys)
           end),
         [identifier, label, description, _props_ref, keys_ref] <- Enum.take(results, -5),
         {:ok, prop_keys} <- materialize_keys(keys_ref) do
      release_refs(results)

      filtered_keys = Enum.reject(prop_keys, &(&1 == "rna_type"))

      {:ok,
       %{
         identifier: to_string(identifier || ""),
         label: to_string(label || ""),
         description: to_string(description || ""),
         prop_keys: filtered_keys
       }}
    end
  end

  defp fetch_operator_properties(_session, _cat_str, _op_str, []), do: {:ok, []}

  defp fetch_operator_properties(session, cat_str, op_str, prop_keys) do
    with {:ok, results} <- run_property_batch(session, cat_str, op_str, prop_keys) do
      prop_values = Enum.drop(results, Kernel.length(results) - Kernel.length(prop_keys) * 4)
      props = decode_property_chunks(prop_keys, Enum.chunk_every(prop_values, 4))
      release_refs(results)
      {:ok, props}
    end
  end

  defp run_property_batch(session, cat_str, op_str, prop_keys) do
    Impeller.transaction(session, [return: :all], fn tx ->
      {tx, bpy} = Transaction.ensure_bpy(tx)

      base_tx =
        tx
        |> Transaction.get_path(bpy, [:ops, cat_str, op_str])
        |> Transaction.call_method(:last, :get_rna_type)
        |> Transaction.getattr(:last, :properties, as: :props)

      Enum.reduce(prop_keys, base_tx, &append_property_reads/2)
    end)
  end

  defp append_property_reads(key, tx) do
    tx
    |> Transaction.getitem(:props, key, as: :cur_prop)
    |> Transaction.getattr(:cur_prop, :type)
    |> Transaction.getattr(:cur_prop, :description)
    |> Transaction.getattr(:cur_prop, :is_required)
  end

  defp decode_property_chunks(prop_keys, chunks) do
    Enum.zip_with(prop_keys, chunks, fn key, [prop_ref, type, desc, required] ->
      %{
        identifier: key,
        type: to_string(type || "UNKNOWN"),
        description: to_string(desc || ""),
        required: required == true,
        enum_items: maybe_fetch_enum_items(prop_ref, type)
      }
    end)
  end

  defp maybe_fetch_enum_items(%Impeller.Ref{} = prop_ref, "ENUM") do
    with {:ok, items_ref} <- Impeller.getattr(prop_ref, :enum_items),
         {:ok, keys_ref} <- Impeller.call_method(items_ref, :keys),
         {:ok, keys} <- materialize_keys(keys_ref) do
      Impeller.release([items_ref, keys_ref])
      keys
    else
      _ -> []
    end
  end

  defp maybe_fetch_enum_items(_prop_ref, _type), do: []

  defp materialize_keys(%Impeller.Ref{} = ref), do: Impeller.to_term(ref, 2)
  defp materialize_keys(list) when is_list(list), do: {:ok, list}

  defp release_refs(results) do
    refs = Enum.filter(results, &match?(%Impeller.Ref{generation: g} when g > 0, &1))
    Impeller.release(refs)
    :ok
  end

  defp dunder?("__" <> _), do: true
  defp dunder?(_), do: false
end
