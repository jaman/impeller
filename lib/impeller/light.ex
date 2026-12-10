defmodule Impeller.Light do
  @moduledoc """
  Studio lighting, aiming, neon light bars, and animated light energy/color for Blender.
  """

  alias Impeller.{Error, Ref, Shader, Transaction}

  @light_types ~w(AREA POINT SPOT SUN)

  @doc """
  Creates and links a Blender light (`AREA`, `POINT`, `SPOT`, or `SUN`).

  Options:
  - `:type` — `"AREA"` (default), `"POINT"`, `"SPOT"`, or `"SUN"`
  - `:location` — `{x, y, z}` (default `{3.0, -3.0, 4.0}`)
  - `:aim_at` — optional `{x, y, z}` world point to aim the light at
  - `:rotation_euler` — optional `{rx, ry, rz}` radians (ignored if `:aim_at` given)
  - `:energy` — watts (or sun strength), default `150.0`
  - `:color` — RGB tuple `{r, g, b}` or hex string `"#rrggbb"` (default `{1.0, 1.0, 1.0}`)
  - `:size` — area light size or point/spot shadow soft size (default `1.5`)
  - `:size_y` — area rectangle height when `:shape` is `"RECTANGLE"`
  - `:shape` — `"SQUARE"`, `"RECTANGLE"`, `"DISK"`, `"ELLIPSE"` (for `AREA` lights)
  - `:spot_size` — cone angle in radians (for `SPOT` lights)
  - `:spot_blend` — edge softness `0.0..1.0` (for `SPOT` lights)
  """
  @spec add(GenServer.server(), String.t(), keyword()) :: {:ok, Ref.t()} | {:error, Error.t()}
  def add(session, name, opts \\ []) when is_binary(name) do
    {tx_opts, light_opts} = Keyword.split(opts, [:undo, :timeout])

    Impeller.transaction(session, Keyword.put(tx_opts, :return, :light_obj), fn tx ->
      tx_add(tx, name, light_opts)
    end)
  end

  @doc """
  Appends light creation and aiming steps to `tx`, binding the light object as `:light_obj`.
  """
  @spec tx_add(Transaction.t(), String.t(), keyword()) :: Transaction.t()
  def tx_add(%Transaction{} = tx, name, opts \\ []) do
    {tx, bpy} = Transaction.ensure_bpy(tx)
    type = opts |> Keyword.get(:type, "AREA") |> normalize_type()
    location = to_vec3(Keyword.get(opts, :location, {3.0, -3.0, 4.0}))
    energy = Keyword.get(opts, :energy, 150.0) * 1.0
    {r, g, b, _a} = Shader.normalize_rgba(Keyword.get(opts, :color, {1.0, 1.0, 1.0}))

    rotation =
      case Keyword.get(opts, :aim_at) do
        nil -> to_vec3(Keyword.get(opts, :rotation_euler, {0.0, 0.0, 0.0}))
        target -> look_at_euler(location, to_vec3(target))
      end

    tx
    |> Transaction.get_path(bpy, [:data, :lights])
    |> Transaction.call_method(:last, :new, [name, type], [], as: :light_data)
    |> Transaction.set_attrs(:light_data, energy: energy, color: {r, g, b})
    |> configure_light_shape(type, opts)
    |> Transaction.get_path(bpy, [:data, :objects])
    |> Transaction.call_method(:last, :new, [name, {:bind, :light_data}], [], as: :light_obj)
    |> Transaction.set_attrs(:light_obj, location: location, rotation_euler: rotation)
    |> Transaction.get_path(bpy, [:context, :collection, :objects])
    |> Transaction.call_method(:last, :link, [{:bind, :light_obj}])
  end

  @doc """
  Adds a vertical or oriented studio neon light bar (emissive tube mesh + optional paired
  soft rectangular Area light) for high-contrast metallic reflections and bloom.

  Options:
  - `:location` — `{x, y, z}` bar center (default `{-2.0, 3.0, 2.5}`)
  - `:height` — bar length in meters (default `5.0`)
  - `:radius` — tube radius in meters (default `0.04`)
  - `:color` — RGB/hex color (default `"#ff8833"`)
  - `:strength` — emissive strength (default `24.0`)
  - `:fill_energy` — paired Area light energy (`0` disables paired light, default `180.0`)
  - `:aim_at` — world point `{x, y, z}` the paired fill light faces (default `{0.0, 0.0, 0.8}`)
  """
  @spec add_neon_bar(GenServer.server(), String.t(), keyword()) ::
          {:ok, Ref.t()} | {:error, Error.t()}
  def add_neon_bar(session, name, opts \\ []) when is_binary(name) do
    {tx_opts, bar_opts} = Keyword.split(opts, [:undo, :timeout])

    Impeller.transaction(session, Keyword.put(tx_opts, :return, :bar_obj), fn tx ->
      tx_add_neon_bar(tx, name, bar_opts)
    end)
  end

  @doc """
  Appends studio neon light bar creation steps to `tx`.
  """
  @spec tx_add_neon_bar(Transaction.t(), String.t(), keyword()) :: Transaction.t()
  def tx_add_neon_bar(%Transaction{} = tx, name, opts \\ []) do
    {tx, bpy} = Transaction.ensure_bpy(tx)
    location = to_vec3(Keyword.get(opts, :location, {-2.0, 3.0, 2.5}))
    rotation = to_vec3(Keyword.get(opts, :rotation_euler, {0.0, 0.0, 0.0}))
    height = Keyword.get(opts, :height, 5.0) * 1.0
    radius = Keyword.get(opts, :radius, 0.04) * 1.0
    color = Keyword.get(opts, :color, "#ff8833")
    strength = Keyword.get(opts, :strength, 24.0) * 1.0
    fill_energy = Keyword.get(opts, :fill_energy, 180.0) * 1.0
    aim_at = to_vec3(Keyword.get(opts, :aim_at, {0.0, 0.0, 0.8}))
    mat_name = "#{name}_NeonMat"

    tx =
      tx
      |> Shader.tx_emissive_neon(mat_name, color: color, strength: strength)
      |> Transaction.op(:mesh, :primitive_cylinder_add,
        vertices: 16,
        radius: radius,
        depth: height,
        location: location,
        rotation: rotation
      )
      |> Transaction.get_path(bpy, [:context, :active_object], as: :bar_obj)
      |> Transaction.setattr(:bar_obj, :name, name)
      |> Shader.tx_assign(name, mat_name)

    if fill_energy > 0.0 do
      tx_add(tx, "#{name}_Fill",
        type: "AREA",
        shape: "RECTANGLE",
        size: radius * 6.0,
        size_y: height * 0.85,
        location: location,
        aim_at: aim_at,
        color: color,
        energy: fill_energy
      )
    else
      tx
    end
  end

  @doc """
  Keyframes a named light's `energy` at `frame`.
  """
  @spec keyframe_energy(GenServer.server(), String.t(), number(), number(), keyword()) ::
          {:ok, term()} | {:error, Error.t()}
  def keyframe_energy(session, name, energy, frame, opts \\ []) do
    Impeller.transaction(session, opts, fn tx ->
      tx_keyframe_energy(tx, name, energy, frame)
    end)
  end

  @doc """
  Appends steps to `tx` that keyframe a light's `energy` at `frame`.
  """
  @spec tx_keyframe_energy(Transaction.t(), String.t(), number(), number()) :: Transaction.t()
  def tx_keyframe_energy(%Transaction{} = tx, name, energy, frame) do
    {tx, bpy} = Transaction.ensure_bpy(tx)

    tx
    |> Transaction.get_path(bpy, [:data, :objects])
    |> Transaction.getitem(:last, name)
    |> Transaction.getattr(:last, :data, as: :kf_light)
    |> Transaction.setattr(:kf_light, :energy, energy * 1.0)
    |> Transaction.call_method(:kf_light, :keyframe_insert, ["energy"], frame: frame)
  end

  @doc """
  Computes an XYZ Euler rotation `{rx, ry, rz}` in radians pointing local `-Z` from
  `from_pos` toward `target_pos` with `+Z` world up.
  """
  @spec look_at_euler({number(), number(), number()}, {number(), number(), number()}) ::
          {float(), float(), float()}
  def look_at_euler({fx, fy, fz}, {tx, ty, tz}) do
    dx = tx - fx
    dy = ty - fy
    dz = tz - fz
    horiz = :math.sqrt(dx * dx + dy * dy)
    rx = :math.atan2(horiz, -dz)
    rz = :math.atan2(dy, dx) - :math.pi() / 2.0
    {rx, 0.0, rz}
  end

  defp configure_light_shape(tx, "AREA", opts) do
    size = Keyword.get(opts, :size, 1.5) * 1.0
    shape = Keyword.get(opts, :shape, "SQUARE")
    attrs = [shape: shape, size: size]

    attrs =
      case Keyword.get(opts, :size_y) do
        nil -> attrs
        sy -> Keyword.put(attrs, :size_y, sy * 1.0)
      end

    Transaction.set_attrs(tx, :light_data, attrs)
  end

  defp configure_light_shape(tx, "SPOT", opts) do
    attrs = [
      shadow_soft_size: Keyword.get(opts, :size, 0.25) * 1.0,
      spot_size: Keyword.get(opts, :spot_size, :math.pi() / 3.0) * 1.0,
      spot_blend: Keyword.get(opts, :spot_blend, 0.25) * 1.0
    ]

    Transaction.set_attrs(tx, :light_data, attrs)
  end

  defp configure_light_shape(tx, "POINT", opts) do
    Transaction.setattr(tx, :light_data, :shadow_soft_size, Keyword.get(opts, :size, 0.25) * 1.0)
  end

  defp configure_light_shape(tx, "SUN", opts) do
    Transaction.setattr(tx, :light_data, :angle, Keyword.get(opts, :angle, 0.05) * 1.0)
  end

  defp normalize_type(type) when is_atom(type), do: type |> Atom.to_string() |> normalize_type()

  defp normalize_type(type) when is_binary(type) do
    up = String.upcase(type)
    if up in @light_types, do: up, else: "AREA"
  end

  defp to_vec3({x, y, z}), do: {x * 1.0, y * 1.0, z * 1.0}
  defp to_vec3([x, y, z]), do: {x * 1.0, y * 1.0, z * 1.0}
end
