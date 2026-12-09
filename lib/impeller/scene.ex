defmodule Impeller.Scene do
  @moduledoc """
  Scene reset, object lookup, transform, and `.blend` file helpers.

  ## Usage

      {:ok, _} = Impeller.Scene.reset(session, use_empty: true)
      {:ok, _} = Impeller.Ops.Mesh.primitive_cube_add(session, size: 2.0)
      {:ok, ["Cube"]} = Impeller.Scene.object_names(session)

      {:ok, _} = Impeller.Scene.set_transform(session, "Cube", location: {1.0, 0.0, 2.0}, scale: {2.0, 2.0, 2.0})
      {:ok, %{location: [1.0, 0.0, 2.0]}} = Impeller.Scene.get_transform(session, "Cube")
      {:ok, _} = Impeller.Scene.save_blend(session, "scene.blend")

  Use `reset/2` in both live GUI and headless sessions (it preserves installed
  Blender addons including *Impeller Live Bridge*). Reserve `factory_reset/2` for
  headless workers that need a full factory preferences reset.
  """

  alias Impeller.{Error, Ref, Transaction}

  @doc """
  Resets Blender to a clean scene via `bpy.ops.wm.read_homefile` (`use_empty: true`
  by default). Preserves installed addons (including Impeller Live Bridge) and user
  preferences while bumping the bridge scene generation via `load_post`.
  """
  @spec reset(GenServer.server(), keyword()) :: {:ok, MapSet.t()} | {:error, Error.t()}
  def reset(session, opts \\ []) do
    use_empty = Keyword.get(opts, :use_empty, true)
    Impeller.op(session, :wm, :read_homefile, use_empty: use_empty)
  end

  @doc """
  Resets Blender to full factory settings via `bpy.ops.wm.read_factory_settings`.

  Intended for headless workers only: in a live Blender GUI session this also
  unloads user addons (including the Impeller Live Bridge server).
  """
  @spec factory_reset(GenServer.server(), keyword()) :: {:ok, MapSet.t()} | {:error, Error.t()}
  def factory_reset(session, opts \\ []) do
    use_empty = Keyword.get(opts, :use_empty, true)
    Impeller.op(session, :wm, :read_factory_settings, use_empty: use_empty)
  end

  @doc """
  Returns the names of all objects in `bpy.data.objects`.
  """
  @spec object_names(GenServer.server()) :: {:ok, [String.t()]} | {:error, Error.t()}
  def object_names(session) do
    Impeller.transaction(session, [return: {:to_term, :keys, 2}], fn tx ->
      {tx, bpy} = Transaction.ensure_bpy(tx)

      tx
      |> Transaction.get_path(bpy, [:data, :objects])
      |> Transaction.call_method(:last, :keys, [], [], as: :keys)
    end)
  end

  @doc """
  Fetches an object reference from `bpy.data.objects[name]`.
  """
  @spec get_object(GenServer.server(), String.t()) :: {:ok, Ref.t()} | {:error, Error.t()}
  def get_object(session, name) when is_binary(name) do
    Impeller.transaction(session, [], fn tx ->
      {tx, bpy} = Transaction.ensure_bpy(tx)

      tx
      |> Transaction.get_path(bpy, [:data, :objects])
      |> Transaction.getitem(:last, name)
    end)
  end

  @doc """
  Reads an object's `location`, `rotation_euler`, and `scale` as Elixir float lists.
  """
  @spec get_transform(GenServer.server(), String.t()) ::
          {:ok, %{location: [float()], rotation_euler: [float()], scale: [float()]}}
          | {:error, Error.t()}
  def get_transform(session, name) when is_binary(name) do
    with {:ok, loc} <- read_vec_attr(session, name, :location),
         {:ok, rot} <- read_vec_attr(session, name, :rotation_euler),
         {:ok, scale} <- read_vec_attr(session, name, :scale) do
      {:ok, %{location: loc, rotation_euler: rot, scale: scale}}
    end
  end

  @doc """
  Sets any subset of `:location`, `:rotation_euler`, and `:scale` on a named object.
  """
  @spec set_transform(GenServer.server(), String.t(), keyword()) ::
          {:ok, term()} | {:error, Error.t()}
  def set_transform(session, name, attrs) when is_binary(name) and is_list(attrs) do
    {tx_opts, transform_attrs} = Keyword.split(attrs, [:undo, :timeout])

    Impeller.transaction(session, tx_opts, fn tx ->
      {tx, bpy} = Transaction.ensure_bpy(tx)

      tx
      |> Transaction.get_path(bpy, [:data, :objects])
      |> Transaction.getitem(:last, name, as: :obj)
      |> Transaction.set_attrs(:obj, transform_attrs)
    end)
  end

  @doc """
  Saves the current Blender scene to a `.blend` file.
  """
  @spec save_blend(GenServer.server(), String.t()) :: {:ok, MapSet.t()} | {:error, Error.t()}
  def save_blend(session, filepath) when is_binary(filepath) do
    Impeller.op(session, :wm, :save_as_mainfile, filepath: Path.expand(filepath))
  end

  @doc """
  Opens an existing `.blend` file. Automatically bumps the scene generation.
  """
  @spec open_blend(GenServer.server(), String.t()) :: {:ok, MapSet.t()} | {:error, Error.t()}
  def open_blend(session, filepath) when is_binary(filepath) do
    Impeller.op(session, :wm, :open_mainfile, filepath: Path.expand(filepath))
  end

  defp read_vec_attr(session, name, attr) do
    Impeller.transaction(session, [return: {:to_term, :val, 2}], fn tx ->
      {tx, bpy} = Transaction.ensure_bpy(tx)

      tx
      |> Transaction.get_path(bpy, [:data, :objects])
      |> Transaction.getitem(:last, name)
      |> Transaction.getattr(:last, attr, as: :val)
    end)
  end
end
