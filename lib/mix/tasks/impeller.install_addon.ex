defmodule Mix.Tasks.Impeller.InstallAddon do
  @shortdoc "Installs the Impeller Live Bridge addon into Blender"

  @moduledoc """
  Installs `impeller_live.py` into Blender's user addons directory with
  `DEFAULT_PRIV_DIR` configured to point at this Impeller build's `priv/`
  directory containing `_impeller_bridge.abi3.so`.

  ## Examples

      mix impeller.install_addon
      mix impeller.install_addon --addons-dir /custom/blender/addons
  """

  use Mix.Task

  alias Impeller.Blender

  @switches [
    addons_dir: :string,
    blender_bin: :string
  ]

  @impl Mix.Task
  def run(argv) do
    Mix.Task.run("app.start")
    {opts, _args, _invalid} = OptionParser.parse(argv, strict: @switches)

    case Blender.install_addon(opts) do
      {:ok, dest} ->
        Mix.shell().info("Installed Impeller Live Bridge addon to #{dest}")
        Mix.shell().info("Enable 'Impeller Live Bridge' in Blender Preferences > Add-ons.")

      {:error, reason} ->
        Mix.raise("Failed to install Impeller addon: #{inspect(reason)}")
    end
  end
end
