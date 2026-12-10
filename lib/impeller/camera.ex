defmodule Impeller.Camera do
  @moduledoc """
  Perspective & orthographic cameras, Depth of Field, look-at target rigs,
  orbit/flythrough animation, and beat-synced multi-camera timeline markers.
  """

  alias Impeller.{Error, Light, Ref, Transaction}

  @doc """
  Creates a camera object, links it to the active collection, and optionally sets it active.

  Options:
  - `:type` — `"PERSP"` (default) or `"ORTHO"`
  - `:lens` — focal length in mm (default `50.0`)
  - `:sensor_width` — sensor width in mm (default `36.0`)
  - `:clip_start` — near clip in meters (default `0.05`)
  - `:clip_end` — far clip in meters (default `250.0`)
  - `:location` — `{x, y, z}` (default `{0.0, -5.0, 2.0}`)
  - `:aim_at` — optional `{x, y, z}` world point to aim at
  - `:rotation_euler` — optional `{rx, ry, rz}` radians
  - `:active` — make active scene camera (default `true`)
  - `:dof` — optional keyword/map `%{use_dof: true, focus_distance: 4.5, aperture_fstop: 2.0, aperture_blades: 6}`
  """
  @spec add(GenServer.server(), String.t(), keyword()) :: {:ok, Ref.t()} | {:error, Error.t()}
  def add(session, name, opts \\ []) when is_binary(name) do
    {tx_opts, cam_opts} = Keyword.split(opts, [:undo, :timeout])

    Impeller.transaction(session, Keyword.put(tx_opts, :return, :cam_obj), fn tx ->
      tx_add(tx, name, cam_opts)
    end)
  end

  @doc """
  Appends camera creation steps to `tx`, binding the camera object as `:cam_obj`.
  """
  @spec tx_add(Transaction.t(), String.t(), keyword()) :: Transaction.t()
  def tx_add(%Transaction{} = tx, name, opts \\ []) do
    {tx, bpy} = Transaction.ensure_bpy(tx)
    type = Keyword.get(opts, :type, "PERSP")
    lens = Keyword.get(opts, :lens, 50.0) * 1.0
    sensor_width = Keyword.get(opts, :sensor_width, 36.0) * 1.0
    clip_start = Keyword.get(opts, :clip_start, 0.05) * 1.0
    clip_end = Keyword.get(opts, :clip_end, 250.0) * 1.0
    location = to_vec3(Keyword.get(opts, :location, {0.0, -5.0, 2.0}))
    active? = Keyword.get(opts, :active, true)

    rotation =
      case Keyword.get(opts, :aim_at) do
        nil -> to_vec3(Keyword.get(opts, :rotation_euler, {1.2, 0.0, 0.0}))
        target -> Light.look_at_euler(location, to_vec3(target))
      end

    tx =
      tx
      |> Transaction.get_path(bpy, [:data, :cameras])
      |> Transaction.call_method(:last, :new, [name], [], as: :cam_data)
      |> Transaction.set_attrs(:cam_data,
        type: type,
        lens: lens,
        sensor_width: sensor_width,
        clip_start: clip_start,
        clip_end: clip_end
      )
      |> maybe_configure_dof(Keyword.get(opts, :dof))
      |> Transaction.get_path(bpy, [:data, :objects])
      |> Transaction.call_method(:last, :new, [name, {:bind, :cam_data}], [], as: :cam_obj)
      |> Transaction.set_attrs(:cam_obj, location: location, rotation_euler: rotation)
      |> Transaction.get_path(bpy, [:context, :collection, :objects])
      |> Transaction.call_method(:last, :link, [{:bind, :cam_obj}])

    if active? do
      tx
      |> Transaction.get_path(bpy, [:context, :scene])
      |> Transaction.setattr(:last, :camera, {:bind, :cam_obj})
    else
      tx
    end
  end

  @doc """
  Configures Depth of Field on an existing camera.

  Options:
  - `:use_dof` — boolean (default `true`)
  - `:focus_distance` — meters (optional)
  - `:focus_object` — target object name in `bpy.data.objects` (optional)
  - `:aperture_fstop` — f-stop number, e.g. `1.8` for cinematic bokeh (default `2.8`)
  - `:aperture_blades` — integer bokeh blade count (default `6`)
  """
  @spec configure_dof(GenServer.server(), String.t(), keyword()) ::
          {:ok, term()} | {:error, Error.t()}
  def configure_dof(session, camera_name, opts \\ []) when is_binary(camera_name) do
    {tx_opts, dof_opts} = Keyword.split(opts, [:undo, :timeout])

    Impeller.transaction(session, tx_opts, fn tx ->
      tx_configure_dof(tx, camera_name, dof_opts)
    end)
  end

  @doc """
  Appends Depth of Field configuration steps for `camera_name` to `tx`.
  """
  @spec tx_configure_dof(Transaction.t(), String.t(), keyword() | map()) :: Transaction.t()
  def tx_configure_dof(%Transaction{} = tx, camera_name, opts) do
    {tx, bpy} = Transaction.ensure_bpy(tx)

    tx =
      tx
      |> Transaction.get_path(bpy, [:data, :objects])
      |> Transaction.getitem(:last, camera_name)
      |> Transaction.get_path(:last, [:data, :dof], as: :cam_dof)
      |> Transaction.setattr(:cam_dof, :use_dof, opt_get(opts, :use_dof, true))
      |> Transaction.setattr(:cam_dof, :aperture_fstop, opt_get(opts, :aperture_fstop, 2.8) * 1.0)
      |> Transaction.setattr(:cam_dof, :aperture_blades, opt_get(opts, :aperture_blades, 6))

    tx =
      case opt_get(opts, :focus_distance, nil) do
        nil -> tx
        dist -> Transaction.setattr(tx, :cam_dof, :focus_distance, dist * 1.0)
      end

    case opt_get(opts, :focus_object, nil) do
      nil ->
        tx

      obj_name when is_binary(obj_name) ->
        tx
        |> Transaction.get_path(bpy, [:data, :objects])
        |> Transaction.getitem(:last, obj_name, as: :dof_target)
        |> Transaction.setattr(:cam_dof, :focus_object, {:bind, :dof_target})
    end
  end

  @doc """
  Attaches a `TRACK_TO` constraint so `camera_name` continuously aims at `target_name`.
  """
  @spec track_to(GenServer.server(), String.t(), String.t(), keyword()) ::
          {:ok, term()} | {:error, Error.t()}
  def track_to(session, camera_name, target_name, opts \\ [])
      when is_binary(camera_name) and is_binary(target_name) do
    Impeller.transaction(session, opts, fn tx ->
      tx_track_to(tx, camera_name, target_name)
    end)
  end

  @doc """
  Appends a `TRACK_TO` constraint from `camera_name` to `target_name` to `tx`.
  """
  @spec tx_track_to(Transaction.t(), String.t(), String.t()) :: Transaction.t()
  def tx_track_to(%Transaction{} = tx, camera_name, target_name) do
    {tx, bpy} = Transaction.ensure_bpy(tx)

    tx
    |> Transaction.get_path(bpy, [:data, :objects])
    |> Transaction.getitem(:last, camera_name, as: :tr_cam)
    |> Transaction.get_path(bpy, [:data, :objects])
    |> Transaction.getitem(:last, target_name, as: :tr_target)
    |> Transaction.getattr(:tr_cam, :constraints)
    |> Transaction.call_method(:last, :new, ["TRACK_TO"], [], as: :tr_con)
    |> Transaction.set_attrs(:tr_con,
      target: {:bind, :tr_target},
      track_axis: "TRACK_NEGATIVE_Z",
      up_axis: "UP_Y"
    )
  end

  @doc """
  Keyframes a smooth circular/helical orbit for `camera_name` around `center`
  from `start_frame` to `end_frame`, aiming at `center` on every sampled step.

  Options:
  - `:center` — `{x, y, z}` orbit center (default `{0.0, 0.0, 0.8}`)
  - `:radius` — start radius or `{r_start, r_end}` (default `4.5`)
  - `:height` — start Z or `{z_start, z_end}` (default `1.6`)
  - `:start_angle_deg` — starting azimuth in degrees (default `-90.0`)
  - `:sweep_deg` — angular sweep in degrees (default `120.0`)
  - `:steps` — number of keyframes across the arc (default `12`)
  """
  @spec keyframe_orbit(
          GenServer.server(),
          String.t(),
          number(),
          number(),
          keyword()
        ) :: {:ok, term()} | {:error, Error.t()}
  def keyframe_orbit(session, camera_name, start_frame, end_frame, opts \\ []) do
    {tx_opts, orbit_opts} = Keyword.split(opts, [:undo, :timeout])

    Impeller.transaction(session, tx_opts, fn tx ->
      tx_keyframe_orbit(tx, camera_name, start_frame, end_frame, orbit_opts)
    end)
  end

  @doc """
  Appends camera orbit keyframes to `tx`.
  """
  @spec tx_keyframe_orbit(Transaction.t(), String.t(), number(), number(), keyword()) ::
          Transaction.t()
  def tx_keyframe_orbit(%Transaction{} = tx, camera_name, start_frame, end_frame, opts \\ []) do
    {tx, bpy} = Transaction.ensure_bpy(tx)
    {cx, cy, cz} = to_vec3(Keyword.get(opts, :center, {0.0, 0.0, 0.8}))
    {r0, r1} = range_pair(Keyword.get(opts, :radius, 4.5))
    {z0, z1} = range_pair(Keyword.get(opts, :height, 1.6))
    a0 = Keyword.get(opts, :start_angle_deg, -90.0) * :math.pi() / 180.0
    sweep = Keyword.get(opts, :sweep_deg, 120.0) * :math.pi() / 180.0
    steps = max(Keyword.get(opts, :steps, 12), 2)

    tx =
      tx
      |> Transaction.get_path(bpy, [:data, :objects])
      |> Transaction.getitem(:last, camera_name, as: :orb_cam)

    Enum.reduce(0..steps, tx, fn i, acc ->
      t = i / steps
      frame = start_frame + (end_frame - start_frame) * t
      angle = a0 + sweep * t
      r = r0 + (r1 - r0) * t
      z = z0 + (z1 - z0) * t
      pos = {cx + r * :math.cos(angle), cy + r * :math.sin(angle), z}
      rot = Light.look_at_euler(pos, {cx, cy, cz})

      acc
      |> Transaction.set_attrs(:orb_cam, location: pos, rotation_euler: rot)
      |> Transaction.call_method(:orb_cam, :keyframe_insert, ["location"], frame: frame)
      |> Transaction.call_method(:orb_cam, :keyframe_insert, ["rotation_euler"], frame: frame)
    end)
  end

  @doc """
  Binds `camera_name` to a timeline marker at integer `frame` for exact shot cuts.
  """
  @spec bind_at_frame(GenServer.server(), String.t(), integer(), keyword()) ::
          {:ok, term()} | {:error, Error.t()}
  def bind_at_frame(session, camera_name, frame, opts \\ [])
      when is_binary(camera_name) and is_integer(frame) do
    Impeller.transaction(session, opts, fn tx ->
      tx_bind_at_frame(tx, camera_name, frame)
    end)
  end

  @doc """
  Appends a camera-bound timeline marker at `frame` to `tx`.
  """
  @spec tx_bind_at_frame(Transaction.t(), String.t(), integer()) :: Transaction.t()
  def tx_bind_at_frame(%Transaction{} = tx, camera_name, frame)
      when is_binary(camera_name) and is_integer(frame) do
    {tx, bpy} = Transaction.ensure_bpy(tx)
    marker_name = "cut_#{frame}_#{camera_name}"

    tx
    |> Transaction.get_path(bpy, [:data, :objects])
    |> Transaction.getitem(:last, camera_name, as: :mk_cam)
    |> Transaction.get_path(bpy, [:context, :scene, :timeline_markers])
    |> Transaction.call_method(:last, :new, [marker_name], [frame: frame], as: :mk)
    |> Transaction.setattr(:mk, :camera, {:bind, :mk_cam})
  end

  defp maybe_configure_dof(tx, nil), do: tx

  defp maybe_configure_dof(tx, dof_opts) do
    tx =
      tx
      |> Transaction.getattr(:cam_data, :dof, as: :init_dof)
      |> Transaction.setattr(:init_dof, :use_dof, opt_get(dof_opts, :use_dof, true))
      |> Transaction.setattr(
        :init_dof,
        :aperture_fstop,
        opt_get(dof_opts, :aperture_fstop, 2.8) * 1.0
      )
      |> Transaction.setattr(:init_dof, :aperture_blades, opt_get(dof_opts, :aperture_blades, 6))

    case opt_get(dof_opts, :focus_distance, nil) do
      nil -> tx
      dist -> Transaction.setattr(tx, :init_dof, :focus_distance, dist * 1.0)
    end
  end

  defp range_pair({a, b}), do: {a * 1.0, b * 1.0}
  defp range_pair([a, b]), do: {a * 1.0, b * 1.0}
  defp range_pair(v), do: {v * 1.0, v * 1.0}

  defp opt_get(opts, key, default) when is_list(opts), do: Keyword.get(opts, key, default)

  defp opt_get(opts, key, default) when is_map(opts) do
    Map.get(opts, key, Map.get(opts, Atom.to_string(key), default))
  end

  defp to_vec3({x, y, z}), do: {x * 1.0, y * 1.0, z * 1.0}
  defp to_vec3([x, y, z]), do: {x * 1.0, y * 1.0, z * 1.0}
end
