defmodule Impeller.Animation do
  @moduledoc """
  Scene frame ranges, single and bulk object keyframing, mathematical drivers,
  native Bezier curve tubes, and procedural modifiers (Wireframe, Array, Bevel,
  Subsurf, Solidify, Mirror, Boolean) over `Impeller.Transaction`.
  """

  alias Impeller.{Error, Ref, Transaction}

  @modifier_types %{
    "wireframe" => "WIREFRAME",
    "array" => "ARRAY",
    "bevel" => "BEVEL",
    "subsurf" => "SUBSURF",
    "solidify" => "SOLIDIFY",
    "mirror" => "MIRROR",
    "boolean" => "BOOLEAN"
  }

  @doc """
  Sets the scene's `frame_start`, `frame_end`, `fps`, and `fps_base`.
  """
  @spec set_frame_range(GenServer.server(), integer(), integer(), number(), keyword()) ::
          {:ok, term()} | {:error, Error.t()}
  def set_frame_range(session, frame_start, frame_end, fps \\ 60, opts \\ [])
      when is_integer(frame_start) and is_integer(frame_end) and is_number(fps) and fps > 0 do
    Impeller.transaction(session, opts, fn tx ->
      tx_set_frame_range(tx, frame_start, frame_end, fps)
    end)
  end

  @doc """
  Appends frame range and FPS setup steps to `tx`.
  """
  @spec tx_set_frame_range(Transaction.t(), integer(), integer(), number()) :: Transaction.t()
  def tx_set_frame_range(%Transaction{} = tx, frame_start, frame_end, fps \\ 60) do
    {tx, bpy} = Transaction.ensure_bpy(tx)
    int_fps = max(round(fps), 1)
    fps_base = int_fps / (fps * 1.0)

    tx
    |> Transaction.get_path(bpy, [:context, :scene], as: :anim_scene)
    |> Transaction.set_attrs(:anim_scene, frame_start: frame_start, frame_end: frame_end)
    |> Transaction.getattr(:anim_scene, :render)
    |> Transaction.set_attrs(:last, fps: int_fps, fps_base: fps_base)
  end

  @doc """
  Moves the active scene playhead to `frame` via `scene.frame_set(frame)`.
  """
  @spec set_frame(GenServer.server(), integer(), keyword()) :: {:ok, term()} | {:error, Error.t()}
  def set_frame(session, frame, opts \\ []) when is_integer(frame) do
    Impeller.transaction(session, opts, fn tx ->
      {tx, bpy} = Transaction.ensure_bpy(tx)

      tx
      |> Transaction.get_path(bpy, [:context, :scene])
      |> Transaction.call_method(:last, :frame_set, [frame])
    end)
  end

  @doc """
  Sets and keyframes any subset of `:location`, `:rotation_euler`, `:scale`, and
  `:hide_render` on `object_name` at `frame`.
  """
  @spec keyframe_transform(GenServer.server(), String.t(), number(), keyword()) ::
          {:ok, term()} | {:error, Error.t()}
  def keyframe_transform(session, object_name, frame, opts \\ []) when is_binary(object_name) do
    {tx_opts, kf_opts} = Keyword.split(opts, [:undo, :timeout])

    Impeller.transaction(session, tx_opts, fn tx ->
      tx_keyframe_transform(tx, object_name, frame, kf_opts)
    end)
  end

  @doc """
  Appends transform keyframe steps for `object_name` at `frame` to `tx`.
  """
  @spec tx_keyframe_transform(Transaction.t(), String.t(), number(), keyword() | map()) ::
          Transaction.t()
  def tx_keyframe_transform(%Transaction{} = tx, object_name, frame, attrs) do
    {tx, bpy} = Transaction.ensure_bpy(tx)

    tx =
      tx
      |> Transaction.get_path(bpy, [:data, :objects])
      |> Transaction.getitem(:last, object_name, as: :kf_obj)

    Enum.reduce(attrs, tx, fn {prop, val}, acc ->
      prop_name = to_string(prop)
      encoded = encode_transform_val(prop_name, val)

      acc
      |> Transaction.setattr(:kf_obj, prop_name, encoded)
      |> Transaction.call_method(:kf_obj, :keyframe_insert, [prop_name], frame: frame)
    end)
  end

  @doc """
  Batch-keyframes multiple objects and frames in a single atomic ETF transaction.

  `entries` is a list of `{object_name, [%{frame: n, location: ..., rotation_euler: ..., scale: ..., hide_render: ...}]}`.
  """
  @spec keyframe_bulk(GenServer.server(), [{String.t(), [map()]}], keyword()) ::
          {:ok, term()} | {:error, Error.t()}
  def keyframe_bulk(session, entries, opts \\ []) when is_list(entries) do
    Impeller.transaction(session, Keyword.put_new(opts, :timeout, 60_000), fn tx ->
      tx_keyframe_bulk(tx, entries)
    end)
  end

  @doc """
  Appends bulk multi-object keyframing steps to `tx`.
  """
  @spec tx_keyframe_bulk(Transaction.t(), [{String.t(), [map()]}]) :: Transaction.t()
  def tx_keyframe_bulk(%Transaction{} = tx, entries) when is_list(entries) do
    {tx, bpy} = Transaction.ensure_bpy(tx)

    tx = Transaction.get_path(tx, bpy, [:data, :objects], as: :bulk_objs)

    Enum.reduce(entries, tx, fn {object_name, keyframes}, acc ->
      acc = Transaction.getitem(acc, :bulk_objs, object_name, as: :bulk_obj)
      Enum.reduce(keyframes, acc, &tx_insert_bulk_keyframe/2)
    end)
  end

  defp tx_insert_bulk_keyframe(kf, tx) do
    frame = Map.fetch!(kf, :frame)
    props = Map.delete(kf, :frame)

    Enum.reduce(props, tx, fn {prop, val}, prop_tx ->
      prop_name = to_string(prop)

      prop_tx
      |> Transaction.setattr(:bulk_obj, prop_name, encode_transform_val(prop_name, val))
      |> Transaction.call_method(:bulk_obj, :keyframe_insert, [prop_name], frame: frame)
    end)
  end

  @doc """
  Attaches a scripted mathematical driver to `object_name`'s `data_path` (and optional
  component `index`, e.g., `0` for X, `1` for Y, `2` for Z).

  Built-in Blender driver expression variables include `frame`, `pi`, `sin`, `cos`, etc.
  Pass `variables: [%{name: "crank", object: "Crankshaft", transform_type: "ROT_Y"}]`
  to bind live object transform channels into the expression.
  """
  @spec add_driver(GenServer.server(), String.t(), String.t(), String.t(), keyword()) ::
          {:ok, Ref.t()} | {:error, Error.t()}
  def add_driver(session, object_name, data_path, expression, opts \\ [])
      when is_binary(object_name) and is_binary(data_path) and is_binary(expression) do
    {tx_opts, drv_opts} = Keyword.split(opts, [:undo, :timeout])

    Impeller.transaction(session, Keyword.put(tx_opts, :return, :drv), fn tx ->
      tx_add_driver(tx, object_name, data_path, expression, drv_opts)
    end)
  end

  @doc """
  Appends driver creation steps to `tx`, binding the driver as `:drv`.
  """
  @spec tx_add_driver(Transaction.t(), String.t(), String.t(), String.t(), keyword()) ::
          Transaction.t()
  def tx_add_driver(%Transaction{} = tx, object_name, data_path, expression, opts \\ []) do
    {tx, bpy} = Transaction.ensure_bpy(tx)
    index = Keyword.get(opts, :index)
    variables = Keyword.get(opts, :variables, [])
    driver_args = if is_integer(index), do: [data_path, index], else: [data_path]

    tx =
      tx
      |> Transaction.get_path(bpy, [:data, :objects])
      |> Transaction.getitem(:last, object_name)
      |> Transaction.call_method(:last, :driver_add, driver_args, [], as: :fcurve)
      |> Transaction.getattr(:fcurve, :driver, as: :drv)
      |> Transaction.set_attrs(:drv, type: "SCRIPTED", expression: expression)

    Enum.reduce(variables, tx, fn var_spec, acc ->
      tx_add_driver_var(acc, bpy, var_spec)
    end)
  end

  @doc """
  Creates a smooth 3D Bezier curve tube passing through `points` (`[{x, y, z}, ...]`),
  ideal for exhaust headers, intake runners, fuel streams, and neon light pipes.

  Options:
  - `:bevel_depth` — tube radius in meters (default `0.03`)
  - `:bevel_resolution` — radial smoothness (default `6`)
  - `:resolution_u` — spline curve resolution (default `16`)
  - `:cyclic` — close loop into a ring (default `false`)
  - `:fill_caps` — cap ends (default `true`)
  """
  @spec add_curve_tube(GenServer.server(), String.t(), [tuple() | [number()]], keyword()) ::
          {:ok, Ref.t()} | {:error, Error.t()}
  def add_curve_tube(session, name, points, opts \\ [])
      when is_binary(name) and is_list(points) and length(points) >= 2 do
    {tx_opts, curve_opts} = Keyword.split(opts, [:undo, :timeout])

    Impeller.transaction(session, Keyword.put(tx_opts, :return, :curve_obj), fn tx ->
      tx_add_curve_tube(tx, name, points, curve_opts)
    end)
  end

  @doc """
  Appends native Blender Bezier curve tube creation steps to `tx`.
  """
  @spec tx_add_curve_tube(Transaction.t(), String.t(), [tuple() | [number()]], keyword()) ::
          Transaction.t()
  def tx_add_curve_tube(%Transaction{} = tx, name, points, opts \\ []) do
    {tx, bpy} = Transaction.ensure_bpy(tx)
    bevel_depth = Keyword.get(opts, :bevel_depth, 0.03) * 1.0
    bevel_res = Keyword.get(opts, :bevel_resolution, 6)
    res_u = Keyword.get(opts, :resolution_u, 16)
    cyclic? = Keyword.get(opts, :cyclic, false)
    fill_caps? = Keyword.get(opts, :fill_caps, true)
    extra = length(points) - 1

    tx =
      tx
      |> Transaction.get_path(bpy, [:data, :curves])
      |> Transaction.call_method(:last, :new, [name, "CURVE"], [], as: :curve_data)
      |> Transaction.set_attrs(:curve_data,
        dimensions: "3D",
        resolution_u: res_u,
        bevel_depth: bevel_depth,
        bevel_resolution: bevel_res,
        use_fill_caps: fill_caps?
      )
      |> Transaction.getattr(:curve_data, :splines)
      |> Transaction.call_method(:last, :new, ["BEZIER"], [], as: :spline)
      |> Transaction.setattr(:spline, :use_cyclic_u, cyclic?)
      |> Transaction.getattr(:spline, :bezier_points, as: :bpts)
      |> Transaction.call_method(:bpts, :add, [extra])

    tx =
      points
      |> Enum.with_index()
      |> Enum.reduce(tx, fn {pt, idx}, acc ->
        acc
        |> Transaction.getitem(:bpts, idx, as: :bpt)
        |> Transaction.set_attrs(:bpt,
          co: to_vec3(pt),
          handle_left_type: "AUTO",
          handle_right_type: "AUTO"
        )
      end)

    tx
    |> Transaction.get_path(bpy, [:data, :objects])
    |> Transaction.call_method(:last, :new, [name, {:bind, :curve_data}], [], as: :curve_obj)
    |> Transaction.get_path(bpy, [:context, :collection, :objects])
    |> Transaction.call_method(:last, :link, [{:bind, :curve_obj}])
  end

  @doc """
  Adds and configures a modifier (`"wireframe"`, `"array"`, `"bevel"`, `"subsurf"`,
  `"solidify"`, `"mirror"`, `"boolean"`) on `object_name`.
  """
  @spec add_modifier(GenServer.server(), String.t(), String.t(), keyword()) ::
          {:ok, Ref.t()} | {:error, Error.t()}
  def add_modifier(session, object_name, kind, opts \\ [])
      when is_binary(object_name) and is_binary(kind) do
    {tx_opts, mod_opts} = Keyword.split(opts, [:undo, :timeout])

    Impeller.transaction(session, Keyword.put(tx_opts, :return, :mod), fn tx ->
      tx_add_modifier(tx, object_name, kind, mod_opts)
    end)
  end

  @doc """
  Appends modifier creation and parameter assignment steps to `tx`.
  """
  @spec tx_add_modifier(Transaction.t(), String.t(), String.t(), keyword()) :: Transaction.t()
  def tx_add_modifier(%Transaction{} = tx, object_name, kind, opts \\ []) do
    {tx, bpy} = Transaction.ensure_bpy(tx)
    mod_type = Map.fetch!(@modifier_types, String.downcase(kind))
    mod_name = Keyword.get(opts, :name, mod_type)
    attrs = Keyword.delete(opts, :name)

    tx =
      tx
      |> Transaction.get_path(bpy, [:data, :objects])
      |> Transaction.getitem(:last, object_name)
      |> Transaction.getattr(:last, :modifiers)
      |> Transaction.call_method(:last, :new, [mod_name, mod_type], [], as: :mod)

    if attrs == [] do
      tx
    else
      Transaction.set_attrs(tx, :mod, attrs)
    end
  end

  defp tx_add_driver_var(tx, bpy, var_spec) do
    name = Map.fetch!(var_spec, :name)
    obj_name = Map.fetch!(var_spec, :object)
    transform_type = Map.get(var_spec, :transform_type, "LOC_X")
    transform_space = Map.get(var_spec, :transform_space, "LOCAL_SPACE")

    tx
    |> Transaction.getattr(:drv, :variables)
    |> Transaction.call_method(:last, :new, [], [], as: :dvar)
    |> Transaction.set_attrs(:dvar, name: name, type: "TRANSFORMS")
    |> Transaction.getattr(:dvar, :targets)
    |> Transaction.getitem(:last, 0, as: :dtgt)
    |> Transaction.get_path(bpy, [:data, :objects])
    |> Transaction.getitem(:last, obj_name, as: :dobj)
    |> Transaction.set_attrs(:dtgt,
      id: {:bind, :dobj},
      transform_type: transform_type,
      transform_space: transform_space
    )
  end

  defp encode_transform_val(prop, val) when prop in ["location", "rotation_euler", "scale"] do
    to_vec3(val)
  end

  defp encode_transform_val(_prop, val), do: val

  defp to_vec3({x, y, z}), do: {x * 1.0, y * 1.0, z * 1.0}
  defp to_vec3([x, y, z]), do: {x * 1.0, y * 1.0, z * 1.0}
end
