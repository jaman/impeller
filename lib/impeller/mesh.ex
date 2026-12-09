defmodule Impeller.Mesh do
  @moduledoc """
  Zero-copy mesh creation, vertex buffer transfer, and GLB import/export helpers.

  Vertex reads and writes use Blender's C fast-path `foreach_get("co", ...)` and
  `foreach_set("co", ...)` over packed native-endian 32-bit float binaries,
  avoiding per-vertex Python loops.

  ## Typical Workflow

      verts = [{0.0, 0.0, 0.0}, {1.0, 0.0, 0.0}, {1.0, 1.0, 0.0}, {0.0, 1.0, 0.0}]
      faces = [[0, 1, 2, 3]]

      {:ok, _obj_ref} = Impeller.Mesh.create(session, "Quad", verts, [], faces)
      {:ok, {4, f32_bin}} = Impeller.Mesh.get_vertices_binary(session, "Quad")

      shifted = Enum.map(verts, fn {x, y, z} -> {x, y, z + 2.0} end)
      {:ok, _} = Impeller.Mesh.set_vertices(session, "Quad", shifted)
      {:ok, _} = Impeller.Mesh.export_glb(session, "quad.glb")

  ## Packing & Unpacking Float32 Vertex Buffers

      iex> verts = [{0.0, 1.5, -2.0}, {3.0, 4.0, 5.0}]
      iex> bin = Impeller.Mesh.pack_vec3_f32(verts)
      iex> byte_size(bin)
      24
      iex> Impeller.Mesh.unpack_vec3_f32(bin)
      [{0.0, 1.5, -2.0}, {3.0, 4.0, 5.0}]
  """

  alias Impeller.{Error, Ref, Transaction}

  @doc """
  Creates a new Blender mesh object from Elixir vertices, edges, and faces,
  links it to the active scene collection, and returns its object reference.
  """
  @spec create(GenServer.server(), String.t(), list(), list(), list(), keyword()) ::
          {:ok, Ref.t()} | {:error, Error.t()}
  def create(session, name, vertices, edges \\ [], faces \\ [], opts \\ [])
      when is_binary(name) and is_list(vertices) and is_list(edges) and is_list(faces) do
    Impeller.transaction(session, Keyword.put_new(opts, :return, :obj), fn tx ->
      {tx, bpy} = Transaction.ensure_bpy(tx)

      tx
      |> Transaction.get_path(bpy, [:data, :meshes])
      |> Transaction.call_method(:last, :new, [name], [], as: :mesh)
      |> Transaction.call_method(:mesh, :from_pydata, [vertices, edges, faces])
      |> Transaction.call_method(:mesh, :update)
      |> Transaction.get_path(bpy, [:data, :objects])
      |> Transaction.call_method(:last, :new, [name, {:bind, :mesh}], [], as: :obj)
      |> Transaction.get_path(bpy, [:context, :collection, :objects])
      |> Transaction.call_method(:last, :link, [{:bind, :obj}])
    end)
  end

  @doc """
  Reads all vertex coordinates of a mesh (or mesh object) as a packed native-endian
  float32 binary (`3 * vertex_count * 4` bytes) via `foreach_get("co", ...)`.
  """
  @spec get_vertices_binary(GenServer.server(), String.t()) ::
          {:ok, {non_neg_integer(), binary()}} | {:error, Error.t()}
  def get_vertices_binary(session, object_name) when is_binary(object_name) do
    with {:ok, count} <- vertex_count(session, object_name),
         {:ok, bin} <-
           Impeller.transaction(session, [return: :coords], fn tx ->
             {tx, bpy} = Transaction.ensure_bpy(tx)

             tx
             |> Transaction.get_path(bpy, [:data, :objects])
             |> Transaction.getitem(:last, object_name)
             |> Transaction.get_path(:last, [:data, :vertices])
             |> Transaction.foreach_get(:last, "co", "f", count * 3, as: :coords)
           end) do
      {:ok, {count, bin}}
    end
  end

  @doc """
  Reads all vertex coordinates as a list of `{x, y, z}` float tuples.
  """
  @spec get_vertices(GenServer.server(), String.t()) ::
          {:ok, [{float(), float(), float()}]} | {:error, Error.t()}
  def get_vertices(session, object_name) when is_binary(object_name) do
    with {:ok, {_count, bin}} <- get_vertices_binary(session, object_name) do
      {:ok, unpack_vec3_f32(bin)}
    end
  end

  @doc """
  Writes packed native-endian float32 vertex coordinates (`3 * vertex_count * 4` bytes)
  directly into a Blender mesh using `foreach_set("co", ...)` and updates the mesh.
  """
  @spec set_vertices_binary(GenServer.server(), String.t(), binary(), keyword()) ::
          {:ok, term()} | {:error, Error.t()}
  def set_vertices_binary(session, object_name, f32_binary, opts \\ [])
      when is_binary(object_name) and is_binary(f32_binary) do
    Impeller.transaction(session, opts, fn tx ->
      {tx, bpy} = Transaction.ensure_bpy(tx)

      tx
      |> Transaction.get_path(bpy, [:data, :objects])
      |> Transaction.getitem(:last, object_name)
      |> Transaction.getattr(:last, :data, as: :mesh)
      |> Transaction.getattr(:mesh, :vertices)
      |> Transaction.foreach_set(:last, "co", "f", f32_binary)
      |> Transaction.call_method(:mesh, :update)
    end)
  end

  @doc """
  Packs a list of `{x, y, z}` tuples into a native-endian float32 binary and writes it
  to the target mesh object.
  """
  @spec set_vertices(GenServer.server(), String.t(), [{number(), number(), number()}], keyword()) ::
          {:ok, term()} | {:error, Error.t()}
  def set_vertices(session, object_name, vertices, opts \\ []) when is_list(vertices) do
    set_vertices_binary(session, object_name, pack_vec3_f32(vertices), opts)
  end

  @doc """
  Returns the vertex count of a mesh object by name.
  """
  @spec vertex_count(GenServer.server(), String.t()) ::
          {:ok, non_neg_integer()} | {:error, Error.t()}
  def vertex_count(session, object_name) when is_binary(object_name) do
    Impeller.transaction(session, [], fn tx ->
      {tx, bpy} = Transaction.ensure_bpy(tx)

      tx
      |> Transaction.get_path(bpy, [:data, :objects])
      |> Transaction.getitem(:last, object_name)
      |> Transaction.get_path(:last, [:data, :vertices])
      |> Transaction.length(:last)
    end)
  end

  @doc """
  Returns the polygon count of a mesh object by name.
  """
  @spec polygon_count(GenServer.server(), String.t()) ::
          {:ok, non_neg_integer()} | {:error, Error.t()}
  def polygon_count(session, object_name) when is_binary(object_name) do
    Impeller.transaction(session, [], fn tx ->
      {tx, bpy} = Transaction.ensure_bpy(tx)

      tx
      |> Transaction.get_path(bpy, [:data, :objects])
      |> Transaction.getitem(:last, object_name)
      |> Transaction.get_path(:last, [:data, :polygons])
      |> Transaction.length(:last)
    end)
  end

  @doc """
  Exports the current scene (or selection) to a `.glb` / `.gltf` file via `bpy.ops.export_scene.gltf`.
  """
  @spec export_glb(GenServer.server(), String.t(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def export_glb(session, filepath, kwargs \\ []) when is_binary(filepath) do
    params =
      kwargs
      |> Keyword.put_new(:export_format, "GLB")
      |> Keyword.put(:filepath, Path.expand(filepath))

    Impeller.op(session, :export_scene, :gltf, params)
  end

  @doc """
  Imports a `.glb` / `.gltf` file into the current scene via `bpy.ops.import_scene.gltf`.
  """
  @spec import_glb(GenServer.server(), String.t(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def import_glb(session, filepath, kwargs \\ []) when is_binary(filepath) do
    params = Keyword.put(kwargs, :filepath, Path.expand(filepath))
    Impeller.op(session, :import_scene, :gltf, params)
  end

  @doc """
  Packs a list of `{x, y, z}` tuples into a native-endian 32-bit float binary.
  """
  @spec pack_vec3_f32([{number(), number(), number()}]) :: binary()
  def pack_vec3_f32(vertices) when is_list(vertices) do
    vertices
    |> Enum.map(fn {x, y, z} ->
      <<x::float-native-32, y::float-native-32, z::float-native-32>>
    end)
    |> IO.iodata_to_binary()
  end

  @doc """
  Unpacks a native-endian 32-bit float binary into a list of `{x, y, z}` tuples.
  """
  @spec unpack_vec3_f32(binary()) :: [{float(), float(), float()}]
  def unpack_vec3_f32(binary) when is_binary(binary) do
    for <<x::float-native-32, y::float-native-32, z::float-native-32 <- binary>> do
      {x, y, z}
    end
  end
end
