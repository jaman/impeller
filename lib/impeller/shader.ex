defmodule Impeller.Shader do
  @moduledoc """
  Procedural Blender shader node graph builder and cinematic material presets.

  Executes directly over `Impeller.Transaction` against both headless workers and
  live interactive Blender GUI sessions. Provides low-level node graph operations
  (`create_material/3`, `build_graph/4`, `assign/4`, `keyframe_input/6`) as well as
  composable cinematic material presets (`metallic/3`, `heat_emissive/3`,
  `xray_wireframe/3`, `emissive_neon/3`, `translucent/3`).
  """

  alias Impeller.{Error, Ref, Transaction}

  @mix_rgba_fac 0
  @mix_rgba_a 6
  @mix_rgba_b 7
  @mix_rgba_out 2

  @doc """
  Creates or replaces a node-enabled material named `name` and returns its reference.
  """
  @spec create_material(GenServer.server(), String.t(), keyword()) ::
          {:ok, Ref.t()} | {:error, Error.t()}
  def create_material(session, name, opts \\ []) when is_binary(name) do
    Impeller.transaction(session, Keyword.put_new(opts, :return, :mat), fn tx ->
      tx_create_material(tx, name, :mat)
    end)
  end

  @doc """
  Appends steps to `tx` that create a node-enabled material `name` bound to `as_name`.
  """
  @spec tx_create_material(Transaction.t(), String.t(), atom()) :: Transaction.t()
  def tx_create_material(%Transaction{} = tx, name, as_name \\ :mat)
      when is_binary(name) and is_atom(as_name) do
    {tx, bpy} = Transaction.ensure_bpy(tx)

    tx
    |> Transaction.get_path(bpy, [:data, :materials])
    |> Transaction.call_method(:last, :new, [name], [], as: as_name)
    |> Transaction.setattr(as_name, :use_nodes, true)
  end

  @doc """
  Assigns `material_name` to `object_name`, replacing slot `slot_index` (default `0`)
  or appending if the object has no material slots yet.
  """
  @spec assign(GenServer.server(), String.t(), String.t(), keyword()) ::
          {:ok, term()} | {:error, Error.t()}
  def assign(session, object_name, material_name, opts \\ [])
      when is_binary(object_name) and is_binary(material_name) do
    Impeller.transaction(session, opts, fn tx ->
      tx_assign(tx, object_name, material_name)
    end)
  end

  @doc """
  Appends steps to `tx` that assign `material_name` to `object_name`.
  """
  @spec tx_assign(Transaction.t(), String.t(), String.t()) :: Transaction.t()
  def tx_assign(%Transaction{} = tx, object_name, material_name)
      when is_binary(object_name) and is_binary(material_name) do
    {tx, bpy} = Transaction.ensure_bpy(tx)

    tx
    |> Transaction.get_path(bpy, [:data, :objects])
    |> Transaction.getitem(:last, object_name)
    |> Transaction.get_path(:last, [:data, :materials], as: :obj_mats)
    |> Transaction.call_method(:obj_mats, :clear)
    |> Transaction.get_path(bpy, [:data, :materials])
    |> Transaction.getitem(:last, material_name, as: :target_mat)
    |> Transaction.call_method(:obj_mats, :append, [{:bind, :target_mat}])
  end

  @doc """
  Builds a custom shader node graph on material `name`.

  `spec` accepts:
  - `:nodes` — list of `%{id: atom(), type: String.t(), name: String.t(), attrs: map(), inputs: map()}`
  - `:links` — list of `{from_id, from_socket, to_id, to_socket}` where socket is a name or integer index
  - `:clear` — whether to clear default nodes first (default `true`)
  """
  @spec build_graph(GenServer.server(), String.t(), map(), keyword()) ::
          {:ok, Ref.t()} | {:error, Error.t()}
  def build_graph(session, name, spec, opts \\ []) when is_binary(name) and is_map(spec) do
    Impeller.transaction(session, Keyword.put_new(opts, :return, :mat), fn tx ->
      tx_build_graph(tx, name, spec)
    end)
  end

  @doc """
  Appends custom shader node graph construction steps to `tx`.
  """
  @spec tx_build_graph(Transaction.t(), String.t(), map()) :: Transaction.t()
  def tx_build_graph(%Transaction{} = tx, name, spec) when is_binary(name) and is_map(spec) do
    clear? = Map.get(spec, :clear, true)
    nodes = Map.get(spec, :nodes, [])
    links = Map.get(spec, :links, [])

    tx =
      tx
      |> tx_create_material(name, :mat)
      |> Transaction.get_path(:mat, [:node_tree, :nodes], as: :nodes)
      |> Transaction.get_path(:mat, [:node_tree, :links], as: :links)

    tx = if clear?, do: Transaction.call_method(tx, :nodes, :clear), else: tx

    tx =
      Enum.reduce(nodes, tx, fn node_spec, acc ->
        add_graph_node(acc, node_spec)
      end)

    Enum.reduce(links, tx, fn {from_id, from_sock, to_id, to_sock}, acc ->
      acc
      |> Transaction.getattr(from_id, :outputs)
      |> Transaction.getitem(:last, from_sock, as: :link_from)
      |> Transaction.getattr(to_id, :inputs)
      |> Transaction.getitem(:last, to_sock, as: :link_to)
      |> Transaction.call_method(:links, :new, [{:bind, :link_from}, {:bind, :link_to}])
    end)
  end

  @doc """
  Sets a named node input socket's `default_value` on an existing material.
  """
  @spec set_input(
          GenServer.server(),
          String.t(),
          String.t(),
          String.t() | integer(),
          term(),
          keyword()
        ) ::
          {:ok, term()} | {:error, Error.t()}
  def set_input(session, material_name, node_name, socket, value, opts \\ [])
      when is_binary(material_name) and is_binary(node_name) do
    Impeller.transaction(session, opts, fn tx ->
      tx_set_input(tx, material_name, node_name, socket, value)
    end)
  end

  @doc """
  Appends steps to `tx` that set a node input's `default_value`.
  """
  @spec tx_set_input(Transaction.t(), String.t(), String.t(), String.t() | integer(), term()) ::
          Transaction.t()
  def tx_set_input(%Transaction{} = tx, material_name, node_name, socket, value) do
    {tx, bpy} = Transaction.ensure_bpy(tx)

    tx
    |> Transaction.get_path(bpy, [:data, :materials])
    |> Transaction.getitem(:last, material_name)
    |> Transaction.get_path(:last, [:node_tree, :nodes])
    |> Transaction.getitem(:last, node_name)
    |> Transaction.getattr(:last, :inputs)
    |> Transaction.getitem(:last, socket)
    |> Transaction.setattr(:last, :default_value, value)
  end

  @doc """
  Keyframes a shader node input's `default_value` at `frame` with `value`.
  """
  @spec keyframe_input(
          GenServer.server(),
          String.t(),
          String.t(),
          String.t() | integer(),
          term(),
          number(),
          keyword()
        ) :: {:ok, term()} | {:error, Error.t()}
  def keyframe_input(session, material_name, node_name, socket, value, frame, opts \\ []) do
    Impeller.transaction(session, opts, fn tx ->
      tx_keyframe_input(tx, material_name, node_name, socket, value, frame)
    end)
  end

  @doc """
  Appends steps to `tx` that set and keyframe a shader node input socket at `frame`.
  """
  @spec tx_keyframe_input(
          Transaction.t(),
          String.t(),
          String.t(),
          String.t() | integer(),
          term(),
          number()
        ) :: Transaction.t()
  def tx_keyframe_input(%Transaction{} = tx, material_name, node_name, socket, value, frame) do
    {tx, bpy} = Transaction.ensure_bpy(tx)

    tx
    |> Transaction.get_path(bpy, [:data, :materials])
    |> Transaction.getitem(:last, material_name)
    |> Transaction.get_path(:last, [:node_tree, :nodes])
    |> Transaction.getitem(:last, node_name)
    |> Transaction.getattr(:last, :inputs)
    |> Transaction.getitem(:last, socket, as: :kf_sock)
    |> Transaction.setattr(:kf_sock, :default_value, value)
    |> Transaction.call_method(:kf_sock, :keyframe_insert, ["default_value"], frame: frame)
  end

  @doc """
  Creates a metallic PBR material with optional procedural micro-roughness noise.

  Options:
  - `:color` — RGBA tuple `{r, g, b, a}` or hex string `"#rrggbb"` (default `{0.78, 0.80, 0.84, 1.0}`)
  - `:metallic` — float `0.0..1.0` (default `0.95`)
  - `:roughness` — base roughness `0.0..1.0` (default `0.18`)
  - `:coat` — clearcoat weight `0.0..1.0` (default `0.2`)
  - `:noise_scale` — micro-roughness noise scale (default `35.0`)
  - `:noise_variation` — roughness variation amplitude (default `0.06`)
  """
  @spec metallic(GenServer.server(), String.t(), keyword()) ::
          {:ok, Ref.t()} | {:error, Error.t()}
  def metallic(session, name, opts \\ []) when is_binary(name) do
    {tx_opts, mat_opts} = Keyword.split(opts, [:undo, :timeout])

    Impeller.transaction(session, Keyword.put(tx_opts, :return, :mat), fn tx ->
      tx_metallic(tx, name, mat_opts)
    end)
  end

  @doc """
  Appends metallic PBR shader graph steps to `tx`.
  """
  @spec tx_metallic(Transaction.t(), String.t(), keyword()) :: Transaction.t()
  def tx_metallic(%Transaction{} = tx, name, opts \\ []) do
    rgba = normalize_rgba(Keyword.get(opts, :color, {0.78, 0.80, 0.84, 1.0}))
    metallic_val = Keyword.get(opts, :metallic, 0.95) * 1.0
    roughness = Keyword.get(opts, :roughness, 0.18) * 1.0
    coat = Keyword.get(opts, :coat, 0.2) * 1.0
    noise_scale = Keyword.get(opts, :noise_scale, 35.0) * 1.0
    variation = Keyword.get(opts, :noise_variation, 0.06) * 1.0
    low_r = max(roughness - variation, 0.02)
    high_r = min(roughness + variation, 0.98)

    spec = %{
      nodes: [
        %{id: :out, type: "ShaderNodeOutputMaterial", name: "Material Output"},
        %{
          id: :bsdf,
          type: "ShaderNodeBsdfPrincipled",
          name: "Principled BSDF",
          inputs: %{
            "Base Color" => rgba,
            "Metallic" => metallic_val,
            "Coat Weight" => coat
          }
        },
        %{id: :tex_coord, type: "ShaderNodeTexCoord", name: "TexCoord"},
        %{
          id: :noise,
          type: "ShaderNodeTexNoise",
          name: "MicroNoise",
          inputs: %{"Scale" => noise_scale, "Detail" => 6.0, "Roughness" => 0.6}
        },
        %{
          id: :rough_map,
          type: "ShaderNodeMapRange",
          name: "RoughnessRange",
          inputs: %{
            "From Min" => 0.25,
            "From Max" => 0.75,
            "To Min" => low_r,
            "To Max" => high_r
          }
        }
      ],
      links: [
        {:tex_coord, "Object", :noise, "Vector"},
        {:noise, "Fac", :rough_map, "Value"},
        {:rough_map, "Result", :bsdf, "Roughness"},
        {:bsdf, "BSDF", :out, "Surface"}
      ]
    }

    tx_build_graph(tx, name, spec)
  end

  @doc """
  Creates an animated procedural heat-map emissive material (cold dark metal to
  glowing molten orange/white-hot exhaust).

  Control heat dynamically by setting or keyframing node `"HeatDrive"` input `"Value"`
  (`0.0` cold to `1.0` white-hot) or node `"HeatScale"` (`"Value"` emission strength).
  """
  @spec heat_emissive(GenServer.server(), String.t(), keyword()) ::
          {:ok, Ref.t()} | {:error, Error.t()}
  def heat_emissive(session, name, opts \\ []) when is_binary(name) do
    {tx_opts, mat_opts} = Keyword.split(opts, [:undo, :timeout])

    Impeller.transaction(session, Keyword.put(tx_opts, :return, :mat), fn tx ->
      tx_heat_emissive(tx, name, mat_opts)
    end)
  end

  @doc """
  Appends animated heat-map emissive shader steps to `tx`.
  """
  @spec tx_heat_emissive(Transaction.t(), String.t(), keyword()) :: Transaction.t()
  def tx_heat_emissive(%Transaction{} = tx, name, opts \\ []) do
    base_rgba = normalize_rgba(Keyword.get(opts, :base_color, {0.18, 0.16, 0.15, 1.0}))
    heat = Keyword.get(opts, :heat, 0.0) * 1.0
    max_strength = Keyword.get(opts, :max_strength, 14.0) * 1.0
    noise_scale = Keyword.get(opts, :noise_scale, 4.5) * 1.0

    spec = %{
      nodes: [
        %{id: :out, type: "ShaderNodeOutputMaterial", name: "Material Output"},
        %{
          id: :bsdf,
          type: "ShaderNodeBsdfPrincipled",
          name: "Principled BSDF",
          inputs: %{"Base Color" => base_rgba, "Metallic" => 0.9, "Roughness" => 0.28}
        },
        %{id: :tex_coord, type: "ShaderNodeTexCoord", name: "TexCoord"},
        %{
          id: :noise,
          type: "ShaderNodeTexNoise",
          name: "HeatNoise",
          inputs: %{"Scale" => noise_scale, "Detail" => 4.0, "Roughness" => 0.55}
        },
        %{
          id: :heat_drive,
          type: "ShaderNodeMath",
          name: "HeatDrive",
          attrs: %{operation: "MULTIPLY"},
          inputs: %{0 => heat, 1 => 1.0}
        },
        %{
          id: :heat_mod,
          type: "ShaderNodeMath",
          name: "HeatMod",
          attrs: %{operation: "MULTIPLY"},
          inputs: %{0 => 1.0, 1 => 1.0}
        },
        %{
          id: :heat_strength,
          type: "ShaderNodeMath",
          name: "HeatScale",
          attrs: %{operation: "MULTIPLY"},
          inputs: %{1 => max_strength}
        },
        %{id: :ramp, type: "ShaderNodeValToRGB", name: "HeatRamp"}
      ],
      links: [
        {:tex_coord, "Object", :noise, "Vector"},
        {:noise, "Fac", :heat_mod, 0},
        {:heat_drive, "Value", :heat_mod, 1},
        {:heat_mod, "Value", :ramp, "Fac"},
        {:heat_mod, "Value", :heat_strength, 0},
        {:ramp, "Color", :bsdf, "Emission Color"},
        {:heat_strength, "Value", :bsdf, "Emission Strength"},
        {:bsdf, "BSDF", :out, "Surface"}
      ]
    }

    tx
    |> tx_build_graph(name, spec)
    |> tx_configure_heat_ramp(:ramp)
  end

  @doc """
  Creates an animated X-Ray / Holographic Wireframe material that smoothly blends
  from solid metallic PBR to glowing translucent wireframe via node `"XRayBlend"`
  input `"Fac"` (`0.0` solid to `1.0` full X-Ray wireframe).
  """
  @spec xray_wireframe(GenServer.server(), String.t(), keyword()) ::
          {:ok, Ref.t()} | {:error, Error.t()}
  def xray_wireframe(session, name, opts \\ []) when is_binary(name) do
    {tx_opts, mat_opts} = Keyword.split(opts, [:undo, :timeout])

    Impeller.transaction(session, Keyword.put(tx_opts, :return, :mat), fn tx ->
      tx_xray_wireframe(tx, name, mat_opts)
    end)
  end

  @doc """
  Appends animated X-Ray wireframe shader steps to `tx`.
  """
  @spec tx_xray_wireframe(Transaction.t(), String.t(), keyword()) :: Transaction.t()
  def tx_xray_wireframe(%Transaction{} = tx, name, opts \\ []) do
    solid_rgba = normalize_rgba(Keyword.get(opts, :solid_color, {0.42, 0.45, 0.50, 1.0}))
    wire_rgba = normalize_rgba(Keyword.get(opts, :wire_color, {0.15, 0.72, 1.0, 1.0}))
    fresnel_rgba = normalize_rgba(Keyword.get(opts, :fresnel_color, {0.35, 0.20, 0.95, 1.0}))
    xray_factor = Keyword.get(opts, :xray, 1.0) * 1.0
    wire_size = Keyword.get(opts, :wire_size, 0.015) * 1.0
    strength = Keyword.get(opts, :strength, 6.0) * 1.0

    spec = %{
      nodes: [
        %{id: :out, type: "ShaderNodeOutputMaterial", name: "Material Output"},
        %{
          id: :solid,
          type: "ShaderNodeBsdfPrincipled",
          name: "SolidBSDF",
          inputs: %{"Base Color" => solid_rgba, "Metallic" => 0.9, "Roughness" => 0.22}
        },
        %{id: :transparent, type: "ShaderNodeBsdfTransparent", name: "XRayClear"},
        %{
          id: :wire,
          type: "ShaderNodeWireframe",
          name: "WireNode",
          inputs: %{"Size" => wire_size}
        },
        %{
          id: :layer_weight,
          type: "ShaderNodeLayerWeight",
          name: "XRayFresnel",
          inputs: %{"Blend" => 0.14}
        },
        %{
          id: :fresnel_scale,
          type: "ShaderNodeMath",
          name: "XRayFresnelScale",
          attrs: %{operation: "MULTIPLY"},
          inputs: %{1 => 0.25}
        },
        %{
          id: :mix_color,
          type: "ShaderNodeMix",
          name: "XRayColorMix",
          attrs: %{data_type: "RGBA", blend_type: "ADD"},
          inputs: %{
            @mix_rgba_fac => 1.0,
            @mix_rgba_a => fresnel_rgba,
            @mix_rgba_b => wire_rgba
          }
        },
        %{
          id: :glow_fac,
          type: "ShaderNodeMath",
          name: "XRayGlowFac",
          attrs: %{operation: "MAXIMUM"}
        },
        %{
          id: :wire_emit,
          type: "ShaderNodeEmission",
          name: "XRayEmission",
          inputs: %{"Strength" => strength}
        },
        %{id: :xray_shader, type: "ShaderNodeMixShader", name: "XRayShader"},
        %{
          id: :xray_blend,
          type: "ShaderNodeMixShader",
          name: "XRayBlend",
          inputs: %{"Fac" => xray_factor}
        }
      ],
      links: [
        {:layer_weight, "Facing", :fresnel_scale, 0},
        {:wire, "Fac", :glow_fac, 0},
        {:fresnel_scale, "Value", :glow_fac, 1},
        {:mix_color, @mix_rgba_out, :wire_emit, "Color"},
        {:glow_fac, "Value", :xray_shader, "Fac"},
        {:transparent, "BSDF", :xray_shader, 1},
        {:wire_emit, "Emission", :xray_shader, 2},
        {:solid, "BSDF", :xray_blend, 1},
        {:xray_shader, "Shader", :xray_blend, 2},
        {:xray_blend, "Shader", :out, "Surface"}
      ]
    }

    tx
    |> tx_build_graph(name, spec)
    |> Transaction.setattr(:mat, :surface_render_method, "BLENDED")
  end

  @doc """
  Creates a high-intensity HDR emissive neon material (ideal for studio light bars,
  exhaust shockwave rings, combustion flashes, and particle streaks).
  """
  @spec emissive_neon(GenServer.server(), String.t(), keyword()) ::
          {:ok, Ref.t()} | {:error, Error.t()}
  def emissive_neon(session, name, opts \\ []) when is_binary(name) do
    {tx_opts, mat_opts} = Keyword.split(opts, [:undo, :timeout])

    Impeller.transaction(session, Keyword.put(tx_opts, :return, :mat), fn tx ->
      tx_emissive_neon(tx, name, mat_opts)
    end)
  end

  @doc """
  Appends HDR emissive neon shader steps to `tx`.
  """
  @spec tx_emissive_neon(Transaction.t(), String.t(), keyword()) :: Transaction.t()
  def tx_emissive_neon(%Transaction{} = tx, name, opts \\ []) do
    rgba = normalize_rgba(Keyword.get(opts, :color, {1.0, 0.55, 0.15, 1.0}))
    strength = Keyword.get(opts, :strength, 18.0) * 1.0

    spec = %{
      nodes: [
        %{id: :out, type: "ShaderNodeOutputMaterial", name: "Material Output"},
        %{
          id: :emit,
          type: "ShaderNodeEmission",
          name: "NeonEmission",
          inputs: %{"Color" => rgba, "Strength" => strength}
        }
      ],
      links: [{:emit, "Emission", :out, "Surface"}]
    }

    tx_build_graph(tx, name, spec)
  end

  @doc """
  Creates a frosted/glass translucent manifold material with Fresnel rim glow.
  """
  @spec translucent(GenServer.server(), String.t(), keyword()) ::
          {:ok, Ref.t()} | {:error, Error.t()}
  def translucent(session, name, opts \\ []) when is_binary(name) do
    {tx_opts, mat_opts} = Keyword.split(opts, [:undo, :timeout])

    Impeller.transaction(session, Keyword.put(tx_opts, :return, :mat), fn tx ->
      tx_translucent(tx, name, mat_opts)
    end)
  end

  @doc """
  Appends frosted translucent shader steps to `tx`.
  """
  @spec tx_translucent(Transaction.t(), String.t(), keyword()) :: Transaction.t()
  def tx_translucent(%Transaction{} = tx, name, opts \\ []) do
    rgba = normalize_rgba(Keyword.get(opts, :color, {0.72, 0.88, 1.0, 1.0}))
    roughness = Keyword.get(opts, :roughness, 0.12) * 1.0
    alpha = Keyword.get(opts, :alpha, 0.28) * 1.0
    transmission = Keyword.get(opts, :transmission, 0.85) * 1.0

    spec = %{
      nodes: [
        %{id: :out, type: "ShaderNodeOutputMaterial", name: "Material Output"},
        %{
          id: :bsdf,
          type: "ShaderNodeBsdfPrincipled",
          name: "Principled BSDF",
          inputs: %{
            "Base Color" => rgba,
            "Roughness" => roughness,
            "Alpha" => alpha,
            "Transmission Weight" => transmission,
            "IOR" => 1.45
          }
        }
      ],
      links: [{:bsdf, "BSDF", :out, "Surface"}]
    }

    tx
    |> tx_build_graph(name, spec)
    |> Transaction.setattr(:mat, :surface_render_method, "BLENDED")
  end

  @doc """
  Normalizes a hex color string (`"#rrggbb"` / `"#rrggbbaa"`) or RGB/RGBA tuple/list
  into a 4-tuple `{r, g, b, a}` of floats in `0.0..1.0`.
  """
  @spec normalize_rgba(String.t() | tuple() | [number()]) ::
          {float(), float(), float(), float()}
  def normalize_rgba({r, g, b, a}), do: {r * 1.0, g * 1.0, b * 1.0, a * 1.0}
  def normalize_rgba({r, g, b}), do: {r * 1.0, g * 1.0, b * 1.0, 1.0}
  def normalize_rgba([r, g, b, a]), do: {r * 1.0, g * 1.0, b * 1.0, a * 1.0}
  def normalize_rgba([r, g, b]), do: {r * 1.0, g * 1.0, b * 1.0, 1.0}

  def normalize_rgba("#" <> hex) when byte_size(hex) in [6, 8] do
    <<r::binary-size(2), g::binary-size(2), b::binary-size(2), rest::binary>> = hex
    a = if rest == "", do: 255, else: String.to_integer(rest, 16)
    {srgb_to_linear(r), srgb_to_linear(g), srgb_to_linear(b), a / 255.0}
  end

  defp srgb_to_linear(hex_byte) do
    c = String.to_integer(hex_byte, 16) / 255.0

    if c <= 0.04045 do
      c / 12.92
    else
      :math.pow((c + 0.055) / 1.055, 2.4)
    end
  end

  defp add_graph_node(tx, node_spec) do
    id = Map.fetch!(node_spec, :id)
    type = Map.fetch!(node_spec, :type)
    node_name = Map.get(node_spec, :name)
    attrs = Map.get(node_spec, :attrs, %{})
    inputs = Map.get(node_spec, :inputs, %{})

    tx = Transaction.call_method(tx, :nodes, :new, [type], [], as: id)
    tx = if is_binary(node_name), do: Transaction.setattr(tx, id, :name, node_name), else: tx
    tx = if map_size(attrs) > 0, do: Transaction.set_attrs(tx, id, attrs), else: tx

    Enum.reduce(inputs, tx, fn {socket, val}, acc ->
      acc
      |> Transaction.getattr(id, :inputs)
      |> Transaction.getitem(:last, socket)
      |> Transaction.setattr(:last, :default_value, val)
    end)
  end

  defp tx_configure_heat_ramp(tx, ramp_id) do
    tx
    |> Transaction.get_path(ramp_id, [:color_ramp, :elements], as: :ramp_elems)
    |> Transaction.getitem(:ramp_elems, 0, as: :e0)
    |> Transaction.set_attrs(:e0, position: 0.0, color: {0.0, 0.0, 0.0, 1.0})
    |> Transaction.getitem(:ramp_elems, 1, as: :e1)
    |> Transaction.set_attrs(:e1, position: 0.45, color: {0.75, 0.06, 0.01, 1.0})
    |> Transaction.call_method(:ramp_elems, :new, [0.75], [], as: :e2)
    |> Transaction.setattr(:e2, :color, {1.0, 0.36, 0.02, 1.0})
    |> Transaction.call_method(:ramp_elems, :new, [0.96], [], as: :e3)
    |> Transaction.setattr(:e3, :color, {1.0, 0.88, 0.52, 1.0})
  end
end
