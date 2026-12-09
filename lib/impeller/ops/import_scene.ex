defmodule Impeller.Ops.ImportScene do
  @moduledoc """
  Generated Impeller bindings for `bpy.ops.import_scene`.
  """

  alias Impeller.{Error, Transaction}

  @doc """
  Load a FBX file

  ## Options

  - `:filepath` (`STRING`) — Filepath used for importing the file
  - `:directory` (`STRING`)
  - `:filter_glob` (`STRING`)
  - `:files` (`COLLECTION`)
  - `:ui_tab` (`ENUM`) — Import options categories (values: `"MAIN"`, `"ARMATURE"`)
  - `:use_manual_orientation` (`BOOLEAN`) — Specify orientation and scale, instead of using embedded data in FBX file
  - `:global_scale` (`FLOAT`)
  - `:bake_space_transform` (`BOOLEAN`) — Bake space transform into object data, avoids getting unwanted rotations to objects when target space is not aligned with Blender's space (WARNING! experimental option, use at own risk, known to be broken with armatures/animations)
  - `:use_custom_normals` (`BOOLEAN`) — Import custom normals, if available (otherwise Blender will recompute them)
  - `:colors_type` (`ENUM`) — Import vertex color attributes (values: `"NONE"`, `"SRGB"`, `"LINEAR"`)
  - `:use_image_search` (`BOOLEAN`) — Search subdirs for any associated images (WARNING: may be slow)
  - `:use_alpha_decals` (`BOOLEAN`) — Treat materials with alpha as decals (no shadow casting)
  - `:decal_offset` (`FLOAT`) — Displace geometry of alpha meshes
  - `:use_anim` (`BOOLEAN`) — Import FBX animation
  - `:anim_offset` (`FLOAT`) — Offset to apply to animation during import, in frames
  - `:use_subsurf` (`BOOLEAN`) — Import FBX subdivision information as subdivision surface modifiers
  - `:use_custom_props` (`BOOLEAN`) — Import user properties as custom properties
  - `:use_custom_props_enum_as_string` (`BOOLEAN`) — Store enumeration values as strings
  - `:ignore_leaf_bones` (`BOOLEAN`) — Ignore the last bone at the end of each chain (used to mark the length of the previous bone)
  - `:force_connect_children` (`BOOLEAN`) — Force connection of children bones to their parent, even if their computed head/tail positions do not match (can be useful with pure-joints-type armatures)
  - `:automatic_bone_orientation` (`BOOLEAN`) — Try to align the major bone axis with the bone children
  - `:primary_bone_axis` (`ENUM`) (values: `"X"`, `"Y"`, `"Z"`, `"-X"`, `"-Y"`, `"-Z"`)
  - `:secondary_bone_axis` (`ENUM`) (values: `"X"`, `"Y"`, `"Z"`, `"-X"`, `"-Y"`, `"-Z"`)
  - `:use_prepost_rot` (`BOOLEAN`) — Use pre/post rotation from FBX transform (you may have to disable that in some cases)
  - `:mtl_name_collision_mode` (`ENUM`) — Behavior when the name of an imported material conflicts with an existing material (values: `"MAKE_UNIQUE"`, `"REFERENCE_EXISTING"`)
  - `:axis_forward` (`ENUM`) (values: `"X"`, `"Y"`, `"Z"`, `"-X"`, `"-Y"`, `"-Z"`)
  - `:axis_up` (`ENUM`) (values: `"X"`, `"Y"`, `"Z"`, `"-X"`, `"-Y"`, `"-Z"`)
  """
  @spec fbx(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def fbx(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "import_scene", "fbx", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.import_scene.fbx` to an `Impeller.Transaction`.
  """
  @spec tx_fbx(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_fbx(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "import_scene", "fbx", kwargs, opts)
  end

  @doc """
  Load a glTF 2.0 file

  ## Options

  - `:filepath` (`STRING`) — Filepath used for importing the file
  - `:export_import_convert_lighting_mode` (`ENUM`) — Optional backwards compatibility for non-standard render engines. Applies to lights (values: `"SPEC"`, `"COMPAT"`, `"RAW"`)
  - `:filter_glob` (`STRING`)
  - `:directory` (`STRING`)
  - `:files` (`COLLECTION`)
  - `:loglevel` (`INT`) — Log Level
  - `:import_pack_images` (`BOOLEAN`) — Pack all images into .blend file
  - `:merge_vertices` (`BOOLEAN`) — The glTF format requires discontinuous normals, UVs, and other vertex attributes to be stored as separate vertices, as required for rendering on typical graphics hardware. This option attempts to combine co-located vertices where possible. Currently cannot combine verts with different normals
  - `:import_shading` (`ENUM`) — How normals are computed during import (values: `"NORMALS"`, `"FLAT"`, `"SMOOTH"`)
  - `:bone_heuristic` (`ENUM`) — Heuristic for placing bones. Tries to make bones pretty (values: `"BLENDER"`, `"TEMPERANCE"`, `"FORTUNE"`)
  - `:disable_bone_shape` (`BOOLEAN`) — Do not create bone shapes
  - `:bone_shape_scale_factor` (`FLOAT`) — Scale factor for bone shapes
  - `:guess_original_bind_pose` (`BOOLEAN`) — Try to guess the original bind pose for skinned meshes from the inverse bind matrices. When off, use default/rest pose as bind pose
  - `:import_webp_texture` (`BOOLEAN`) — If a texture exists in WebP format, loads the WebP texture instead of the fallback PNG/JPEG one
  - `:import_unused_materials` (`BOOLEAN`) — Import materials & Images not assigned to any mesh
  - `:import_select_created_objects` (`BOOLEAN`) — Select created objects at the end of the import
  - `:import_scene_extras` (`BOOLEAN`) — Import scene extras as custom properties. Existing custom properties will be overwritten
  - `:import_scene_as_collection` (`BOOLEAN`) — Import the scene as a collection
  - `:import_merge_material_slots` (`BOOLEAN`) — Merge material slots when possible
  - `:import_point_as_pointcloud` (`BOOLEAN`) — Import mesh with only POINTS primitives as Point Cloud objects
  """
  @spec gltf(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def gltf(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "import_scene", "gltf", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.import_scene.gltf` to an `Impeller.Transaction`.
  """
  @spec tx_gltf(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_gltf(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "import_scene", "gltf", kwargs, opts)
  end
end
