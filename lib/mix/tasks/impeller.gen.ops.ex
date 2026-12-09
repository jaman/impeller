defmodule Mix.Tasks.Impeller.Gen.Ops do
  @shortdoc "Generates Elixir wrapper modules for Blender bpy.ops categories"

  @moduledoc """
  Introspects a Blender instance's RNA metadata via `Impeller.RNA` and generates
  formatted Elixir wrapper modules under `lib/impeller/ops/` (or `--out`).

  ## Examples

      mix impeller.gen.ops mesh object wm export_scene import_scene
      mix impeller.gen.ops mesh --live --socket ~/.impeller/live.sock
      mix impeller.gen.ops mesh --out lib/my_app/blender_ops --namespace MyApp.BlenderOps
  """

  use Mix.Task

  alias Impeller.{Codegen, RNA}

  @switches [
    out: :string,
    namespace: :string,
    live: :boolean,
    socket: :string,
    blender_bin: :string
  ]

  @impl Mix.Task
  def run(argv) do
    Mix.Task.run("app.start")
    {opts, categories, _invalid} = OptionParser.parse(argv, strict: @switches)

    if categories == [] do
      Mix.raise(
        "Usage: mix impeller.gen.ops <category> [category ...] [--out DIR] [--namespace MOD]"
      )
    end

    out_dir = Keyword.get(opts, :out, "lib/impeller/ops")
    namespace = Keyword.get(opts, :namespace, "Impeller.Ops")

    case start_session(opts) do
      {:ok, session} ->
        try do
          File.mkdir_p!(out_dir)

          Enum.each(categories, fn category ->
            generate_category(session, category, out_dir, namespace)
          end)
        after
          Impeller.stop(session)
        end

      {:error, reason} ->
        Mix.raise("Failed to connect to Blender: #{inspect(reason)}")
    end
  end

  defp start_session(opts) do
    if Keyword.get(opts, :live, false) do
      live_opts =
        case Keyword.get(opts, :socket) do
          nil -> []
          path -> [socket: path]
        end

      Impeller.connect_live(live_opts)
    else
      headless_opts =
        case Keyword.get(opts, :blender_bin) do
          nil -> []
          bin -> [blender_bin: bin]
        end

      Impeller.start_headless(headless_opts)
    end
  end

  defp generate_category(session, category, out_dir, namespace) do
    Mix.shell().info("Introspecting bpy.ops.#{category}...")

    case RNA.describe_category(session, category) do
      {:ok, operators} ->
        source = Codegen.render_ops_module(category, operators, namespace: namespace)
        file_path = Path.join(out_dir, "#{category}.ex")
        File.write!(file_path, source)

        Mix.shell().info("Wrote #{file_path} (#{Kernel.length(operators)} operators)")

      {:error, error} ->
        Mix.raise("Failed to introspect bpy.ops.#{category}: #{Exception.message(error)}")
    end
  end
end
