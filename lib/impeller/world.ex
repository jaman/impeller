defmodule Impeller.World do
  @moduledoc """
  World environment, dark studio backdrop, and volumetric haze configuration for Blender.

  Supports solid/dark studio worlds and EEVEE/Cycles volumetric scatter haze over
  `Impeller.Transaction`.
  """

  alias Impeller.{Error, Shader, Transaction}

  @doc """
  Configures a dark cinematic studio world with optional volumetric scatter haze.

  Options:
  - `:name` — world name (default `"StudioWorld"`)
  - `:background_color` — RGB/RGBA tuple or hex string (default `{0.008, 0.010, 0.014, 1.0}`)
  - `:background_strength` — float (default `0.4`)
  - `:volume_density` — float volumetric scatter density (`0.0` disables volume, default `0.025`)
  - `:volume_color` — volume scatter tint (default `{0.72, 0.82, 1.0, 1.0}`)
  - `:volume_anisotropy` — forward scattering `-1.0..1.0` (default `0.55`)
  - `:volumetric_end` — EEVEE volumetric clip end in meters (default `40.0`)
  - `:volumetric_samples` — EEVEE volumetric samples (default `64`)
  """
  @spec setup_studio(GenServer.server(), keyword()) :: {:ok, term()} | {:error, Error.t()}
  def setup_studio(session, opts \\ []) do
    {tx_opts, world_opts} = Keyword.split(opts, [:undo, :timeout])

    Impeller.transaction(session, tx_opts, fn tx ->
      tx_setup_studio(tx, world_opts)
    end)
  end

  @doc """
  Appends dark studio world + optional volumetric haze steps to `tx`.
  """
  @spec tx_setup_studio(Transaction.t(), keyword()) :: Transaction.t()
  def tx_setup_studio(%Transaction{} = tx, opts \\ []) do
    {tx, bpy} = Transaction.ensure_bpy(tx)
    name = Keyword.get(opts, :name, "StudioWorld")

    bg_color =
      Shader.normalize_rgba(Keyword.get(opts, :background_color, {0.008, 0.010, 0.014, 1.0}))

    bg_strength = Keyword.get(opts, :background_strength, 0.4) * 1.0
    vol_density = Keyword.get(opts, :volume_density, 0.025) * 1.0
    vol_color = Shader.normalize_rgba(Keyword.get(opts, :volume_color, {0.72, 0.82, 1.0, 1.0}))
    vol_aniso = Keyword.get(opts, :volume_anisotropy, 0.55) * 1.0
    vol_end = Keyword.get(opts, :volumetric_end, 40.0) * 1.0
    vol_samples = Keyword.get(opts, :volumetric_samples, 64)

    tx =
      tx
      |> Transaction.get_path(bpy, [:data, :worlds])
      |> Transaction.call_method(:last, :new, [name], [], as: :world)
      |> Transaction.setattr(:world, :use_nodes, true)
      |> Transaction.get_path(bpy, [:context, :scene], as: :scene)
      |> Transaction.setattr(:scene, :world, {:bind, :world})
      |> Transaction.get_path(:world, [:node_tree, :nodes], as: :w_nodes)
      |> Transaction.get_path(:world, [:node_tree, :links], as: :w_links)
      |> Transaction.call_method(:w_nodes, :clear)
      |> Transaction.call_method(:w_nodes, :new, ["ShaderNodeOutputWorld"], [], as: :w_out)
      |> Transaction.call_method(:w_nodes, :new, ["ShaderNodeBackground"], [], as: :w_bg)
      |> set_node_input(:w_bg, "Color", bg_color)
      |> set_node_input(:w_bg, "Strength", bg_strength)
      |> link_sockets(:w_links, :w_bg, "Background", :w_out, "Surface")

    if vol_density > 0.0 do
      tx
      |> Transaction.call_method(:w_nodes, :new, ["ShaderNodeVolumeScatter"], [], as: :w_vol)
      |> set_node_input(:w_vol, "Color", vol_color)
      |> set_node_input(:w_vol, "Density", vol_density)
      |> set_node_input(:w_vol, "Anisotropy", vol_aniso)
      |> link_sockets(:w_links, :w_vol, "Volume", :w_out, "Volume")
      |> Transaction.getattr(:scene, :eevee, as: :eevee)
      |> Transaction.set_attrs(:eevee,
        volumetric_start: 0.2,
        volumetric_end: vol_end,
        volumetric_samples: vol_samples,
        use_volumetric_shadows: true
      )
    else
      tx
    end
  end

  defp set_node_input(tx, node, socket, value) do
    tx
    |> Transaction.getattr(node, :inputs)
    |> Transaction.getitem(:last, socket)
    |> Transaction.setattr(:last, :default_value, value)
  end

  defp link_sockets(tx, links, from_node, from_sock, to_node, to_sock) do
    tx
    |> Transaction.getattr(from_node, :outputs)
    |> Transaction.getitem(:last, from_sock, as: :ws_from)
    |> Transaction.getattr(to_node, :inputs)
    |> Transaction.getitem(:last, to_sock, as: :ws_to)
    |> Transaction.call_method(links, :new, [{:bind, :ws_from}, {:bind, :ws_to}])
  end
end
