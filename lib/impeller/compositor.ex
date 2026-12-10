defmodule Impeller.Compositor do
  @moduledoc """
  Blender 5.x compositor post-processing and OpenColorIO color management.

  Configures AgX/Filmic view transforms and builds a composable `CompositorNodeTree`
  (`scene.compositing_node_group` in Blender 5.x) with Bloom / Fog Glow Glare,
  Lens Distortion / Chromatic Dispersion, and Procedural Film Grain.
  """

  alias Impeller.{Error, Transaction}

  @mix_rgba_fac 0
  @mix_rgba_a 6
  @mix_rgba_b 7
  @mix_rgba_out 2

  @doc """
  Configures scene color management (`AgX`, `Filmic`, or `Standard`, look, exposure, gamma).

  Options:
  - `:view_transform` — `"AgX"` (default), `"Filmic"`, or `"Standard"`
  - `:look` — e.g. `"AgX - Punchy"`, `"AgX - High Contrast"`, `"None"` (default `"None"`)
  - `:exposure` — float stops (default `0.0`)
  - `:gamma` — float (default `1.0`)
  """
  @spec set_color_management(GenServer.server(), keyword()) ::
          {:ok, term()} | {:error, Error.t()}
  def set_color_management(session, opts \\ []) do
    {tx_opts, cm_opts} = Keyword.split(opts, [:undo, :timeout])

    Impeller.transaction(session, tx_opts, fn tx ->
      tx_set_color_management(tx, cm_opts)
    end)
  end

  @doc """
  Appends color management configuration steps to `tx`.
  """
  @spec tx_set_color_management(Transaction.t(), keyword()) :: Transaction.t()
  def tx_set_color_management(%Transaction{} = tx, opts \\ []) do
    {tx, bpy} = Transaction.ensure_bpy(tx)
    view_transform = Keyword.get(opts, :view_transform, "AgX")
    look = Keyword.get(opts, :look, "None")
    exposure = Keyword.get(opts, :exposure, 0.0) * 1.0
    gamma = Keyword.get(opts, :gamma, 1.0) * 1.0

    tx
    |> Transaction.get_path(bpy, [:context, :scene, :view_settings], as: :view_settings)
    |> Transaction.set_attrs(:view_settings,
      view_transform: view_transform,
      look: look,
      exposure: exposure,
      gamma: gamma
    )
  end

  @doc """
  Configures a cinematic Blender 5.x compositor pipeline with Bloom/Fog Glow glare,
  optional subtle chromatic lens dispersion, and procedural film grain.

  Options:
  - `:name` — compositor node group name (default `"ImpellerCinemaComp"`)
  - `:bloom` — boolean or keyword (`type: "Bloom" | "Fog Glow" | "Streaks"`, `quality: "High"`,
    `threshold: 1.0`, `strength: 0.7`, `size: 0.65`) (default `true`)
  - `:dispersion` — chromatic dispersion float `0.0..0.05` (`0.0` disables, default `0.004`)
  - `:distortion` — lens distortion float (default `0.0`)
  - `:film_grain` — grain blend intensity `0.0..0.3` (`0.0` disables, default `0.04`)
  - `:grain_scale` — procedural noise scale (default `650.0`)
  - `:color_management` — optional keyword passed to `tx_set_color_management/2`
  """
  @spec setup_cinema(GenServer.server(), keyword()) :: {:ok, term()} | {:error, Error.t()}
  def setup_cinema(session, opts \\ []) do
    {tx_opts, comp_opts} = Keyword.split(opts, [:undo, :timeout])

    Impeller.transaction(session, tx_opts, fn tx ->
      tx_setup_cinema(tx, comp_opts)
    end)
  end

  @doc """
  Appends cinematic compositor node group setup steps to `tx`.
  """
  @spec tx_setup_cinema(Transaction.t(), keyword()) :: Transaction.t()
  def tx_setup_cinema(%Transaction{} = tx, opts \\ []) do
    {tx, bpy} = Transaction.ensure_bpy(tx)
    name = Keyword.get(opts, :name, "ImpellerCinemaComp")
    bloom = Keyword.get(opts, :bloom, true)
    dispersion = Keyword.get(opts, :dispersion, 0.004) * 1.0
    distortion = Keyword.get(opts, :distortion, 0.0) * 1.0
    film_grain = Keyword.get(opts, :film_grain, 0.04) * 1.0
    grain_scale = Keyword.get(opts, :grain_scale, 650.0) * 1.0

    tx =
      case Keyword.get(opts, :color_management) do
        nil -> tx
        cm_opts -> tx_set_color_management(tx, cm_opts)
      end

    tx =
      tx
      |> Transaction.get_path(bpy, [:context, :scene], as: :comp_scene)
      |> Transaction.get_path(:comp_scene, [:render])
      |> Transaction.setattr(:last, :use_compositing, true)
      |> Transaction.get_path(bpy, [:data, :node_groups])
      |> Transaction.call_method(:last, :new, [name, "CompositorNodeTree"], [], as: :comp_ng)
      |> Transaction.setattr(:comp_scene, :compositing_node_group, {:bind, :comp_ng})
      |> Transaction.getattr(:comp_ng, :interface)
      |> Transaction.call_method(
        :last,
        :new_socket,
        [],
        name: "Image",
        in_out: "OUTPUT",
        socket_type: "NodeSocketColor"
      )
      |> Transaction.getattr(:comp_ng, :nodes, as: :c_nodes)
      |> Transaction.getattr(:comp_ng, :links, as: :c_links)
      |> Transaction.call_method(:c_nodes, :new, ["CompositorNodeRLayers"], [], as: :c_rl)
      |> Transaction.call_method(:c_nodes, :new, ["NodeGroupOutput"], [], as: :c_out)

    {tx, current_node, current_out} = maybe_add_bloom(tx, bloom, :c_rl, "Image")

    {tx, current_node, current_out} =
      maybe_add_lens(tx, distortion, dispersion, current_node, current_out)

    {tx, current_node, current_out} =
      maybe_add_grain(tx, film_grain, grain_scale, current_node, current_out)

    link_comp(tx, current_node, current_out, :c_out, "Image")
  end

  defp maybe_add_bloom(tx, false, node, out_sock), do: {tx, node, out_sock}

  defp maybe_add_bloom(tx, bloom, prev_node, prev_out) do
    opts = if is_list(bloom), do: bloom, else: []
    glare_type = Keyword.get(opts, :type, "Bloom")
    quality = Keyword.get(opts, :quality, "High")
    threshold = Keyword.get(opts, :threshold, 1.0) * 1.0
    strength = Keyword.get(opts, :strength, 0.7) * 1.0
    size = Keyword.get(opts, :size, 0.65) * 1.0

    tx =
      tx
      |> Transaction.call_method(:c_nodes, :new, ["CompositorNodeGlare"], [], as: :c_glare)
      |> set_comp_input(:c_glare, "Type", glare_type)
      |> set_comp_input(:c_glare, "Quality", quality)
      |> set_comp_input(:c_glare, "Threshold", threshold)
      |> set_comp_input(:c_glare, "Strength", strength)
      |> set_comp_input(:c_glare, "Size", size)
      |> link_comp(prev_node, prev_out, :c_glare, "Image")

    {tx, :c_glare, "Image"}
  end

  defp maybe_add_lens(tx, distortion, dispersion, node, out_sock)
       when distortion == 0.0 and dispersion == 0.0 do
    {tx, node, out_sock}
  end

  defp maybe_add_lens(tx, distortion, dispersion, prev_node, prev_out) do
    tx =
      tx
      |> Transaction.call_method(:c_nodes, :new, ["CompositorNodeLensdist"], [], as: :c_lens)
      |> set_comp_input(:c_lens, "Distortion", distortion)
      |> set_comp_input(:c_lens, "Dispersion", dispersion)
      |> set_comp_input(:c_lens, "Fit", true)
      |> link_comp(prev_node, prev_out, :c_lens, "Image")

    {tx, :c_lens, "Image"}
  end

  defp maybe_add_grain(tx, grain, _scale, node, out_sock) when grain <= 0.0 do
    {tx, node, out_sock}
  end

  defp maybe_add_grain(tx, grain, grain_scale, prev_node, prev_out) do
    tx =
      tx
      |> Transaction.call_method(:c_nodes, :new, ["ShaderNodeTexNoise"], [], as: :c_noise)
      |> set_comp_input(:c_noise, "Scale", grain_scale)
      |> set_comp_input(:c_noise, "Detail", 2.0)
      |> Transaction.call_method(:c_nodes, :new, ["ShaderNodeMix"], [], as: :c_grain_mix)
      |> Transaction.set_attrs(:c_grain_mix, data_type: "RGBA", blend_type: "SOFT_LIGHT")
      |> set_comp_input(:c_grain_mix, @mix_rgba_fac, grain)
      |> link_comp(prev_node, prev_out, :c_grain_mix, @mix_rgba_a)
      |> link_comp(:c_noise, "Color", :c_grain_mix, @mix_rgba_b)

    {tx, :c_grain_mix, @mix_rgba_out}
  end

  defp set_comp_input(tx, node, socket, value) do
    tx
    |> Transaction.getattr(node, :inputs)
    |> Transaction.getitem(:last, socket)
    |> Transaction.setattr(:last, :default_value, value)
  end

  defp link_comp(tx, from_node, from_sock, to_node, to_sock) do
    tx
    |> Transaction.getattr(from_node, :outputs)
    |> Transaction.getitem(:last, from_sock, as: :cl_from)
    |> Transaction.getattr(to_node, :inputs)
    |> Transaction.getitem(:last, to_sock, as: :cl_to)
    |> Transaction.call_method(:c_links, :new, [{:bind, :cl_from}, {:bind, :cl_to}])
  end
end
