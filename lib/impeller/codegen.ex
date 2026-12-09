defmodule Impeller.Codegen do
  @moduledoc """
  Generates formatted Elixir wrapper modules for Blender `bpy.ops` categories
  from runtime `Impeller.RNA` metadata.

  Each Blender operator emits two functions with distinct, consistent return types:
  - `<op_name>(session, kwargs \\\\ [], opts \\\\ [])` — executes directly on a session and returns `{:ok, MapSet.t()} | {:error, Impeller.Error.t()}`
  - `tx_<op_name>(tx, kwargs \\\\ [], opts \\\\ [])` — appends to an `Impeller.Transaction` and returns `Impeller.Transaction.t()`

  For CLI generation, see `mix impeller.gen.ops`.

  ## Examples

      iex> Impeller.Codegen.camelize("export_scene")
      "ExportScene"

      iex> Impeller.Codegen.safe_function_name("and")
      "op_and"

      iex> Impeller.Codegen.safe_function_name("primitive_cube_add")
      "primitive_cube_add"

      iex> op = %{
      ...>   category: "mesh",
      ...>   name: "and",
      ...>   identifier: "MESH_OT_and",
      ...>   label: "And",
      ...>   description: "Boolean helper",
      ...>   properties: [
      ...>     %{identifier: "mode", type: "ENUM", description: "Mode", required: false, enum_items: ["A", "B"]}
      ...>   ]
      ...> }
      iex> source = Impeller.Codegen.render_ops_module("mesh", [op], namespace: "DemoOps")
      iex> source =~ "defmodule DemoOps.Mesh do" and source =~ "def tx_op_and("
      true
  """

  alias Impeller.RNA

  @reserved_words MapSet.new(~w(
    after and catch do else end false fn in nil not or rescue true when
  ))

  @doc """
  Renders formatted Elixir source code for a `bpy.ops.<category>` wrapper module.

  Options:
  - `:namespace` — parent module prefix (default: `Impeller.Ops`)
  """
  @spec render_ops_module(String.t(), [RNA.operator_info()], keyword()) :: String.t()
  def render_ops_module(category, operators, opts \\ [])
      when is_binary(category) and is_list(operators) do
    namespace = Keyword.get(opts, :namespace, "Impeller.Ops")
    mod_name = "#{namespace}.#{camelize(category)}"

    body =
      operators
      |> Enum.sort_by(& &1.name)
      |> Enum.map(&render_operator/1)

    source =
      IO.iodata_to_binary([
        "defmodule ",
        mod_name,
        " do\n",
        "  @moduledoc \"\"\"\n",
        "  Generated Impeller bindings for `bpy.ops.",
        category,
        "`.\n",
        "  \"\"\"\n\n",
        "  alias Impeller.{Error, Transaction}\n\n",
        body,
        "end\n"
      ])

    source
    |> Code.format_string!()
    |> IO.iodata_to_binary()
    |> Kernel.<>("\n")
  end

  @doc """
  Converts a snake_case Blender category name into a PascalCase Elixir module segment.
  """
  @spec camelize(String.t()) :: String.t()
  def camelize(name) when is_binary(name) do
    name
    |> String.split("_", trim: true)
    |> Enum.map_join(&String.capitalize/1)
  end

  @doc """
  Sanitizes a Blender operator identifier into a valid Elixir function name.
  """
  @spec safe_function_name(String.t()) :: String.t()
  def safe_function_name(name) when is_binary(name) do
    if MapSet.member?(@reserved_words, name) do
      "op_" <> name
    else
      name
    end
  end

  defp render_operator(op) do
    fn_name = safe_function_name(op.name)
    doc_text = build_operator_doc(op)

    [
      "  @doc \"\"\"\n",
      doc_text,
      "  \"\"\"\n",
      "  @spec ",
      fn_name,
      "(GenServer.server(), keyword() | map(), keyword()) :: {:ok, MapSet.t()} | {:error, Error.t()}\n",
      "  def ",
      fn_name,
      "(session, kwargs \\\\ [], opts \\\\ []) do\n",
      "    Impeller.op(session, \"",
      op.category,
      "\", \"",
      op.name,
      "\", kwargs, opts)\n",
      "  end\n\n",
      "  @doc \"\"\"\n",
      "  Appends `bpy.ops.",
      op.category,
      ".",
      op.name,
      "` to an `Impeller.Transaction`.\n",
      "  \"\"\"\n",
      "  @spec tx_",
      fn_name,
      "(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()\n",
      "  def tx_",
      fn_name,
      "(%Transaction{} = tx, kwargs \\\\ [], opts \\\\ []) do\n",
      "    Transaction.op(tx, \"",
      op.category,
      "\", \"",
      op.name,
      "\", kwargs, opts)\n",
      "  end\n\n"
    ]
  end

  defp build_operator_doc(op) do
    summary =
      case String.trim(op.description) do
        "" -> "Calls `bpy.ops.#{op.category}.#{op.name}`."
        desc -> escape_heredoc(desc)
      end

    props_doc =
      case op.properties do
        [] ->
          []

        props ->
          lines = Enum.map(props, &format_property_line/1)
          ["\n  ## Options\n\n", lines]
      end

    ["  ", summary, "\n", props_doc]
  end

  defp format_property_line(prop) do
    desc =
      case String.trim(prop.description) do
        "" -> ""
        text -> " — " <> escape_heredoc(text)
      end

    enum_hint =
      case prop.enum_items do
        [] ->
          ""

        items ->
          " (values: " <> Enum.map_join(Enum.take(items, 8), ", ", &"`#{inspect(&1)}`") <> ")"
      end

    ["  - `:", prop.identifier, "` (`", prop.type, "`)", desc, enum_hint, "\n"]
  end

  defp escape_heredoc(text) do
    text
    |> String.replace("\"\"\"", "\\\"\\\"\\\"")
    |> String.replace("\r\n", " ")
    |> String.replace("\n", " ")
  end
end
