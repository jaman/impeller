defmodule Impeller.Ops.Object do
  @moduledoc """
  Generated Impeller bindings for `bpy.ops.object`.
  """

  alias Impeller.{Error, Transaction}

  @doc """
  Add an object to the scene

  ## Options

  - `:radius` (`FLOAT`)
  - `:type` (`ENUM`) (values: `"MESH"`, `"CURVE"`, `"SURFACE"`, `"META"`, `"FONT"`, `"CURVES"`, `"POINTCLOUD"`, `"VOLUME"`)
  - `:enter_editmode` (`BOOLEAN`) — Enter edit mode when adding this object
  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  """
  @spec add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.add` to an `Impeller.Transaction`.
  """
  @spec tx_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "add", kwargs, opts)
  end

  @doc """
  (undocumented operator)
  """
  @spec add_modifier_menu(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def add_modifier_menu(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "add_modifier_menu", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.add_modifier_menu` to an `Impeller.Transaction`.
  """
  @spec tx_add_modifier_menu(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_add_modifier_menu(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "add_modifier_menu", kwargs, opts)
  end

  @doc """
  Add named object

  ## Options

  - `:linked` (`BOOLEAN`) — Duplicate object but not object data, linking to the original data
  - `:name` (`STRING`) — Name of the data-block to use by the operator
  - `:session_uid` (`INT`) — Session UID of the data-block to use by the operator
  - `:matrix` (`FLOAT`)
  - `:drop_x` (`INT`) — X-coordinate (screen space) to place the new object under
  - `:drop_y` (`INT`) — Y-coordinate (screen space) to place the new object under
  """
  @spec add_named(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def add_named(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "add_named", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.add_named` to an `Impeller.Transaction`.
  """
  @spec tx_add_named(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_add_named(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "add_named", kwargs, opts)
  end

  @doc """
  Align objects

  ## Options

  - `:bb_quality` (`BOOLEAN`) — Enables high quality but slow calculation of the bounding box for perfect results on complex shape meshes with rotation/scale
  - `:align_mode` (`ENUM`) — Side of object to use for alignment (values: `"OPT_1"`, `"OPT_2"`, `"OPT_3"`)
  - `:relative_to` (`ENUM`) — Reference location to align to (values: `"OPT_1"`, `"OPT_2"`, `"OPT_3"`, `"OPT_4"`)
  - `:align_axis` (`ENUM`) — Align to axis (values: `"X"`, `"Y"`, `"Z"`)
  """
  @spec align(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def align(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "align", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.align` to an `Impeller.Transaction`.
  """
  @spec tx_align(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_align(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "align", kwargs, opts)
  end

  @doc """
  Convert object animation for normal transforms to delta transforms
  """
  @spec anim_transforms_to_deltas(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def anim_transforms_to_deltas(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "anim_transforms_to_deltas", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.anim_transforms_to_deltas` to an `Impeller.Transaction`.
  """
  @spec tx_anim_transforms_to_deltas(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_anim_transforms_to_deltas(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "anim_transforms_to_deltas", kwargs, opts)
  end

  @doc """
  Add an armature object to the scene

  ## Options

  - `:radius` (`FLOAT`)
  - `:enter_editmode` (`BOOLEAN`) — Enter edit mode when adding this object
  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  """
  @spec armature_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def armature_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "armature_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.armature_add` to an `Impeller.Transaction`.
  """
  @spec tx_armature_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_armature_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "armature_add", kwargs, opts)
  end

  @doc """
  Assign the current values of custom properties as their defaults, for use as part of the rest pose state in NLA track mixing

  ## Options

  - `:process_data` (`BOOLEAN`)
  - `:process_bones` (`BOOLEAN`)
  """
  @spec assign_property_defaults(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def assign_property_defaults(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "assign_property_defaults", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.assign_property_defaults` to an `Impeller.Transaction`.
  """
  @spec tx_assign_property_defaults(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_assign_property_defaults(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "assign_property_defaults", kwargs, opts)
  end

  @doc """
  Bake image textures of selected objects

  ## Options

  - `:type` (`ENUM`) — Type of pass to bake, some of them may not be supported by the current render engine (values: `"COMBINED"`, `"AO"`, `"SHADOW"`, `"POSITION"`, `"NORMAL"`, `"UV"`, `"ROUGHNESS"`, `"EMIT"`)
  - `:pass_filter` (`ENUM`) — Filter to combined, diffuse, glossy, transmission and subsurface passes (values: `"NONE"`, `"EMIT"`, `"DIRECT"`, `"INDIRECT"`, `"COLOR"`, `"DIFFUSE"`, `"GLOSSY"`, `"TRANSMISSION"`)
  - `:filepath` (`STRING`) — Image filepath to use when saving externally
  - `:width` (`INT`) — Horizontal dimension of the baking map (external only)
  - `:height` (`INT`) — Vertical dimension of the baking map (external only)
  - `:margin` (`INT`) — Extends the baked result as a post process filter
  - `:margin_type` (`ENUM`) — Which algorithm to use to generate the margin (values: `"ADJACENT_FACES"`, `"EXTEND"`)
  - `:use_selected_to_active` (`BOOLEAN`) — Bake shading on the surface of selected objects to the active object
  - `:max_ray_distance` (`FLOAT`) — The maximum ray distance for matching points between the active and selected objects. If zero, there is no limit
  - `:cage_extrusion` (`FLOAT`) — Inflate the active object by the specified distance for baking. This helps matching to points nearer to the outside of the selected object meshes
  - `:cage_object` (`STRING`) — Object to use as cage, instead of calculating the cage from the active object with cage extrusion
  - `:normal_space` (`ENUM`) — Choose normal space for baking (values: `"OBJECT"`, `"TANGENT"`)
  - `:normal_r` (`ENUM`) — Axis to bake in red channel (values: `"POS_X"`, `"POS_Y"`, `"POS_Z"`, `"NEG_X"`, `"NEG_Y"`, `"NEG_Z"`)
  - `:normal_g` (`ENUM`) — Axis to bake in green channel (values: `"POS_X"`, `"POS_Y"`, `"POS_Z"`, `"NEG_X"`, `"NEG_Y"`, `"NEG_Z"`)
  - `:normal_b` (`ENUM`) — Axis to bake in blue channel (values: `"POS_X"`, `"POS_Y"`, `"POS_Z"`, `"NEG_X"`, `"NEG_Y"`, `"NEG_Z"`)
  - `:target` (`ENUM`) — Where to output the baked map (values: `"IMAGE_TEXTURES"`, `"VERTEX_COLORS"`)
  - `:save_mode` (`ENUM`) — Where to save baked image textures (values: `"INTERNAL"`, `"EXTERNAL"`)
  - `:use_clear` (`BOOLEAN`) — Clear images before baking (only for internal saving)
  - `:use_cage` (`BOOLEAN`) — Cast rays to active object from a cage
  - `:use_split_materials` (`BOOLEAN`) — Split baked maps per material, using material name in output file (external only)
  - `:use_automatic_name` (`BOOLEAN`) — Automatically name the output file with the pass type
  - `:uv_layer` (`STRING`) — UV layer to override active
  """
  @spec bake(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def bake(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "bake", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.bake` to an `Impeller.Transaction`.
  """
  @spec tx_bake(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_bake(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "bake", kwargs, opts)
  end

  @doc """
  Bake image textures of selected objects
  """
  @spec bake_image(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def bake_image(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "bake_image", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.bake_image` to an `Impeller.Transaction`.
  """
  @spec tx_bake_image(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_bake_image(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "bake_image", kwargs, opts)
  end

  @doc """
  Add a camera object to the scene

  ## Options

  - `:enter_editmode` (`BOOLEAN`) — Enter edit mode when adding this object
  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  """
  @spec camera_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def camera_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "camera_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.camera_add` to an `Impeller.Transaction`.
  """
  @spec tx_camera_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_camera_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "camera_add", kwargs, opts)
  end

  @doc """
  Update custom camera with new parameters from the shader
  """
  @spec camera_custom_update(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def camera_custom_update(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "camera_custom_update", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.camera_custom_update` to an `Impeller.Transaction`.
  """
  @spec tx_camera_custom_update(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_camera_custom_update(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "camera_custom_update", kwargs, opts)
  end

  @doc """
  Delete the selected local overrides and relink their usages to the linked data-blocks if possible, else reset them and mark them as non editable
  """
  @spec clear_override_library(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def clear_override_library(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "clear_override_library", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.clear_override_library` to an `Impeller.Transaction`.
  """
  @spec tx_clear_override_library(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_clear_override_library(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "clear_override_library", kwargs, opts)
  end

  @doc """
  Add an object to a new collection
  """
  @spec collection_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def collection_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "collection_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.collection_add` to an `Impeller.Transaction`.
  """
  @spec tx_collection_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_collection_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "collection_add", kwargs, opts)
  end

  @doc """
  Add the dragged collection to the scene

  ## Options

  - `:session_uid` (`INT`) — Session UID of the data-block to use by the operator
  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  - `:use_instance` (`BOOLEAN`) — Add the dropped collection as collection instance
  - `:drop_x` (`INT`) — X-coordinate (screen space) to place the new object under
  - `:drop_y` (`INT`) — Y-coordinate (screen space) to place the new object under
  - `:collection` (`ENUM`)
  """
  @spec collection_external_asset_drop(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def collection_external_asset_drop(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "collection_external_asset_drop", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.collection_external_asset_drop` to an `Impeller.Transaction`.
  """
  @spec tx_collection_external_asset_drop(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_collection_external_asset_drop(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "collection_external_asset_drop", kwargs, opts)
  end

  @doc """
  Add a collection instance

  ## Options

  - `:name` (`STRING`) — Collection name to add
  - `:collection` (`ENUM`)
  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  - `:session_uid` (`INT`) — Session UID of the data-block to use by the operator
  - `:drop_x` (`INT`) — X-coordinate (screen space) to place the new object under
  - `:drop_y` (`INT`) — Y-coordinate (screen space) to place the new object under
  """
  @spec collection_instance_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def collection_instance_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "collection_instance_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.collection_instance_add` to an `Impeller.Transaction`.
  """
  @spec tx_collection_instance_add(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_collection_instance_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "collection_instance_add", kwargs, opts)
  end

  @doc """
  Add an object to an existing collection

  ## Options

  - `:collection` (`ENUM`)
  """
  @spec collection_link(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def collection_link(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "collection_link", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.collection_link` to an `Impeller.Transaction`.
  """
  @spec tx_collection_link(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_collection_link(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "collection_link", kwargs, opts)
  end

  @doc """
  Select all objects in collection
  """
  @spec collection_objects_select(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def collection_objects_select(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "collection_objects_select", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.collection_objects_select` to an `Impeller.Transaction`.
  """
  @spec tx_collection_objects_select(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_collection_objects_select(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "collection_objects_select", kwargs, opts)
  end

  @doc """
  Remove the active object from this collection
  """
  @spec collection_remove(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def collection_remove(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "collection_remove", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.collection_remove` to an `Impeller.Transaction`.
  """
  @spec tx_collection_remove(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_collection_remove(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "collection_remove", kwargs, opts)
  end

  @doc """
  Unlink the collection from all objects
  """
  @spec collection_unlink(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def collection_unlink(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "collection_unlink", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.collection_unlink` to an `Impeller.Transaction`.
  """
  @spec tx_collection_unlink(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_collection_unlink(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "collection_unlink", kwargs, opts)
  end

  @doc """
  Add a constraint to the active object

  ## Options

  - `:type` (`ENUM`)
  """
  @spec constraint_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def constraint_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "constraint_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.constraint_add` to an `Impeller.Transaction`.
  """
  @spec tx_constraint_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_constraint_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "constraint_add", kwargs, opts)
  end

  @doc """
  Add a constraint to the active object, with target (where applicable) set to the selected objects/bones

  ## Options

  - `:type` (`ENUM`)
  """
  @spec constraint_add_with_targets(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def constraint_add_with_targets(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "constraint_add_with_targets", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.constraint_add_with_targets` to an `Impeller.Transaction`.
  """
  @spec tx_constraint_add_with_targets(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_constraint_add_with_targets(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "constraint_add_with_targets", kwargs, opts)
  end

  @doc """
  Clear all constraints from the selected objects
  """
  @spec constraints_clear(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def constraints_clear(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "constraints_clear", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.constraints_clear` to an `Impeller.Transaction`.
  """
  @spec tx_constraints_clear(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_constraints_clear(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "constraints_clear", kwargs, opts)
  end

  @doc """
  Copy constraints to other selected objects
  """
  @spec constraints_copy(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def constraints_copy(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "constraints_copy", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.constraints_copy` to an `Impeller.Transaction`.
  """
  @spec tx_constraints_copy(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_constraints_copy(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "constraints_copy", kwargs, opts)
  end

  @doc """
  Convert selected objects to another type

  ## Options

  - `:target` (`ENUM`) — Type of object to convert to (values: `"CURVE"`, `"MESH"`, `"POINTCLOUD"`, `"CURVES"`, `"GREASEPENCIL"`)
  - `:keep_original` (`BOOLEAN`) — Keep original objects instead of replacing them
  - `:merge_customdata` (`BOOLEAN`) — Merge UV coordinates that share a vertex to account for imprecision in some modifiers
  - `:thickness` (`INT`)
  - `:faces` (`BOOLEAN`) — Export faces as filled strokes
  - `:offset` (`FLOAT`) — Offset strokes from fill
  """
  @spec convert(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def convert(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "convert", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.convert` to an `Impeller.Transaction`.
  """
  @spec tx_convert(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_convert(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "convert", kwargs, opts)
  end

  @doc """
  Copies the matrix of the currently active object or pose bone to the clipboard. Uses world-space matrices
  """
  @spec copy_global_transform(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def copy_global_transform(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "copy_global_transform", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.copy_global_transform` to an `Impeller.Transaction`.
  """
  @spec tx_copy_global_transform(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_copy_global_transform(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "copy_global_transform", kwargs, opts)
  end

  @doc """
  Copies the matrix of the currently active object or pose bone to the clipboard. Uses matrices relative to a specific object or the active scene camera
  """
  @spec copy_relative_transform(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def copy_relative_transform(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "copy_relative_transform", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.copy_relative_transform` to an `Impeller.Transaction`.
  """
  @spec tx_copy_relative_transform(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_copy_relative_transform(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "copy_relative_transform", kwargs, opts)
  end

  @doc """
  Bind base pose in Corrective Smooth modifier

  ## Options

  - `:modifier` (`STRING`) — Name of the modifier to edit
  """
  @spec correctivesmooth_bind(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def correctivesmooth_bind(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "correctivesmooth_bind", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.correctivesmooth_bind` to an `Impeller.Transaction`.
  """
  @spec tx_correctivesmooth_bind(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_correctivesmooth_bind(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "correctivesmooth_bind", kwargs, opts)
  end

  @doc """
  Add an empty curve object to the scene with the selected mesh as surface

  ## Options

  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  """
  @spec curves_empty_hair_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def curves_empty_hair_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "curves_empty_hair_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.curves_empty_hair_add` to an `Impeller.Transaction`.
  """
  @spec tx_curves_empty_hair_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_curves_empty_hair_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "curves_empty_hair_add", kwargs, opts)
  end

  @doc """
  Add a curves object with random curves to the scene

  ## Options

  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  """
  @spec curves_random_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def curves_random_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "curves_random_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.curves_random_add` to an `Impeller.Transaction`.
  """
  @spec tx_curves_random_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_curves_random_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "curves_random_add", kwargs, opts)
  end

  @doc """
  Add an object data instance

  ## Options

  - `:name` (`STRING`) — Name of the data-block to use by the operator
  - `:session_uid` (`INT`) — Session UID of the data-block to use by the operator
  - `:type` (`ENUM`) (values: `"ACTION"`, `"ARMATURE"`, `"BRUSH"`, `"CACHEFILE"`, `"CAMERA"`, `"COLLECTION"`, `"CURVE"`, `"CURVES"`)
  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  - `:drop_x` (`INT`) — X-coordinate (screen space) to place the new object under
  - `:drop_y` (`INT`) — Y-coordinate (screen space) to place the new object under
  """
  @spec data_instance_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def data_instance_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "data_instance_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.data_instance_add` to an `Impeller.Transaction`.
  """
  @spec tx_data_instance_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_data_instance_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "data_instance_add", kwargs, opts)
  end

  @doc """
  Transfer data layer(s) (weights, edge sharp, etc.) from active to selected meshes

  ## Options

  - `:use_reverse_transfer` (`BOOLEAN`) — Transfer from selected objects to active one
  - `:use_freeze` (`BOOLEAN`) — Prevent changes to settings to re-run the operator, handy to change several things at once with heavy geometry
  - `:data_type` (`ENUM`) — Which data to transfer (values: `"VGROUP_WEIGHTS"`, `"BEVEL_WEIGHT_VERT"`, `"COLOR_VERTEX"`, `"SHARP_EDGE"`, `"SEAM"`, `"CREASE"`, `"BEVEL_WEIGHT_EDGE"`, `"FREESTYLE_EDGE"`)
  - `:use_create` (`BOOLEAN`) — Add data layers on destination meshes if needed
  - `:vert_mapping` (`ENUM`) — Method used to map source vertices to destination ones (values: `"TOPOLOGY"`, `"NEAREST"`, `"EDGE_NEAREST"`, `"EDGEINTERP_NEAREST"`, `"POLY_NEAREST"`, `"POLYINTERP_NEAREST"`, `"POLYINTERP_VNORPROJ"`)
  - `:edge_mapping` (`ENUM`) — Method used to map source edges to destination ones (values: `"TOPOLOGY"`, `"VERT_NEAREST"`, `"NEAREST"`, `"POLY_NEAREST"`, `"EDGEINTERP_VNORPROJ"`)
  - `:loop_mapping` (`ENUM`) — Method used to map source faces' corners to destination ones (values: `"TOPOLOGY"`, `"NEAREST_NORMAL"`, `"NEAREST_POLYNOR"`, `"NEAREST_POLY"`, `"POLYINTERP_NEAREST"`, `"POLYINTERP_LNORPROJ"`)
  - `:poly_mapping` (`ENUM`) — Method used to map source faces to destination ones (values: `"TOPOLOGY"`, `"NEAREST"`, `"NORMAL"`, `"POLYINTERP_PNORPROJ"`)
  - `:use_auto_transform` (`BOOLEAN`) — Automatically compute transformation to get the best possible match between source and destination meshes. Warning: Results will never be as good as manual matching of objects
  - `:use_object_transform` (`BOOLEAN`) — Evaluate source and destination meshes in global space
  - `:use_max_distance` (`BOOLEAN`) — Source elements must be closer than given distance from destination one
  - `:max_distance` (`FLOAT`) — Maximum allowed distance between source and destination element, for non-topology mappings
  - `:ray_radius` (`FLOAT`) — 'Width' of rays (especially useful when raycasting against vertices or edges)
  - `:islands_precision` (`FLOAT`) — Factor controlling precision of islands handling (the higher, the better the results)
  - `:layers_select_src` (`ENUM`) — Which layers to transfer, in case of multi-layers types (values: `"ACTIVE"`, `"ALL"`, `"BONE_SELECT"`, `"BONE_DEFORM"`)
  - `:layers_select_dst` (`ENUM`) — How to match source and destination layers (values: `"ACTIVE"`, `"NAME"`, `"INDEX"`)
  - `:mix_mode` (`ENUM`) — How to affect destination elements with source values (values: `"REPLACE"`, `"ABOVE_THRESHOLD"`, `"BELOW_THRESHOLD"`, `"MIX"`, `"ADD"`, `"SUB"`, `"MUL"`)
  - `:mix_factor` (`FLOAT`) — Factor to use when applying data to destination (exact behavior depends on mix mode)
  """
  @spec data_transfer(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def data_transfer(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "data_transfer", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.data_transfer` to an `Impeller.Transaction`.
  """
  @spec tx_data_transfer(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_data_transfer(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "data_transfer", kwargs, opts)
  end

  @doc """
  Transfer layout of data layer(s) from active to selected meshes

  ## Options

  - `:modifier` (`STRING`) — Name of the modifier to edit
  - `:data_type` (`ENUM`) — Which data to transfer (values: `"VGROUP_WEIGHTS"`, `"BEVEL_WEIGHT_VERT"`, `"COLOR_VERTEX"`, `"SHARP_EDGE"`, `"SEAM"`, `"CREASE"`, `"BEVEL_WEIGHT_EDGE"`, `"FREESTYLE_EDGE"`)
  - `:use_delete` (`BOOLEAN`) — Also delete some data layers from destination if necessary, so that it matches exactly source
  - `:layers_select_src` (`ENUM`) — Which layers to transfer, in case of multi-layers types (values: `"ACTIVE"`, `"ALL"`, `"BONE_SELECT"`, `"BONE_DEFORM"`)
  - `:layers_select_dst` (`ENUM`) — How to match source and destination layers (values: `"ACTIVE"`, `"NAME"`, `"INDEX"`)
  """
  @spec datalayout_transfer(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def datalayout_transfer(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "datalayout_transfer", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.datalayout_transfer` to an `Impeller.Transaction`.
  """
  @spec tx_datalayout_transfer(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_datalayout_transfer(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "datalayout_transfer", kwargs, opts)
  end

  @doc """
  Delete selected objects

  ## Options

  - `:use_global` (`BOOLEAN`) — Remove object from all scenes
  - `:confirm` (`BOOLEAN`) — Prompt for confirmation
  """
  @spec delete(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def delete(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "delete", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.delete` to an `Impeller.Transaction`.
  """
  @spec tx_delete(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_delete(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "delete", kwargs, opts)
  end

  @doc """
  Delete all keys that were generated by the 'Fix to Scene Camera' operator
  """
  @spec delete_fix_to_camera_keys(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def delete_fix_to_camera_keys(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "delete_fix_to_camera_keys", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.delete_fix_to_camera_keys` to an `Impeller.Transaction`.
  """
  @spec tx_delete_fix_to_camera_keys(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_delete_fix_to_camera_keys(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "delete_fix_to_camera_keys", kwargs, opts)
  end

  @doc """
  (undocumented operator)

  ## Options

  - `:session_uid` (`INT`) — Session UID of the geometry node group being dropped
  - `:show_datablock_in_modifier` (`BOOLEAN`)
  """
  @spec drop_geometry_nodes(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def drop_geometry_nodes(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "drop_geometry_nodes", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.drop_geometry_nodes` to an `Impeller.Transaction`.
  """
  @spec tx_drop_geometry_nodes(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_drop_geometry_nodes(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "drop_geometry_nodes", kwargs, opts)
  end

  @doc """
  (undocumented operator)

  ## Options

  - `:name` (`STRING`) — Name of the data-block to use by the operator
  - `:session_uid` (`INT`) — Session UID of the data-block to use by the operator
  """
  @spec drop_named_material(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def drop_named_material(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "drop_named_material", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.drop_named_material` to an `Impeller.Transaction`.
  """
  @spec tx_drop_named_material(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_drop_named_material(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "drop_named_material", kwargs, opts)
  end

  @doc """
  Duplicate selected objects

  ## Options

  - `:linked` (`BOOLEAN`) — Duplicate object but not object data, linking to the original data
  - `:mode` (`ENUM`) (values: `"INIT"`, `"DUMMY"`, `"TRANSLATION"`, `"ROTATION"`, `"RESIZE"`, `"SKIN_RESIZE"`, `"TOSPHERE"`, `"SHEAR"`)
  """
  @spec duplicate(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def duplicate(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "duplicate", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.duplicate` to an `Impeller.Transaction`.
  """
  @spec tx_duplicate(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_duplicate(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "duplicate", kwargs, opts)
  end

  @doc """
  Duplicate the selected objects and move them

  ## Options

  - `:OBJECT_OT_duplicate` (`POINTER`) — Duplicate selected objects
  - `:TRANSFORM_OT_translate` (`POINTER`) — Move selected items
  """
  @spec duplicate_move(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def duplicate_move(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "duplicate_move", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.duplicate_move` to an `Impeller.Transaction`.
  """
  @spec tx_duplicate_move(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_duplicate_move(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "duplicate_move", kwargs, opts)
  end

  @doc """
  Duplicate the selected objects, but not their object data, and move them

  ## Options

  - `:OBJECT_OT_duplicate` (`POINTER`) — Duplicate selected objects
  - `:TRANSFORM_OT_translate` (`POINTER`) — Move selected items
  """
  @spec duplicate_move_linked(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def duplicate_move_linked(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "duplicate_move_linked", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.duplicate_move_linked` to an `Impeller.Transaction`.
  """
  @spec tx_duplicate_move_linked(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_duplicate_move_linked(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "duplicate_move_linked", kwargs, opts)
  end

  @doc """
  Make instanced objects attached to this object real

  ## Options

  - `:use_base_parent` (`BOOLEAN`) — Parent newly created objects to the original instancer
  - `:use_hierarchy` (`BOOLEAN`) — Maintain parent child relationships
  """
  @spec duplicates_make_real(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def duplicates_make_real(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "duplicates_make_real", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.duplicates_make_real` to an `Impeller.Transaction`.
  """
  @spec tx_duplicates_make_real(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_duplicates_make_real(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "duplicates_make_real", kwargs, opts)
  end

  @doc """
  Toggle object's edit mode
  """
  @spec editmode_toggle(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def editmode_toggle(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "editmode_toggle", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.editmode_toggle` to an `Impeller.Transaction`.
  """
  @spec tx_editmode_toggle(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_editmode_toggle(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "editmode_toggle", kwargs, opts)
  end

  @doc """
  Add an empty object with a physics effector to the scene

  ## Options

  - `:type` (`ENUM`) (values: `"FORCE"`, `"WIND"`, `"VORTEX"`, `"MAGNET"`, `"HARMONIC"`, `"CHARGE"`, `"LENNARDJ"`, `"TEXTURE"`)
  - `:radius` (`FLOAT`)
  - `:enter_editmode` (`BOOLEAN`) — Enter edit mode when adding this object
  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  """
  @spec effector_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def effector_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "effector_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.effector_add` to an `Impeller.Transaction`.
  """
  @spec tx_effector_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_effector_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "effector_add", kwargs, opts)
  end

  @doc """
  Add an empty object to the scene

  ## Options

  - `:type` (`ENUM`) (values: `"PLAIN_AXES"`, `"ARROWS"`, `"SINGLE_ARROW"`, `"CIRCLE"`, `"CUBE"`, `"SPHERE"`, `"CONE"`, `"IMAGE"`)
  - `:radius` (`FLOAT`)
  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  """
  @spec empty_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def empty_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "empty_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.empty_add` to an `Impeller.Transaction`.
  """
  @spec tx_empty_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_empty_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "empty_add", kwargs, opts)
  end

  @doc """
  Add an empty image type to scene with data

  ## Options

  - `:filepath` (`STRING`) — Path to file
  - `:hide_props_region` (`BOOLEAN`) — Collapse the region displaying the operator settings
  - `:check_existing` (`BOOLEAN`) — Check and warn on overwriting existing files
  - `:filter_blender` (`BOOLEAN`)
  - `:filter_backup` (`BOOLEAN`)
  - `:filter_image` (`BOOLEAN`)
  - `:filter_movie` (`BOOLEAN`)
  - `:filter_python` (`BOOLEAN`)
  - `:filter_font` (`BOOLEAN`)
  - `:filter_sound` (`BOOLEAN`)
  - `:filter_text` (`BOOLEAN`)
  - `:filter_archive` (`BOOLEAN`)
  - `:filter_btx` (`BOOLEAN`)
  - `:filter_alembic` (`BOOLEAN`)
  - `:filter_usd` (`BOOLEAN`)
  - `:filter_obj` (`BOOLEAN`)
  - `:filter_volume` (`BOOLEAN`)
  - `:filter_folder` (`BOOLEAN`)
  - `:filter_blenlib` (`BOOLEAN`)
  - `:filemode` (`INT`) — The setting for the file browser mode to load a .blend file, a library or a special file
  - `:relative_path` (`BOOLEAN`) — Select the file relative to the blend file
  - `:show_multiview` (`BOOLEAN`)
  - `:use_multiview` (`BOOLEAN`)
  - `:display_type` (`ENUM`) (values: `"DEFAULT"`, `"LIST_VERTICAL"`, `"LIST_HORIZONTAL"`, `"THUMBNAIL"`)
  - `:sort_method` (`ENUM`) (values: `"DEFAULT"`, `"FILE_SORT_ALPHA"`, `"FILE_SORT_EXTENSION"`, `"FILE_SORT_TIME"`, `"FILE_SORT_SIZE"`, `"ASSET_CATALOG"`)
  - `:name` (`STRING`) — Name of the data-block to use by the operator
  - `:session_uid` (`INT`) — Session UID of the data-block to use by the operator
  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  - `:background` (`BOOLEAN`) — Make the image render behind all objects
  """
  @spec empty_image_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def empty_image_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "empty_image_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.empty_image_add` to an `Impeller.Transaction`.
  """
  @spec tx_empty_image_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_empty_image_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "empty_image_add", kwargs, opts)
  end

  @doc """
  Refresh data in the Explode modifier

  ## Options

  - `:modifier` (`STRING`) — Name of the modifier to edit
  """
  @spec explode_refresh(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def explode_refresh(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "explode_refresh", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.explode_refresh` to an `Impeller.Transaction`.
  """
  @spec tx_explode_refresh(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_explode_refresh(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "explode_refresh", kwargs, opts)
  end

  @doc """
  Generate new keys to fix the selected object/bone to the camera on unkeyed frames

  ## Options

  - `:use_location` (`BOOLEAN`) — Create Location keys when fixing to the scene camera
  - `:use_rotation` (`BOOLEAN`) — Create Rotation keys when fixing to the scene camera
  - `:use_scale` (`BOOLEAN`) — Create Scale keys when fixing to the scene camera
  """
  @spec fix_to_camera(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def fix_to_camera(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "fix_to_camera", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.fix_to_camera` to an `Impeller.Transaction`.
  """
  @spec tx_fix_to_camera(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_fix_to_camera(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "fix_to_camera", kwargs, opts)
  end

  @doc """
  Toggle object's force field
  """
  @spec forcefield_toggle(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def forcefield_toggle(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "forcefield_toggle", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.forcefield_toggle` to an `Impeller.Transaction`.
  """
  @spec tx_forcefield_toggle(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_forcefield_toggle(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "forcefield_toggle", kwargs, opts)
  end

  @doc """
  Delete baked data of a single bake node or simulation

  ## Options

  - `:session_uid` (`INT`) — Session UID of the data-block to use by the operator
  - `:modifier_name` (`STRING`) — Name of the modifier that contains the node
  - `:bake_id` (`INT`) — Nested node id of the node
  """
  @spec geometry_node_bake_delete_single(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def geometry_node_bake_delete_single(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "geometry_node_bake_delete_single", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.geometry_node_bake_delete_single` to an `Impeller.Transaction`.
  """
  @spec tx_geometry_node_bake_delete_single(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_geometry_node_bake_delete_single(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "geometry_node_bake_delete_single", kwargs, opts)
  end

  @doc """
  Pack baked data from disk into the .blend file

  ## Options

  - `:session_uid` (`INT`) — Session UID of the data-block to use by the operator
  - `:modifier_name` (`STRING`) — Name of the modifier that contains the node
  - `:bake_id` (`INT`) — Nested node id of the node
  """
  @spec geometry_node_bake_pack_single(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def geometry_node_bake_pack_single(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "geometry_node_bake_pack_single", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.geometry_node_bake_pack_single` to an `Impeller.Transaction`.
  """
  @spec tx_geometry_node_bake_pack_single(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_geometry_node_bake_pack_single(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "geometry_node_bake_pack_single", kwargs, opts)
  end

  @doc """
  Bake a single bake node or simulation

  ## Options

  - `:session_uid` (`INT`) — Session UID of the data-block to use by the operator
  - `:modifier_name` (`STRING`) — Name of the modifier that contains the node
  - `:bake_id` (`INT`) — Nested node id of the node
  """
  @spec geometry_node_bake_single(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def geometry_node_bake_single(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "geometry_node_bake_single", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.geometry_node_bake_single` to an `Impeller.Transaction`.
  """
  @spec tx_geometry_node_bake_single(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_geometry_node_bake_single(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "geometry_node_bake_single", kwargs, opts)
  end

  @doc """
  Unpack baked data from the .blend file to disk

  ## Options

  - `:session_uid` (`INT`) — Session UID of the data-block to use by the operator
  - `:modifier_name` (`STRING`) — Name of the modifier that contains the node
  - `:bake_id` (`INT`) — Nested node id of the node
  - `:method` (`ENUM`) — How to unpack (values: `"USE_LOCAL"`, `"WRITE_LOCAL"`, `"USE_ORIGINAL"`, `"WRITE_ORIGINAL"`)
  """
  @spec geometry_node_bake_unpack_single(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def geometry_node_bake_unpack_single(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "geometry_node_bake_unpack_single", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.geometry_node_bake_unpack_single` to an `Impeller.Transaction`.
  """
  @spec tx_geometry_node_bake_unpack_single(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_geometry_node_bake_unpack_single(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "geometry_node_bake_unpack_single", kwargs, opts)
  end

  @doc """
  Duplicate the active geometry node group and assign it to the active modifier
  """
  @spec geometry_node_tree_copy_assign(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def geometry_node_tree_copy_assign(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "geometry_node_tree_copy_assign", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.geometry_node_tree_copy_assign` to an `Impeller.Transaction`.
  """
  @spec tx_geometry_node_tree_copy_assign(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_geometry_node_tree_copy_assign(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "geometry_node_tree_copy_assign", kwargs, opts)
  end

  @doc """
  Switch between an attribute and a single value to define the data for every element

  ## Options

  - `:input_name` (`STRING`)
  - `:modifier_name` (`STRING`)
  """
  @spec geometry_nodes_input_attribute_toggle(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def geometry_nodes_input_attribute_toggle(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "geometry_nodes_input_attribute_toggle", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.geometry_nodes_input_attribute_toggle` to an `Impeller.Transaction`.
  """
  @spec tx_geometry_nodes_input_attribute_toggle(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_geometry_nodes_input_attribute_toggle(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "geometry_nodes_input_attribute_toggle", kwargs, opts)
  end

  @doc """
  Move inputs and outputs from in the modifier to a new node group

  ## Options

  - `:use_selected_objects` (`BOOLEAN`) — Affect all selected objects instead of just the active object
  """
  @spec geometry_nodes_move_to_nodes(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def geometry_nodes_move_to_nodes(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "geometry_nodes_move_to_nodes", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.geometry_nodes_move_to_nodes` to an `Impeller.Transaction`.
  """
  @spec tx_geometry_nodes_move_to_nodes(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_geometry_nodes_move_to_nodes(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "geometry_nodes_move_to_nodes", kwargs, opts)
  end

  @doc """
  Add a Grease Pencil object to the scene

  ## Options

  - `:type` (`ENUM`) (values: `"EMPTY"`, `"STROKE"`, `"MONKEY"`, `"LINEART_SCENE"`, `"LINEART_COLLECTION"`, `"LINEART_OBJECT"`)
  - `:use_in_front` (`BOOLEAN`) — Show Line Art Grease Pencil in front of everything
  - `:stroke_depth_offset` (`FLOAT`) — Stroke offset for the Line Art modifier
  - `:use_lights` (`BOOLEAN`) — Use lights for this Grease Pencil object
  - `:stroke_depth_order` (`ENUM`) — Defines how the strokes are ordered in 3D space (for objects not displayed 'In Front') (values: `"2D"`, `"3D"`)
  - `:radius` (`FLOAT`)
  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  """
  @spec grease_pencil_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def grease_pencil_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "grease_pencil_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.grease_pencil_add` to an `Impeller.Transaction`.
  """
  @spec tx_grease_pencil_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_grease_pencil_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "grease_pencil_add", kwargs, opts)
  end

  @doc """
  Add a segment to the dash modifier

  ## Options

  - `:modifier` (`STRING`) — Name of the modifier to edit
  """
  @spec grease_pencil_dash_modifier_segment_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def grease_pencil_dash_modifier_segment_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "grease_pencil_dash_modifier_segment_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.grease_pencil_dash_modifier_segment_add` to an `Impeller.Transaction`.
  """
  @spec tx_grease_pencil_dash_modifier_segment_add(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_grease_pencil_dash_modifier_segment_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "grease_pencil_dash_modifier_segment_add", kwargs, opts)
  end

  @doc """
  Move the active dash segment up or down

  ## Options

  - `:modifier` (`STRING`) — Name of the modifier to edit
  - `:type` (`ENUM`) (values: `"UP"`, `"DOWN"`)
  """
  @spec grease_pencil_dash_modifier_segment_move(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def grease_pencil_dash_modifier_segment_move(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "grease_pencil_dash_modifier_segment_move", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.grease_pencil_dash_modifier_segment_move` to an `Impeller.Transaction`.
  """
  @spec tx_grease_pencil_dash_modifier_segment_move(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_grease_pencil_dash_modifier_segment_move(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "grease_pencil_dash_modifier_segment_move", kwargs, opts)
  end

  @doc """
  Remove the active segment from the dash modifier

  ## Options

  - `:modifier` (`STRING`) — Name of the modifier to edit
  - `:index` (`INT`) — Index of the segment to remove
  """
  @spec grease_pencil_dash_modifier_segment_remove(
          GenServer.server(),
          keyword() | map(),
          keyword()
        ) :: {:ok, MapSet.t()} | {:error, Error.t()}
  def grease_pencil_dash_modifier_segment_remove(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "grease_pencil_dash_modifier_segment_remove", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.grease_pencil_dash_modifier_segment_remove` to an `Impeller.Transaction`.
  """
  @spec tx_grease_pencil_dash_modifier_segment_remove(
          Transaction.t(),
          keyword() | map(),
          keyword()
        ) :: Transaction.t()
  def tx_grease_pencil_dash_modifier_segment_remove(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "grease_pencil_dash_modifier_segment_remove", kwargs, opts)
  end

  @doc """
  Add a segment to the time modifier

  ## Options

  - `:modifier` (`STRING`) — Name of the modifier to edit
  """
  @spec grease_pencil_time_modifier_segment_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def grease_pencil_time_modifier_segment_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "grease_pencil_time_modifier_segment_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.grease_pencil_time_modifier_segment_add` to an `Impeller.Transaction`.
  """
  @spec tx_grease_pencil_time_modifier_segment_add(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_grease_pencil_time_modifier_segment_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "grease_pencil_time_modifier_segment_add", kwargs, opts)
  end

  @doc """
  Move the active time segment up or down

  ## Options

  - `:modifier` (`STRING`) — Name of the modifier to edit
  - `:type` (`ENUM`) (values: `"UP"`, `"DOWN"`)
  """
  @spec grease_pencil_time_modifier_segment_move(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def grease_pencil_time_modifier_segment_move(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "grease_pencil_time_modifier_segment_move", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.grease_pencil_time_modifier_segment_move` to an `Impeller.Transaction`.
  """
  @spec tx_grease_pencil_time_modifier_segment_move(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_grease_pencil_time_modifier_segment_move(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "grease_pencil_time_modifier_segment_move", kwargs, opts)
  end

  @doc """
  Remove the active segment from the time modifier

  ## Options

  - `:modifier` (`STRING`) — Name of the modifier to edit
  - `:index` (`INT`) — Index of the segment to remove
  """
  @spec grease_pencil_time_modifier_segment_remove(
          GenServer.server(),
          keyword() | map(),
          keyword()
        ) :: {:ok, MapSet.t()} | {:error, Error.t()}
  def grease_pencil_time_modifier_segment_remove(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "grease_pencil_time_modifier_segment_remove", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.grease_pencil_time_modifier_segment_remove` to an `Impeller.Transaction`.
  """
  @spec tx_grease_pencil_time_modifier_segment_remove(
          Transaction.t(),
          keyword() | map(),
          keyword()
        ) :: Transaction.t()
  def tx_grease_pencil_time_modifier_segment_remove(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "grease_pencil_time_modifier_segment_remove", kwargs, opts)
  end

  @doc """
  Show only objects in collection (Shift to extend)

  ## Options

  - `:collection_index` (`INT`) — Index of the collection to change visibility
  - `:toggle` (`BOOLEAN`) — Toggle visibility
  - `:extend` (`BOOLEAN`) — Extend visibility
  """
  @spec hide_collection(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def hide_collection(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "hide_collection", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.hide_collection` to an `Impeller.Transaction`.
  """
  @spec tx_hide_collection(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_hide_collection(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "hide_collection", kwargs, opts)
  end

  @doc """
  Reveal all render objects by setting the hide render flag
  """
  @spec hide_render_clear_all(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def hide_render_clear_all(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "hide_render_clear_all", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.hide_render_clear_all` to an `Impeller.Transaction`.
  """
  @spec tx_hide_render_clear_all(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_hide_render_clear_all(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "hide_render_clear_all", kwargs, opts)
  end

  @doc """
  Reveal temporarily hidden objects

  ## Options

  - `:select` (`BOOLEAN`) — Select revealed objects
  """
  @spec hide_view_clear(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def hide_view_clear(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "hide_view_clear", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.hide_view_clear` to an `Impeller.Transaction`.
  """
  @spec tx_hide_view_clear(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_hide_view_clear(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "hide_view_clear", kwargs, opts)
  end

  @doc """
  Temporarily hide objects from the viewport

  ## Options

  - `:unselected` (`BOOLEAN`) — Hide unselected rather than selected objects
  """
  @spec hide_view_set(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def hide_view_set(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "hide_view_set", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.hide_view_set` to an `Impeller.Transaction`.
  """
  @spec tx_hide_view_set(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_hide_view_set(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "hide_view_set", kwargs, opts)
  end

  @doc """
  Hook selected vertices to a newly created object
  """
  @spec hook_add_newob(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def hook_add_newob(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "hook_add_newob", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.hook_add_newob` to an `Impeller.Transaction`.
  """
  @spec tx_hook_add_newob(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_hook_add_newob(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "hook_add_newob", kwargs, opts)
  end

  @doc """
  Hook selected vertices to the first selected object

  ## Options

  - `:use_bone` (`BOOLEAN`) — Assign the hook to the hook object's active bone
  """
  @spec hook_add_selob(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def hook_add_selob(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "hook_add_selob", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.hook_add_selob` to an `Impeller.Transaction`.
  """
  @spec tx_hook_add_selob(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_hook_add_selob(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "hook_add_selob", kwargs, opts)
  end

  @doc """
  Assign the selected vertices to a hook

  ## Options

  - `:modifier` (`ENUM`) — Modifier number to assign to
  """
  @spec hook_assign(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def hook_assign(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "hook_assign", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.hook_assign` to an `Impeller.Transaction`.
  """
  @spec tx_hook_assign(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_hook_assign(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "hook_assign", kwargs, opts)
  end

  @doc """
  Set hook center to cursor position

  ## Options

  - `:modifier` (`ENUM`) — Modifier number to assign to
  """
  @spec hook_recenter(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def hook_recenter(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "hook_recenter", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.hook_recenter` to an `Impeller.Transaction`.
  """
  @spec tx_hook_recenter(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_hook_recenter(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "hook_recenter", kwargs, opts)
  end

  @doc """
  Remove a hook from the active object

  ## Options

  - `:modifier` (`ENUM`) — Modifier number to remove
  """
  @spec hook_remove(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def hook_remove(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "hook_remove", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.hook_remove` to an `Impeller.Transaction`.
  """
  @spec tx_hook_remove(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_hook_remove(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "hook_remove", kwargs, opts)
  end

  @doc """
  Recalculate and clear offset transformation

  ## Options

  - `:modifier` (`ENUM`) — Modifier number to assign to
  """
  @spec hook_reset(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def hook_reset(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "hook_reset", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.hook_reset` to an `Impeller.Transaction`.
  """
  @spec tx_hook_reset(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_hook_reset(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "hook_reset", kwargs, opts)
  end

  @doc """
  Select affected vertices on mesh

  ## Options

  - `:modifier` (`ENUM`) — Modifier number to remove
  """
  @spec hook_select(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def hook_select(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "hook_select", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.hook_select` to an `Impeller.Transaction`.
  """
  @spec tx_hook_select(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_hook_select(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "hook_select", kwargs, opts)
  end

  @doc """
  Set offset used for collection instances based on cursor position
  """
  @spec instance_offset_from_cursor(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def instance_offset_from_cursor(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "instance_offset_from_cursor", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.instance_offset_from_cursor` to an `Impeller.Transaction`.
  """
  @spec tx_instance_offset_from_cursor(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_instance_offset_from_cursor(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "instance_offset_from_cursor", kwargs, opts)
  end

  @doc """
  Set offset used for collection instances based on the active object position
  """
  @spec instance_offset_from_object(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def instance_offset_from_object(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "instance_offset_from_object", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.instance_offset_from_object` to an `Impeller.Transaction`.
  """
  @spec tx_instance_offset_from_object(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_instance_offset_from_object(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "instance_offset_from_object", kwargs, opts)
  end

  @doc """
  Set cursor position to the offset used for collection instances
  """
  @spec instance_offset_to_cursor(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def instance_offset_to_cursor(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "instance_offset_to_cursor", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.instance_offset_to_cursor` to an `Impeller.Transaction`.
  """
  @spec tx_instance_offset_to_cursor(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_instance_offset_to_cursor(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "instance_offset_to_cursor", kwargs, opts)
  end

  @doc """
  Hide unselected render objects of same type as active by setting the hide render flag
  """
  @spec isolate_type_render(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def isolate_type_render(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "isolate_type_render", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.isolate_type_render` to an `Impeller.Transaction`.
  """
  @spec tx_isolate_type_render(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_isolate_type_render(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "isolate_type_render", kwargs, opts)
  end

  @doc """
  Join selected objects into active object
  """
  @spec join(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def join(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "join", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.join` to an `Impeller.Transaction`.
  """
  @spec tx_join(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_join(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "join", kwargs, opts)
  end

  @doc """
  Add the vertex positions of selected objects as shape keys or update existing shape keys with matching names

  ## Options

  - `:use_mirror` (`BOOLEAN`) — Mirror the new shape key values
  """
  @spec join_shapes(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def join_shapes(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "join_shapes", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.join_shapes` to an `Impeller.Transaction`.
  """
  @spec tx_join_shapes(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_join_shapes(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "join_shapes", kwargs, opts)
  end

  @doc """
  Transfer UV Maps from active to selected objects (needs matching geometry)
  """
  @spec join_uvs(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def join_uvs(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "join_uvs", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.join_uvs` to an `Impeller.Transaction`.
  """
  @spec tx_join_uvs(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_join_uvs(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "join_uvs", kwargs, opts)
  end

  @doc """
  Bind mesh to system in laplacian deform modifier

  ## Options

  - `:modifier` (`STRING`) — Name of the modifier to edit
  """
  @spec laplaciandeform_bind(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def laplaciandeform_bind(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "laplaciandeform_bind", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.laplaciandeform_bind` to an `Impeller.Transaction`.
  """
  @spec tx_laplaciandeform_bind(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_laplaciandeform_bind(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "laplaciandeform_bind", kwargs, opts)
  end

  @doc """
  Add a lattice and use it to deform selected objects

  ## Options

  - `:fit_to_selected` (`BOOLEAN`) — Resize lattice to fit selected deformable objects
  - `:radius` (`FLOAT`)
  - `:margin` (`FLOAT`) — Add margin to lattice dimensions
  - `:add_modifiers` (`BOOLEAN`) — Automatically add lattice modifiers to selected objects
  - `:resolution_u` (`INT`) — Lattice resolution in U direction
  - `:resolution_v` (`INT`) — Lattice resolution in V direction
  - `:resolution_w` (`INT`) — Lattice resolution in W direction
  - `:enter_editmode` (`BOOLEAN`) — Enter edit mode when adding this object
  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  """
  @spec lattice_add_to_selected(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def lattice_add_to_selected(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "lattice_add_to_selected", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.lattice_add_to_selected` to an `Impeller.Transaction`.
  """
  @spec tx_lattice_add_to_selected(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_lattice_add_to_selected(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "lattice_add_to_selected", kwargs, opts)
  end

  @doc """
  Add a light object to the scene

  ## Options

  - `:type` (`ENUM`) (values: `"POINT"`, `"SUN"`, `"SPOT"`, `"AREA"`)
  - `:radius` (`FLOAT`)
  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  """
  @spec light_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def light_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "light_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.light_add` to an `Impeller.Transaction`.
  """
  @spec tx_light_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_light_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "light_add", kwargs, opts)
  end

  @doc """
  Create new light linking collection used by the active emitter
  """
  @spec light_linking_blocker_collection_new(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def light_linking_blocker_collection_new(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "light_linking_blocker_collection_new", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.light_linking_blocker_collection_new` to an `Impeller.Transaction`.
  """
  @spec tx_light_linking_blocker_collection_new(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_light_linking_blocker_collection_new(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "light_linking_blocker_collection_new", kwargs, opts)
  end

  @doc """
  Light link selected blockers to the active emitter object

  ## Options

  - `:link_state` (`ENUM`) — State of the shadow linking (values: `"INCLUDE"`, `"EXCLUDE"`)
  """
  @spec light_linking_blockers_link(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def light_linking_blockers_link(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "light_linking_blockers_link", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.light_linking_blockers_link` to an `Impeller.Transaction`.
  """
  @spec tx_light_linking_blockers_link(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_light_linking_blockers_link(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "light_linking_blockers_link", kwargs, opts)
  end

  @doc """
  Select all objects which block light from this emitter
  """
  @spec light_linking_blockers_select(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def light_linking_blockers_select(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "light_linking_blockers_select", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.light_linking_blockers_select` to an `Impeller.Transaction`.
  """
  @spec tx_light_linking_blockers_select(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_light_linking_blockers_select(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "light_linking_blockers_select", kwargs, opts)
  end

  @doc """
  Create new light linking collection used by the active emitter
  """
  @spec light_linking_receiver_collection_new(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def light_linking_receiver_collection_new(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "light_linking_receiver_collection_new", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.light_linking_receiver_collection_new` to an `Impeller.Transaction`.
  """
  @spec tx_light_linking_receiver_collection_new(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_light_linking_receiver_collection_new(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "light_linking_receiver_collection_new", kwargs, opts)
  end

  @doc """
  Light link selected receivers to the active emitter object

  ## Options

  - `:link_state` (`ENUM`) — State of the light linking (values: `"INCLUDE"`, `"EXCLUDE"`)
  """
  @spec light_linking_receivers_link(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def light_linking_receivers_link(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "light_linking_receivers_link", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.light_linking_receivers_link` to an `Impeller.Transaction`.
  """
  @spec tx_light_linking_receivers_link(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_light_linking_receivers_link(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "light_linking_receivers_link", kwargs, opts)
  end

  @doc """
  Select all objects which receive light from this emitter
  """
  @spec light_linking_receivers_select(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def light_linking_receivers_select(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "light_linking_receivers_select", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.light_linking_receivers_select` to an `Impeller.Transaction`.
  """
  @spec tx_light_linking_receivers_select(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_light_linking_receivers_select(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "light_linking_receivers_select", kwargs, opts)
  end

  @doc """
  Remove this object or collection from the light linking collection
  """
  @spec light_linking_unlink_from_collection(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def light_linking_unlink_from_collection(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "light_linking_unlink_from_collection", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.light_linking_unlink_from_collection` to an `Impeller.Transaction`.
  """
  @spec tx_light_linking_unlink_from_collection(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_light_linking_unlink_from_collection(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "light_linking_unlink_from_collection", kwargs, opts)
  end

  @doc """
  Add a light probe object

  ## Options

  - `:type` (`ENUM`) (values: `"SPHERE"`, `"PLANE"`, `"VOLUME"`)
  - `:radius` (`FLOAT`)
  - `:enter_editmode` (`BOOLEAN`) — Enter edit mode when adding this object
  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  """
  @spec lightprobe_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def lightprobe_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "lightprobe_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.lightprobe_add` to an `Impeller.Transaction`.
  """
  @spec tx_lightprobe_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_lightprobe_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "lightprobe_add", kwargs, opts)
  end

  @doc """
  Bake irradiance volume light cache

  ## Options

  - `:subset` (`ENUM`) — Subset of probes to update (values: `"ALL"`, `"SELECTED"`, `"ACTIVE"`)
  """
  @spec lightprobe_cache_bake(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def lightprobe_cache_bake(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "lightprobe_cache_bake", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.lightprobe_cache_bake` to an `Impeller.Transaction`.
  """
  @spec tx_lightprobe_cache_bake(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_lightprobe_cache_bake(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "lightprobe_cache_bake", kwargs, opts)
  end

  @doc """
  Delete cached indirect lighting

  ## Options

  - `:subset` (`ENUM`) — Subset of probes to update (values: `"ALL"`, `"SELECTED"`, `"ACTIVE"`)
  """
  @spec lightprobe_cache_free(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def lightprobe_cache_free(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "lightprobe_cache_free", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.lightprobe_cache_free` to an `Impeller.Transaction`.
  """
  @spec tx_lightprobe_cache_free(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_lightprobe_cache_free(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "lightprobe_cache_free", kwargs, opts)
  end

  @doc """
  Bake Line Art for current Grease Pencil object

  ## Options

  - `:bake_all` (`BOOLEAN`) — Bake all Line Art modifiers
  """
  @spec lineart_bake_strokes(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def lineart_bake_strokes(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "lineart_bake_strokes", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.lineart_bake_strokes` to an `Impeller.Transaction`.
  """
  @spec tx_lineart_bake_strokes(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_lineart_bake_strokes(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "lineart_bake_strokes", kwargs, opts)
  end

  @doc """
  Clear all strokes in current Grease Pencil object

  ## Options

  - `:clear_all` (`BOOLEAN`) — Clear all Line Art modifier bakes
  """
  @spec lineart_clear(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def lineart_clear(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "lineart_clear", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.lineart_clear` to an `Impeller.Transaction`.
  """
  @spec tx_lineart_clear(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_lineart_clear(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "lineart_clear", kwargs, opts)
  end

  @doc """
  Link objects to a collection

  ## Options

  - `:collection_uid` (`INT`) — Session UID of the collection to link to
  - `:is_new` (`BOOLEAN`) — Link objects to a new collection
  - `:new_collection_name` (`STRING`) — Name of the newly added collection
  """
  @spec link_to_collection(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def link_to_collection(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "link_to_collection", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.link_to_collection` to an `Impeller.Transaction`.
  """
  @spec tx_link_to_collection(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_link_to_collection(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "link_to_collection", kwargs, opts)
  end

  @doc """
  Clear the object's location

  ## Options

  - `:clear_delta` (`BOOLEAN`) — Clear delta location in addition to clearing the normal location transform
  """
  @spec location_clear(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def location_clear(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "location_clear", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.location_clear` to an `Impeller.Transaction`.
  """
  @spec tx_location_clear(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_location_clear(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "location_clear", kwargs, opts)
  end

  @doc """
  Convert objects into instanced faces
  """
  @spec make_dupli_face(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def make_dupli_face(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "make_dupli_face", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.make_dupli_face` to an `Impeller.Transaction`.
  """
  @spec tx_make_dupli_face(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_make_dupli_face(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "make_dupli_face", kwargs, opts)
  end

  @doc """
  Transfer data from active object to selected objects

  ## Options

  - `:type` (`ENUM`) (values: `"OBDATA"`, `"MATERIAL"`, `"ANIMATION"`, `"GROUPS"`, `"DUPLICOLLECTION"`, `"FONTS"`, `"MODIFIERS"`, `"CONSTRAINTS"`)
  """
  @spec make_links_data(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def make_links_data(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "make_links_data", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.make_links_data` to an `Impeller.Transaction`.
  """
  @spec tx_make_links_data(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_make_links_data(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "make_links_data", kwargs, opts)
  end

  @doc """
  Link selection to another scene

  ## Options

  - `:scene` (`ENUM`)
  """
  @spec make_links_scene(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def make_links_scene(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "make_links_scene", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.make_links_scene` to an `Impeller.Transaction`.
  """
  @spec tx_make_links_scene(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_make_links_scene(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "make_links_scene", kwargs, opts)
  end

  @doc """
  Make library linked data-blocks local to this file

  ## Options

  - `:type` (`ENUM`) (values: `"SELECT_OBJECT"`, `"SELECT_OBDATA"`, `"SELECT_OBDATA_MATERIAL"`, `"ALL"`)
  """
  @spec make_local(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def make_local(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "make_local", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.make_local` to an `Impeller.Transaction`.
  """
  @spec tx_make_local(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_make_local(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "make_local", kwargs, opts)
  end

  @doc """
  Create a local override of the selected linked objects, and their hierarchy of dependencies

  ## Options

  - `:collection` (`INT`) — Session UID of the directly linked collection containing the selected object, to make an override from
  """
  @spec make_override_library(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def make_override_library(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "make_override_library", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.make_override_library` to an `Impeller.Transaction`.
  """
  @spec tx_make_override_library(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_make_override_library(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "make_override_library", kwargs, opts)
  end

  @doc """
  Make linked data local to each object

  ## Options

  - `:type` (`ENUM`) (values: `"SELECTED_OBJECTS"`, `"ALL"`)
  - `:object` (`BOOLEAN`) — Make single user objects
  - `:obdata` (`BOOLEAN`) — Make single user object data
  - `:material` (`BOOLEAN`) — Make materials local to each data-block
  - `:animation` (`BOOLEAN`) — Make object animation data local to each object
  - `:obdata_animation` (`BOOLEAN`) — Make object data (mesh, curve etc.) animation data local to each object
  """
  @spec make_single_user(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def make_single_user(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "make_single_user", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.make_single_user` to an `Impeller.Transaction`.
  """
  @spec tx_make_single_user(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_make_single_user(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "make_single_user", kwargs, opts)
  end

  @doc """
  Add a new material slot
  """
  @spec material_slot_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def material_slot_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "material_slot_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.material_slot_add` to an `Impeller.Transaction`.
  """
  @spec tx_material_slot_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_material_slot_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "material_slot_add", kwargs, opts)
  end

  @doc """
  Assign active material slot to selection
  """
  @spec material_slot_assign(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def material_slot_assign(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "material_slot_assign", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.material_slot_assign` to an `Impeller.Transaction`.
  """
  @spec tx_material_slot_assign(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_material_slot_assign(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "material_slot_assign", kwargs, opts)
  end

  @doc """
  Copy material to selected objects
  """
  @spec material_slot_copy(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def material_slot_copy(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "material_slot_copy", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.material_slot_copy` to an `Impeller.Transaction`.
  """
  @spec tx_material_slot_copy(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_material_slot_copy(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "material_slot_copy", kwargs, opts)
  end

  @doc """
  Deselect by active material slot
  """
  @spec material_slot_deselect(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def material_slot_deselect(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "material_slot_deselect", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.material_slot_deselect` to an `Impeller.Transaction`.
  """
  @spec tx_material_slot_deselect(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_material_slot_deselect(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "material_slot_deselect", kwargs, opts)
  end

  @doc """
  Move the active material up/down in the list

  ## Options

  - `:direction` (`ENUM`) — Direction to move the active material towards (values: `"UP"`, `"DOWN"`)
  """
  @spec material_slot_move(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def material_slot_move(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "material_slot_move", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.material_slot_move` to an `Impeller.Transaction`.
  """
  @spec tx_material_slot_move(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_material_slot_move(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "material_slot_move", kwargs, opts)
  end

  @doc """
  Remove the selected material slot
  """
  @spec material_slot_remove(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def material_slot_remove(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "material_slot_remove", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.material_slot_remove` to an `Impeller.Transaction`.
  """
  @spec tx_material_slot_remove(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_material_slot_remove(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "material_slot_remove", kwargs, opts)
  end

  @doc """
  Remove all materials
  """
  @spec material_slot_remove_all(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def material_slot_remove_all(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "material_slot_remove_all", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.material_slot_remove_all` to an `Impeller.Transaction`.
  """
  @spec tx_material_slot_remove_all(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_material_slot_remove_all(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "material_slot_remove_all", kwargs, opts)
  end

  @doc """
  Remove unused material slots
  """
  @spec material_slot_remove_unused(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def material_slot_remove_unused(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "material_slot_remove_unused", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.material_slot_remove_unused` to an `Impeller.Transaction`.
  """
  @spec tx_material_slot_remove_unused(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_material_slot_remove_unused(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "material_slot_remove_unused", kwargs, opts)
  end

  @doc """
  Select by active material slot
  """
  @spec material_slot_select(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def material_slot_select(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "material_slot_select", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.material_slot_select` to an `Impeller.Transaction`.
  """
  @spec tx_material_slot_select(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_material_slot_select(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "material_slot_select", kwargs, opts)
  end

  @doc """
  Bind mesh to cage in mesh deform modifier

  ## Options

  - `:modifier` (`STRING`) — Name of the modifier to edit
  """
  @spec meshdeform_bind(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def meshdeform_bind(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "meshdeform_bind", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.meshdeform_bind` to an `Impeller.Transaction`.
  """
  @spec tx_meshdeform_bind(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_meshdeform_bind(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "meshdeform_bind", kwargs, opts)
  end

  @doc """
  Add a metaball object to the scene

  ## Options

  - `:type` (`ENUM`) (values: `"BALL"`, `"CAPSULE"`, `"PLANE"`, `"ELLIPSOID"`, `"CUBE"`)
  - `:radius` (`FLOAT`)
  - `:enter_editmode` (`BOOLEAN`) — Enter edit mode when adding this object
  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  """
  @spec metaball_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def metaball_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "metaball_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.metaball_add` to an `Impeller.Transaction`.
  """
  @spec tx_metaball_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_metaball_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "metaball_add", kwargs, opts)
  end

  @doc """
  Sets the object interaction mode

  ## Options

  - `:mode` (`ENUM`) (values: `"OBJECT"`, `"EDIT"`, `"POSE"`, `"SCULPT"`, `"VERTEX_PAINT"`, `"WEIGHT_PAINT"`, `"TEXTURE_PAINT"`, `"PARTICLE_EDIT"`)
  - `:toggle` (`BOOLEAN`)
  """
  @spec mode_set(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def mode_set(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "mode_set", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.mode_set` to an `Impeller.Transaction`.
  """
  @spec tx_mode_set(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_mode_set(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "mode_set", kwargs, opts)
  end

  @doc """
  Sets the object interaction mode

  ## Options

  - `:mode` (`ENUM`) (values: `"OBJECT"`, `"EDIT"`, `"POSE"`, `"SCULPT"`, `"VERTEX_PAINT"`, `"WEIGHT_PAINT"`, `"TEXTURE_PAINT"`, `"PARTICLE_EDIT"`)
  - `:toggle` (`BOOLEAN`)
  - `:mesh_select_mode` (`ENUM`) (values: `"VERT"`, `"EDGE"`, `"FACE"`)
  """
  @spec mode_set_with_submode(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def mode_set_with_submode(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "mode_set_with_submode", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.mode_set_with_submode` to an `Impeller.Transaction`.
  """
  @spec tx_mode_set_with_submode(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_mode_set_with_submode(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "mode_set_with_submode", kwargs, opts)
  end

  @doc """
  Add a procedural operation/effect to the active object

  ## Options

  - `:type` (`ENUM`) (values: `"GREASE_PENCIL_VERTEX_WEIGHT_PROXIMITY"`, `"DATA_TRANSFER"`, `"MESH_CACHE"`, `"MESH_SEQUENCE_CACHE"`, `"NORMAL_EDIT"`, `"WEIGHTED_NORMAL"`, `"UV_PROJECT"`, `"UV_WARP"`)
  - `:use_selected_objects` (`BOOLEAN`) — Affect all selected objects instead of just the active object
  """
  @spec modifier_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def modifier_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "modifier_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.modifier_add` to an `Impeller.Transaction`.
  """
  @spec tx_modifier_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_modifier_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "modifier_add", kwargs, opts)
  end

  @doc """
  Add a procedural operation/effect to the active object

  ## Options

  - `:asset_library_type` (`ENUM`) (values: `"ALL"`, `"LOCAL"`, `"ESSENTIALS"`, `"ONLINE_ESSENTIALS"`, `"CUSTOM"`)
  - `:asset_library_identifier` (`STRING`)
  - `:relative_asset_identifier` (`STRING`)
  - `:session_uid` (`INT`) — Session UID of the data-block to use by the operator
  - `:use_selected_objects` (`BOOLEAN`) — Affect all selected objects instead of just the active object
  """
  @spec modifier_add_node_group(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def modifier_add_node_group(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "modifier_add_node_group", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.modifier_add_node_group` to an `Impeller.Transaction`.
  """
  @spec tx_modifier_add_node_group(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_modifier_add_node_group(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "modifier_add_node_group", kwargs, opts)
  end

  @doc """
  Apply modifier and remove from the stack

  ## Options

  - `:modifier` (`STRING`) — Name of the modifier to edit
  - `:report` (`BOOLEAN`) — Create a notification after the operation
  - `:merge_customdata` (`BOOLEAN`) — For mesh objects, merge UV coordinates that share a vertex to account for imprecision in some modifiers
  - `:single_user` (`BOOLEAN`) — Make the object's data single user if needed
  - `:all_keyframes` (`BOOLEAN`) — For Grease Pencil objects, apply the modifier to all the keyframes
  - `:use_selected_objects` (`BOOLEAN`) — Affect all selected objects instead of just the active object
  """
  @spec modifier_apply(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def modifier_apply(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "modifier_apply", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.modifier_apply` to an `Impeller.Transaction`.
  """
  @spec tx_modifier_apply(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_modifier_apply(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "modifier_apply", kwargs, opts)
  end

  @doc """
  Apply modifier as a new shape key and remove from the stack

  ## Options

  - `:keep_modifier` (`BOOLEAN`) — Do not remove the modifier from stack
  - `:modifier` (`STRING`) — Name of the modifier to edit
  - `:report` (`BOOLEAN`) — Create a notification after the operation
  - `:use_selected_objects` (`BOOLEAN`) — Affect all selected objects instead of just the active object
  """
  @spec modifier_apply_as_shapekey(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def modifier_apply_as_shapekey(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "modifier_apply_as_shapekey", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.modifier_apply_as_shapekey` to an `Impeller.Transaction`.
  """
  @spec tx_modifier_apply_as_shapekey(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_modifier_apply_as_shapekey(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "modifier_apply_as_shapekey", kwargs, opts)
  end

  @doc """
  Convert particles to a mesh object

  ## Options

  - `:modifier` (`STRING`) — Name of the modifier to edit
  """
  @spec modifier_convert(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def modifier_convert(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "modifier_convert", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.modifier_convert` to an `Impeller.Transaction`.
  """
  @spec tx_modifier_convert(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_modifier_convert(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "modifier_convert", kwargs, opts)
  end

  @doc """
  Duplicate modifier at the same position in the stack

  ## Options

  - `:modifier` (`STRING`) — Name of the modifier to edit
  - `:use_selected_objects` (`BOOLEAN`) — Affect all selected objects instead of just the active object
  """
  @spec modifier_copy(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def modifier_copy(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "modifier_copy", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.modifier_copy` to an `Impeller.Transaction`.
  """
  @spec tx_modifier_copy(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_modifier_copy(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "modifier_copy", kwargs, opts)
  end

  @doc """
  Copy the modifier from the active object to all selected objects

  ## Options

  - `:modifier` (`STRING`) — Name of the modifier to edit
  """
  @spec modifier_copy_to_selected(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def modifier_copy_to_selected(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "modifier_copy_to_selected", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.modifier_copy_to_selected` to an `Impeller.Transaction`.
  """
  @spec tx_modifier_copy_to_selected(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_modifier_copy_to_selected(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "modifier_copy_to_selected", kwargs, opts)
  end

  @doc """
  Move modifier down in the stack

  ## Options

  - `:modifier` (`STRING`) — Name of the modifier to edit
  """
  @spec modifier_move_down(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def modifier_move_down(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "modifier_move_down", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.modifier_move_down` to an `Impeller.Transaction`.
  """
  @spec tx_modifier_move_down(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_modifier_move_down(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "modifier_move_down", kwargs, opts)
  end

  @doc """
  Change the modifier's index in the stack so it evaluates after the set number of others

  ## Options

  - `:modifier` (`STRING`) — Name of the modifier to edit
  - `:index` (`INT`) — The index to move the modifier to
  - `:use_selected_objects` (`BOOLEAN`) — Affect all selected objects instead of just the active object
  """
  @spec modifier_move_to_index(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def modifier_move_to_index(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "modifier_move_to_index", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.modifier_move_to_index` to an `Impeller.Transaction`.
  """
  @spec tx_modifier_move_to_index(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_modifier_move_to_index(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "modifier_move_to_index", kwargs, opts)
  end

  @doc """
  Move modifier up in the stack

  ## Options

  - `:modifier` (`STRING`) — Name of the modifier to edit
  """
  @spec modifier_move_up(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def modifier_move_up(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "modifier_move_up", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.modifier_move_up` to an `Impeller.Transaction`.
  """
  @spec tx_modifier_move_up(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_modifier_move_up(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "modifier_move_up", kwargs, opts)
  end

  @doc """
  Remove a modifier from the active object

  ## Options

  - `:modifier` (`STRING`) — Name of the modifier to edit
  - `:report` (`BOOLEAN`) — Create a notification after the operation
  - `:use_selected_objects` (`BOOLEAN`) — Affect all selected objects instead of just the active object
  """
  @spec modifier_remove(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def modifier_remove(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "modifier_remove", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.modifier_remove` to an `Impeller.Transaction`.
  """
  @spec tx_modifier_remove(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_modifier_remove(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "modifier_remove", kwargs, opts)
  end

  @doc """
  Activate the modifier to use as the context

  ## Options

  - `:modifier` (`STRING`) — Name of the modifier to edit
  """
  @spec modifier_set_active(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def modifier_set_active(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "modifier_set_active", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.modifier_set_active` to an `Impeller.Transaction`.
  """
  @spec tx_modifier_set_active(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_modifier_set_active(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "modifier_set_active", kwargs, opts)
  end

  @doc """
  Clear all modifiers from the selected objects
  """
  @spec modifiers_clear(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def modifiers_clear(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "modifiers_clear", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.modifiers_clear` to an `Impeller.Transaction`.
  """
  @spec tx_modifiers_clear(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_modifiers_clear(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "modifiers_clear", kwargs, opts)
  end

  @doc """
  Copy modifiers to other selected objects
  """
  @spec modifiers_copy_to_selected(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def modifiers_copy_to_selected(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "modifiers_copy_to_selected", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.modifiers_copy_to_selected` to an `Impeller.Transaction`.
  """
  @spec tx_modifiers_copy_to_selected(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_modifiers_copy_to_selected(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "modifiers_copy_to_selected", kwargs, opts)
  end

  @doc """
  Move objects to a collection

  ## Options

  - `:collection_uid` (`INT`) — Session UID of the collection to move to
  - `:is_new` (`BOOLEAN`) — Move objects to a new collection
  - `:new_collection_name` (`STRING`) — Name of the newly added collection
  """
  @spec move_to_collection(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def move_to_collection(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "move_to_collection", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.move_to_collection` to an `Impeller.Transaction`.
  """
  @spec tx_move_to_collection(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_move_to_collection(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "move_to_collection", kwargs, opts)
  end

  @doc """
  Modify the base mesh to conform to the displaced mesh

  ## Options

  - `:modifier` (`STRING`) — Name of the modifier to edit
  - `:apply_heuristic` (`BOOLEAN`) — Whether or not the final base mesh positions will be slightly altered to account for a new subdivision modifier being added
  """
  @spec multires_base_apply(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def multires_base_apply(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "multires_base_apply", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.multires_base_apply` to an `Impeller.Transaction`.
  """
  @spec tx_multires_base_apply(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_multires_base_apply(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "multires_base_apply", kwargs, opts)
  end

  @doc """
  Pack displacements from an external file
  """
  @spec multires_external_pack(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def multires_external_pack(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "multires_external_pack", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.multires_external_pack` to an `Impeller.Transaction`.
  """
  @spec tx_multires_external_pack(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_multires_external_pack(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "multires_external_pack", kwargs, opts)
  end

  @doc """
  Save displacements to an external file

  ## Options

  - `:filepath` (`STRING`) — Path to file
  - `:hide_props_region` (`BOOLEAN`) — Collapse the region displaying the operator settings
  - `:check_existing` (`BOOLEAN`) — Check and warn on overwriting existing files
  - `:filter_blender` (`BOOLEAN`)
  - `:filter_backup` (`BOOLEAN`)
  - `:filter_image` (`BOOLEAN`)
  - `:filter_movie` (`BOOLEAN`)
  - `:filter_python` (`BOOLEAN`)
  - `:filter_font` (`BOOLEAN`)
  - `:filter_sound` (`BOOLEAN`)
  - `:filter_text` (`BOOLEAN`)
  - `:filter_archive` (`BOOLEAN`)
  - `:filter_btx` (`BOOLEAN`)
  - `:filter_alembic` (`BOOLEAN`)
  - `:filter_usd` (`BOOLEAN`)
  - `:filter_obj` (`BOOLEAN`)
  - `:filter_volume` (`BOOLEAN`)
  - `:filter_folder` (`BOOLEAN`)
  - `:filter_blenlib` (`BOOLEAN`)
  - `:filemode` (`INT`) — The setting for the file browser mode to load a .blend file, a library or a special file
  - `:relative_path` (`BOOLEAN`) — Select the file relative to the blend file
  - `:display_type` (`ENUM`) (values: `"DEFAULT"`, `"LIST_VERTICAL"`, `"LIST_HORIZONTAL"`, `"THUMBNAIL"`)
  - `:sort_method` (`ENUM`)
  - `:modifier` (`STRING`) — Name of the modifier to edit
  """
  @spec multires_external_save(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def multires_external_save(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "multires_external_save", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.multires_external_save` to an `Impeller.Transaction`.
  """
  @spec tx_multires_external_save(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_multires_external_save(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "multires_external_save", kwargs, opts)
  end

  @doc """
  Deletes the higher resolution mesh, potential loss of detail

  ## Options

  - `:modifier` (`STRING`) — Name of the modifier to edit
  """
  @spec multires_higher_levels_delete(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def multires_higher_levels_delete(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "multires_higher_levels_delete", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.multires_higher_levels_delete` to an `Impeller.Transaction`.
  """
  @spec tx_multires_higher_levels_delete(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_multires_higher_levels_delete(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "multires_higher_levels_delete", kwargs, opts)
  end

  @doc """
  Rebuilds all possible subdivisions levels to generate a lower resolution base mesh

  ## Options

  - `:modifier` (`STRING`) — Name of the modifier to edit
  """
  @spec multires_rebuild_subdiv(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def multires_rebuild_subdiv(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "multires_rebuild_subdiv", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.multires_rebuild_subdiv` to an `Impeller.Transaction`.
  """
  @spec tx_multires_rebuild_subdiv(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_multires_rebuild_subdiv(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "multires_rebuild_subdiv", kwargs, opts)
  end

  @doc """
  Copy vertex coordinates from other object

  ## Options

  - `:modifier` (`STRING`) — Name of the modifier to edit
  """
  @spec multires_reshape(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def multires_reshape(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "multires_reshape", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.multires_reshape` to an `Impeller.Transaction`.
  """
  @spec tx_multires_reshape(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_multires_reshape(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "multires_reshape", kwargs, opts)
  end

  @doc """
  Add a new level of subdivision

  ## Options

  - `:modifier` (`STRING`) — Name of the modifier to edit
  - `:mode` (`ENUM`) — How the mesh is going to be subdivided to create a new level (values: `"CATMULL_CLARK"`, `"SIMPLE"`, `"LINEAR"`)
  """
  @spec multires_subdivide(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def multires_subdivide(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "multires_subdivide", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.multires_subdivide` to an `Impeller.Transaction`.
  """
  @spec tx_multires_subdivide(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_multires_subdivide(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "multires_subdivide", kwargs, opts)
  end

  @doc """
  Rebuild a lower subdivision level of the current base mesh

  ## Options

  - `:modifier` (`STRING`) — Name of the modifier to edit
  """
  @spec multires_unsubdivide(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def multires_unsubdivide(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "multires_unsubdivide", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.multires_unsubdivide` to an `Impeller.Transaction`.
  """
  @spec tx_multires_unsubdivide(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_multires_unsubdivide(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "multires_unsubdivide", kwargs, opts)
  end

  @doc """
  Bake an image sequence of ocean data

  ## Options

  - `:modifier` (`STRING`) — Name of the modifier to edit
  - `:free` (`BOOLEAN`) — Free the bake, rather than generating it
  """
  @spec ocean_bake(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def ocean_bake(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "ocean_bake", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.ocean_bake` to an `Impeller.Transaction`.
  """
  @spec tx_ocean_bake(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_ocean_bake(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "ocean_bake", kwargs, opts)
  end

  @doc """
  Clear the object's origin
  """
  @spec origin_clear(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def origin_clear(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "origin_clear", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.origin_clear` to an `Impeller.Transaction`.
  """
  @spec tx_origin_clear(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_origin_clear(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "origin_clear", kwargs, opts)
  end

  @doc """
  Set the object's origin, by either moving the data, or set to center of data, or use 3D cursor

  ## Options

  - `:type` (`ENUM`) (values: `"GEOMETRY_ORIGIN"`, `"ORIGIN_GEOMETRY"`, `"ORIGIN_CURSOR"`, `"ORIGIN_CENTER_OF_MASS"`, `"ORIGIN_CENTER_OF_VOLUME"`)
  - `:center` (`ENUM`) (values: `"MEDIAN"`, `"BOUNDS"`)
  """
  @spec origin_set(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def origin_set(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "origin_set", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.origin_set` to an `Impeller.Transaction`.
  """
  @spec tx_origin_set(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_origin_set(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "origin_set", kwargs, opts)
  end

  @doc """
  Clear the object's parenting

  ## Options

  - `:type` (`ENUM`) (values: `"CLEAR"`, `"CLEAR_KEEP_TRANSFORM"`, `"CLEAR_INVERSE"`)
  """
  @spec parent_clear(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def parent_clear(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "parent_clear", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.parent_clear` to an `Impeller.Transaction`.
  """
  @spec tx_parent_clear(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_parent_clear(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "parent_clear", kwargs, opts)
  end

  @doc """
  Apply the object's parent inverse to its data
  """
  @spec parent_inverse_apply(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def parent_inverse_apply(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "parent_inverse_apply", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.parent_inverse_apply` to an `Impeller.Transaction`.
  """
  @spec tx_parent_inverse_apply(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_parent_inverse_apply(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "parent_inverse_apply", kwargs, opts)
  end

  @doc """
  Set the object's parenting without setting the inverse parent correction

  ## Options

  - `:keep_transform` (`BOOLEAN`) — Preserve the world transform throughout parenting
  """
  @spec parent_no_inverse_set(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def parent_no_inverse_set(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "parent_no_inverse_set", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.parent_no_inverse_set` to an `Impeller.Transaction`.
  """
  @spec tx_parent_no_inverse_set(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_parent_no_inverse_set(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "parent_no_inverse_set", kwargs, opts)
  end

  @doc """
  Set the object's parenting

  ## Options

  - `:type` (`ENUM`) (values: `"OBJECT"`, `"ARMATURE"`, `"ARMATURE_NAME"`, `"ARMATURE_AUTO"`, `"ARMATURE_ENVELOPE"`, `"BONE"`, `"BONE_RELATIVE"`, `"CURVE"`)
  - `:xmirror` (`BOOLEAN`) — Apply weights symmetrically along X axis, for Envelope/Automatic vertex groups creation
  - `:keep_transform` (`BOOLEAN`) — Apply transformation before parenting
  """
  @spec parent_set(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def parent_set(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "parent_set", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.parent_set` to an `Impeller.Transaction`.
  """
  @spec tx_parent_set(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_parent_set(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "parent_set", kwargs, opts)
  end

  @doc """
  Add a particle system
  """
  @spec particle_system_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def particle_system_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "particle_system_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.particle_system_add` to an `Impeller.Transaction`.
  """
  @spec tx_particle_system_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_particle_system_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "particle_system_add", kwargs, opts)
  end

  @doc """
  Remove the selected particle system
  """
  @spec particle_system_remove(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def particle_system_remove(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "particle_system_remove", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.particle_system_remove` to an `Impeller.Transaction`.
  """
  @spec tx_particle_system_remove(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_particle_system_remove(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "particle_system_remove", kwargs, opts)
  end

  @doc """
  Pastes the matrix from the clipboard to the currently active pose bone or object. Uses world-space matrices

  ## Options

  - `:method` (`ENUM`) — Update the current transform, selected keyframes, or even create new keys (values: `"CURRENT"`, `"EXISTING_KEYS"`, `"BAKE"`)
  - `:bake_step` (`INT`) — Only used for baking. Step=1 creates a key on every frame, step=2 bakes on 2s, etc
  - `:use_mirror` (`BOOLEAN`) — When pasting, mirror the transform relative to a specific object or bone
  - `:mirror_axis_loc` (`ENUM`) — Coordinate axis used to mirror the location part of the transform (values: `"x"`, `"y"`, `"z"`)
  - `:mirror_axis_rot` (`ENUM`) — Coordinate axis used to mirror the rotation part of the transform (values: `"x"`, `"y"`, `"z"`)
  - `:use_relative` (`BOOLEAN`) — When pasting, assume the pasted matrix is relative to another object (set in the user interface)
  """
  @spec paste_transform(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def paste_transform(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "paste_transform", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.paste_transform` to an `Impeller.Transaction`.
  """
  @spec tx_paste_transform(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_paste_transform(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "paste_transform", kwargs, opts)
  end

  @doc """
  Generate motion paths for the selected objects

  ## Options

  - `:display_type` (`ENUM`) (values: `"CURRENT_FRAME"`, `"RANGE"`)
  - `:range` (`ENUM`) (values: `"KEYS_ALL"`, `"KEYS_SELECTED"`, `"SCENE"`, `"MANUAL"`)
  """
  @spec paths_calculate(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def paths_calculate(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "paths_calculate", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.paths_calculate` to an `Impeller.Transaction`.
  """
  @spec tx_paths_calculate(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_paths_calculate(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "paths_calculate", kwargs, opts)
  end

  @doc """
  (undocumented operator)

  ## Options

  - `:only_selected` (`BOOLEAN`) — Only clear motion paths of selected objects
  """
  @spec paths_clear(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def paths_clear(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "paths_clear", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.paths_clear` to an `Impeller.Transaction`.
  """
  @spec tx_paths_clear(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_paths_clear(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "paths_clear", kwargs, opts)
  end

  @doc """
  Recalculate motion paths for selected objects
  """
  @spec paths_update(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def paths_update(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "paths_update", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.paths_update` to an `Impeller.Transaction`.
  """
  @spec tx_paths_update(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_paths_update(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "paths_update", kwargs, opts)
  end

  @doc """
  Recalculate all visible motion paths for objects and poses
  """
  @spec paths_update_visible(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def paths_update_visible(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "paths_update_visible", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.paths_update_visible` to an `Impeller.Transaction`.
  """
  @spec tx_paths_update_visible(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_paths_update_visible(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "paths_update_visible", kwargs, opts)
  end

  @doc """
  Add a point cloud object to the scene

  ## Options

  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  """
  @spec pointcloud_random_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def pointcloud_random_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "pointcloud_random_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.pointcloud_random_add` to an `Impeller.Transaction`.
  """
  @spec tx_pointcloud_random_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_pointcloud_random_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "pointcloud_random_add", kwargs, opts)
  end

  @doc """
  Enable or disable posing/selecting bones
  """
  @spec posemode_toggle(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def posemode_toggle(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "posemode_toggle", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.posemode_toggle` to an `Impeller.Transaction`.
  """
  @spec tx_posemode_toggle(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_posemode_toggle(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "posemode_toggle", kwargs, opts)
  end

  @doc """
  Create a new quad based mesh using the surface data of the current mesh. All data layers will be lost

  ## Options

  - `:use_mesh_symmetry` (`BOOLEAN`) — Generates a symmetrical mesh using the mesh symmetry configuration
  - `:use_preserve_sharp` (`BOOLEAN`) — Try to preserve sharp features on the mesh
  - `:use_preserve_boundary` (`BOOLEAN`) — Try to preserve mesh boundary on the mesh
  - `:preserve_attributes` (`BOOLEAN`) — Reproject attributes onto the new mesh
  - `:smooth_normals` (`BOOLEAN`) — Set the output mesh normals to smooth
  - `:mode` (`ENUM`) — How to specify the amount of detail for the new mesh (values: `"RATIO"`, `"EDGE"`, `"FACES"`)
  - `:target_ratio` (`FLOAT`) — Relative number of faces compared to the current mesh
  - `:target_edge_length` (`FLOAT`) — Target edge length in the new mesh
  - `:target_faces` (`INT`) — Approximate number of faces (quads) in the new mesh
  - `:mesh_area` (`FLOAT`) — This property is only used to cache the object area for later calculations
  - `:seed` (`INT`) — Random seed to use with the solver. Different seeds will cause the remesher to come up with different quad layouts on the mesh
  """
  @spec quadriflow_remesh(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def quadriflow_remesh(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "quadriflow_remesh", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.quadriflow_remesh` to an `Impeller.Transaction`.
  """
  @spec tx_quadriflow_remesh(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_quadriflow_remesh(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "quadriflow_remesh", kwargs, opts)
  end

  @doc """
  Make selected objects explode

  ## Options

  - `:style` (`ENUM`) (values: `"EXPLODE"`, `"BLEND"`)
  - `:amount` (`INT`)
  - `:frame_duration` (`INT`)
  - `:frame_start` (`INT`)
  - `:frame_end` (`INT`)
  - `:velocity` (`FLOAT`)
  - `:fade` (`BOOLEAN`) — Fade the pieces over time
  """
  @spec quick_explode(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def quick_explode(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "quick_explode", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.quick_explode` to an `Impeller.Transaction`.
  """
  @spec tx_quick_explode(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_quick_explode(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "quick_explode", kwargs, opts)
  end

  @doc """
  Add a fur setup to the selected objects

  ## Options

  - `:density` (`ENUM`) (values: `"LOW"`, `"MEDIUM"`, `"HIGH"`)
  - `:length` (`FLOAT`)
  - `:radius` (`FLOAT`)
  - `:view_percentage` (`FLOAT`)
  - `:apply_hair_guides` (`BOOLEAN`)
  - `:use_noise` (`BOOLEAN`)
  - `:use_frizz` (`BOOLEAN`)
  """
  @spec quick_fur(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def quick_fur(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "quick_fur", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.quick_fur` to an `Impeller.Transaction`.
  """
  @spec tx_quick_fur(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_quick_fur(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "quick_fur", kwargs, opts)
  end

  @doc """
  Make selected objects liquid

  ## Options

  - `:show_flows` (`BOOLEAN`) — Keep the liquid objects visible during rendering
  """
  @spec quick_liquid(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def quick_liquid(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "quick_liquid", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.quick_liquid` to an `Impeller.Transaction`.
  """
  @spec tx_quick_liquid(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_quick_liquid(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "quick_liquid", kwargs, opts)
  end

  @doc """
  Use selected objects as smoke emitters

  ## Options

  - `:style` (`ENUM`) (values: `"SMOKE"`, `"FIRE"`, `"BOTH"`)
  - `:show_flows` (`BOOLEAN`) — Keep the smoke objects visible during rendering
  """
  @spec quick_smoke(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def quick_smoke(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "quick_smoke", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.quick_smoke` to an `Impeller.Transaction`.
  """
  @spec tx_quick_smoke(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_quick_smoke(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "quick_smoke", kwargs, opts)
  end

  @doc """
  Randomize objects location, rotation, and scale

  ## Options

  - `:random_seed` (`INT`) — Seed value for the random generator
  - `:use_delta` (`BOOLEAN`) — Randomize delta transform values instead of regular transform
  - `:use_loc` (`BOOLEAN`) — Randomize the location values
  - `:loc` (`FLOAT`) — Maximum distance the objects can spread over each axis
  - `:use_rot` (`BOOLEAN`) — Randomize the rotation values
  - `:rot` (`FLOAT`) — Maximum rotation over each axis
  - `:use_scale` (`BOOLEAN`) — Randomize the scale values
  - `:scale_even` (`BOOLEAN`) — Use the same scale value for all axis
  - `:scale` (`FLOAT`) — Maximum scale randomization over each axis
  """
  @spec randomize_transform(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def randomize_transform(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "randomize_transform", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.randomize_transform` to an `Impeller.Transaction`.
  """
  @spec tx_randomize_transform(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_randomize_transform(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "randomize_transform", kwargs, opts)
  end

  @doc """
  Reset the selected local overrides to their linked references values
  """
  @spec reset_override_library(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def reset_override_library(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "reset_override_library", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.reset_override_library` to an `Impeller.Transaction`.
  """
  @spec tx_reset_override_library(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_reset_override_library(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "reset_override_library", kwargs, opts)
  end

  @doc """
  Clear the object's rotation

  ## Options

  - `:clear_delta` (`BOOLEAN`) — Clear delta rotation in addition to clearing the normal rotation transform
  """
  @spec rotation_clear(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def rotation_clear(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "rotation_clear", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.rotation_clear` to an `Impeller.Transaction`.
  """
  @spec tx_rotation_clear(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_rotation_clear(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "rotation_clear", kwargs, opts)
  end

  @doc """
  Clear the object's scale

  ## Options

  - `:clear_delta` (`BOOLEAN`) — Clear delta scale in addition to clearing the normal scale transform
  """
  @spec scale_clear(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def scale_clear(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "scale_clear", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.scale_clear` to an `Impeller.Transaction`.
  """
  @spec tx_scale_clear(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_scale_clear(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "scale_clear", kwargs, opts)
  end

  @doc """
  Change selection of all visible objects in scene

  ## Options

  - `:action` (`ENUM`) — Selection action to execute (values: `"TOGGLE"`, `"SELECT"`, `"DESELECT"`, `"INVERT"`)
  """
  @spec select_all(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_all(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "select_all", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.select_all` to an `Impeller.Transaction`.
  """
  @spec tx_select_all(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_all(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "select_all", kwargs, opts)
  end

  @doc """
  Select all visible objects that are of a type

  ## Options

  - `:extend` (`BOOLEAN`) — Extend selection instead of deselecting everything first
  - `:type` (`ENUM`) (values: `"MESH"`, `"CURVE"`, `"SURFACE"`, `"META"`, `"FONT"`, `"CURVES"`, `"POINTCLOUD"`, `"VOLUME"`)
  """
  @spec select_by_type(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_by_type(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "select_by_type", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.select_by_type` to an `Impeller.Transaction`.
  """
  @spec tx_select_by_type(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_by_type(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "select_by_type", kwargs, opts)
  end

  @doc """
  Select the active camera

  ## Options

  - `:extend` (`BOOLEAN`) — Extend the selection
  """
  @spec select_camera(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_camera(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "select_camera", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.select_camera` to an `Impeller.Transaction`.
  """
  @spec tx_select_camera(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_camera(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "select_camera", kwargs, opts)
  end

  @doc """
  Select all visible objects grouped by various properties

  ## Options

  - `:extend` (`BOOLEAN`) — Extend selection instead of deselecting everything first
  - `:type` (`ENUM`) (values: `"CHILDREN_RECURSIVE"`, `"CHILDREN"`, `"PARENT"`, `"SIBLINGS"`, `"TYPE"`, `"COLLECTION"`, `"HOOK"`, `"PASS"`)
  """
  @spec select_grouped(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_grouped(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "select_grouped", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.select_grouped` to an `Impeller.Transaction`.
  """
  @spec tx_select_grouped(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_grouped(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "select_grouped", kwargs, opts)
  end

  @doc """
  Select object relative to the active object's position in the hierarchy

  ## Options

  - `:direction` (`ENUM`) — Direction to select in the hierarchy (values: `"PARENT"`, `"CHILD"`)
  - `:extend` (`BOOLEAN`) — Extend the existing selection
  """
  @spec select_hierarchy(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_hierarchy(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "select_hierarchy", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.select_hierarchy` to an `Impeller.Transaction`.
  """
  @spec tx_select_hierarchy(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_hierarchy(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "select_hierarchy", kwargs, opts)
  end

  @doc """
  Deselect objects at the boundaries of parent/child relationships
  """
  @spec select_less(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_less(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "select_less", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.select_less` to an `Impeller.Transaction`.
  """
  @spec tx_select_less(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_less(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "select_less", kwargs, opts)
  end

  @doc """
  Select all visible objects that are linked

  ## Options

  - `:extend` (`BOOLEAN`) — Extend selection instead of deselecting everything first
  - `:type` (`ENUM`) (values: `"OBDATA"`, `"MATERIAL"`, `"DUPGROUP"`, `"PARTICLE"`, `"LIBRARY"`, `"LIBRARY_OBDATA"`)
  """
  @spec select_linked(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_linked(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "select_linked", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.select_linked` to an `Impeller.Transaction`.
  """
  @spec tx_select_linked(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_linked(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "select_linked", kwargs, opts)
  end

  @doc """
  Select the mirror objects of the selected object e.g. "L.sword" and "R.sword"

  ## Options

  - `:extend` (`BOOLEAN`) — Extend selection instead of deselecting everything first
  """
  @spec select_mirror(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_mirror(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "select_mirror", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.select_mirror` to an `Impeller.Transaction`.
  """
  @spec tx_select_mirror(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_mirror(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "select_mirror", kwargs, opts)
  end

  @doc """
  Select connected parent/child objects
  """
  @spec select_more(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_more(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "select_more", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.select_more` to an `Impeller.Transaction`.
  """
  @spec tx_select_more(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_more(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "select_more", kwargs, opts)
  end

  @doc """
  Select objects matching a naming pattern

  ## Options

  - `:pattern` (`STRING`) — Name filter using '*', '?' and '[abc]' unix style wildcards
  - `:case_sensitive` (`BOOLEAN`) — Do a case sensitive compare
  - `:extend` (`BOOLEAN`) — Extend the existing selection
  """
  @spec select_pattern(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_pattern(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "select_pattern", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.select_pattern` to an `Impeller.Transaction`.
  """
  @spec tx_select_pattern(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_pattern(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "select_pattern", kwargs, opts)
  end

  @doc """
  Select or deselect random visible objects

  ## Options

  - `:ratio` (`FLOAT`) — Portion of items to select randomly
  - `:seed` (`INT`) — Seed for the random number generator
  - `:action` (`ENUM`) — Selection action to execute (values: `"SELECT"`, `"DESELECT"`)
  """
  @spec select_random(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_random(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "select_random", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.select_random` to an `Impeller.Transaction`.
  """
  @spec tx_select_random(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_random(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "select_random", kwargs, opts)
  end

  @doc """
  Select object in the same collection

  ## Options

  - `:collection` (`STRING`) — Name of the collection to select
  """
  @spec select_same_collection(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_same_collection(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "select_same_collection", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.select_same_collection` to an `Impeller.Transaction`.
  """
  @spec tx_select_same_collection(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_select_same_collection(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "select_same_collection", kwargs, opts)
  end

  @doc """
  Add modifier to automatically set the sharpness of mesh edges based on the angle between the neighboring faces

  ## Options

  - `:use_auto_smooth` (`BOOLEAN`) — Add modifier to set edge sharpness automatically
  - `:angle` (`FLOAT`) — Maximum angle between face normals that will be considered as smooth
  """
  @spec shade_auto_smooth(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def shade_auto_smooth(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "shade_auto_smooth", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.shade_auto_smooth` to an `Impeller.Transaction`.
  """
  @spec tx_shade_auto_smooth(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_shade_auto_smooth(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "shade_auto_smooth", kwargs, opts)
  end

  @doc """
  Render and display faces uniform, using face normals

  ## Options

  - `:keep_sharp_edges` (`BOOLEAN`) — Don't remove sharp edges, which are redundant with faces shaded smooth
  """
  @spec shade_flat(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def shade_flat(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "shade_flat", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.shade_flat` to an `Impeller.Transaction`.
  """
  @spec tx_shade_flat(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_shade_flat(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "shade_flat", kwargs, opts)
  end

  @doc """
  Render and display faces smooth, using interpolated vertex normals

  ## Options

  - `:keep_sharp_edges` (`BOOLEAN`) — Don't remove sharp edges. Tagged edges will remain sharp
  """
  @spec shade_smooth(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def shade_smooth(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "shade_smooth", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.shade_smooth` to an `Impeller.Transaction`.
  """
  @spec tx_shade_smooth(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_shade_smooth(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "shade_smooth", kwargs, opts)
  end

  @doc """
  Set the sharpness of mesh edges based on the angle between the neighboring faces

  ## Options

  - `:angle` (`FLOAT`) — Maximum angle between face normals that will be considered as smooth
  - `:keep_sharp_edges` (`BOOLEAN`) — Only add sharp edges instead of clearing existing tags first
  """
  @spec shade_smooth_by_angle(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def shade_smooth_by_angle(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "shade_smooth_by_angle", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.shade_smooth_by_angle` to an `Impeller.Transaction`.
  """
  @spec tx_shade_smooth_by_angle(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_shade_smooth_by_angle(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "shade_smooth_by_angle", kwargs, opts)
  end

  @doc """
  Add a visual effect to the active object

  ## Options

  - `:type` (`ENUM`) (values: `"FX_BLUR"`, `"FX_COLORIZE"`, `"FX_FLIP"`, `"FX_GLOW"`, `"FX_PIXEL"`, `"FX_RIM"`, `"FX_SHADOW"`, `"FX_SWIRL"`)
  """
  @spec shaderfx_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def shaderfx_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "shaderfx_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.shaderfx_add` to an `Impeller.Transaction`.
  """
  @spec tx_shaderfx_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_shaderfx_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "shaderfx_add", kwargs, opts)
  end

  @doc """
  Duplicate effect at the same position in the stack

  ## Options

  - `:shaderfx` (`STRING`) — Name of the shaderfx to edit
  """
  @spec shaderfx_copy(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def shaderfx_copy(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "shaderfx_copy", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.shaderfx_copy` to an `Impeller.Transaction`.
  """
  @spec tx_shaderfx_copy(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_shaderfx_copy(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "shaderfx_copy", kwargs, opts)
  end

  @doc """
  Move effect down in the stack

  ## Options

  - `:shaderfx` (`STRING`) — Name of the shaderfx to edit
  """
  @spec shaderfx_move_down(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def shaderfx_move_down(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "shaderfx_move_down", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.shaderfx_move_down` to an `Impeller.Transaction`.
  """
  @spec tx_shaderfx_move_down(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_shaderfx_move_down(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "shaderfx_move_down", kwargs, opts)
  end

  @doc """
  Change the effect's position in the list so it evaluates after the set number of others

  ## Options

  - `:shaderfx` (`STRING`) — Name of the shaderfx to edit
  - `:index` (`INT`) — The index to move the effect to
  """
  @spec shaderfx_move_to_index(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def shaderfx_move_to_index(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "shaderfx_move_to_index", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.shaderfx_move_to_index` to an `Impeller.Transaction`.
  """
  @spec tx_shaderfx_move_to_index(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_shaderfx_move_to_index(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "shaderfx_move_to_index", kwargs, opts)
  end

  @doc """
  Move effect up in the stack

  ## Options

  - `:shaderfx` (`STRING`) — Name of the shaderfx to edit
  """
  @spec shaderfx_move_up(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def shaderfx_move_up(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "shaderfx_move_up", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.shaderfx_move_up` to an `Impeller.Transaction`.
  """
  @spec tx_shaderfx_move_up(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_shaderfx_move_up(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "shaderfx_move_up", kwargs, opts)
  end

  @doc """
  Remove a effect from the active Grease Pencil object

  ## Options

  - `:shaderfx` (`STRING`) — Name of the shaderfx to edit
  - `:report` (`BOOLEAN`) — Create a notification after the operation
  """
  @spec shaderfx_remove(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def shaderfx_remove(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "shaderfx_remove", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.shaderfx_remove` to an `Impeller.Transaction`.
  """
  @spec tx_shaderfx_remove(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_shaderfx_remove(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "shaderfx_remove", kwargs, opts)
  end

  @doc """
  Add shape key to the object

  ## Options

  - `:from_mix` (`BOOLEAN`) — Create the new shape key from the existing mix of keys
  """
  @spec shape_key_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def shape_key_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "shape_key_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.shape_key_add` to an `Impeller.Transaction`.
  """
  @spec tx_shape_key_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_shape_key_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "shape_key_add", kwargs, opts)
  end

  @doc """
  Apply deformations of selected shape keys to the basis key, removing them
  """
  @spec shape_key_apply_to_basis(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def shape_key_apply_to_basis(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "shape_key_apply_to_basis", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.shape_key_apply_to_basis` to an `Impeller.Transaction`.
  """
  @spec tx_shape_key_apply_to_basis(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_shape_key_apply_to_basis(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "shape_key_apply_to_basis", kwargs, opts)
  end

  @doc """
  Reset the weights of all shape keys to 0 or to the closest value respecting the limits
  """
  @spec shape_key_clear(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def shape_key_clear(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "shape_key_clear", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.shape_key_clear` to an `Impeller.Transaction`.
  """
  @spec tx_shape_key_clear(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_shape_key_clear(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "shape_key_clear", kwargs, opts)
  end

  @doc """
  Duplicate the active shape key
  """
  @spec shape_key_copy(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def shape_key_copy(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "shape_key_copy", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.shape_key_copy` to an `Impeller.Transaction`.
  """
  @spec tx_shape_key_copy(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_shape_key_copy(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "shape_key_copy", kwargs, opts)
  end

  @doc """
  Change the lock state of all shape keys of active object

  ## Options

  - `:action` (`ENUM`) — Lock action to execute on vertex groups (values: `"LOCK"`, `"UNLOCK"`)
  """
  @spec shape_key_lock(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def shape_key_lock(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "shape_key_lock", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.shape_key_lock` to an `Impeller.Transaction`.
  """
  @spec tx_shape_key_lock(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_shape_key_lock(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "shape_key_lock", kwargs, opts)
  end

  @doc """
  Make this shape key the new basis key, effectively applying it to the mesh. Note that this applies the shape key at its 100% value
  """
  @spec shape_key_make_basis(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def shape_key_make_basis(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "shape_key_make_basis", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.shape_key_make_basis` to an `Impeller.Transaction`.
  """
  @spec tx_shape_key_make_basis(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_shape_key_make_basis(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "shape_key_make_basis", kwargs, opts)
  end

  @doc """
  Mirror the current shape key along the local X axis

  ## Options

  - `:use_topology` (`BOOLEAN`) — Use topology based mirroring (for when both sides of mesh have matching, unique topology)
  """
  @spec shape_key_mirror(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def shape_key_mirror(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "shape_key_mirror", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.shape_key_mirror` to an `Impeller.Transaction`.
  """
  @spec tx_shape_key_mirror(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_shape_key_mirror(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "shape_key_mirror", kwargs, opts)
  end

  @doc """
  Move selected shape keys up/down in the list

  ## Options

  - `:type` (`ENUM`) (values: `"TOP"`, `"UP"`, `"DOWN"`, `"BOTTOM"`)
  """
  @spec shape_key_move(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def shape_key_move(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "shape_key_move", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.shape_key_move` to an `Impeller.Transaction`.
  """
  @spec tx_shape_key_move(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_shape_key_move(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "shape_key_move", kwargs, opts)
  end

  @doc """
  Remove shape key from the object

  ## Options

  - `:all` (`BOOLEAN`) — Remove all shape keys
  - `:apply_mix` (`BOOLEAN`) — Apply current mix of shape keys to the geometry before removing them
  """
  @spec shape_key_remove(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def shape_key_remove(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "shape_key_remove", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.shape_key_remove` to an `Impeller.Transaction`.
  """
  @spec tx_shape_key_remove(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_shape_key_remove(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "shape_key_remove", kwargs, opts)
  end

  @doc """
  Resets the timing for absolute shape keys
  """
  @spec shape_key_retime(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def shape_key_retime(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "shape_key_retime", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.shape_key_retime` to an `Impeller.Transaction`.
  """
  @spec tx_shape_key_retime(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_shape_key_retime(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "shape_key_retime", kwargs, opts)
  end

  @doc """
  Copy the active shape key of another selected object to this one

  ## Options

  - `:mode` (`ENUM`) — Relative shape positions to the new shape method (values: `"OFFSET"`, `"RELATIVE_FACE"`, `"RELATIVE_EDGE"`)
  - `:use_clamp` (`BOOLEAN`) — Clamp the transformation to the distance each vertex moves in the original shape
  """
  @spec shape_key_transfer(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def shape_key_transfer(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "shape_key_transfer", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.shape_key_transfer` to an `Impeller.Transaction`.
  """
  @spec tx_shape_key_transfer(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_shape_key_transfer(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "shape_key_transfer", kwargs, opts)
  end

  @doc """
  Bake simulations in geometry nodes modifiers

  ## Options

  - `:selected` (`BOOLEAN`) — Bake cache on all selected objects
  """
  @spec simulation_nodes_cache_bake(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def simulation_nodes_cache_bake(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "simulation_nodes_cache_bake", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.simulation_nodes_cache_bake` to an `Impeller.Transaction`.
  """
  @spec tx_simulation_nodes_cache_bake(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_simulation_nodes_cache_bake(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "simulation_nodes_cache_bake", kwargs, opts)
  end

  @doc """
  Calculate simulations in geometry nodes modifiers from the start to current frame

  ## Options

  - `:selected` (`BOOLEAN`) — Calculate all selected objects instead of just the active object
  """
  @spec simulation_nodes_cache_calculate_to_frame(
          GenServer.server(),
          keyword() | map(),
          keyword()
        ) :: {:ok, MapSet.t()} | {:error, Error.t()}
  def simulation_nodes_cache_calculate_to_frame(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "simulation_nodes_cache_calculate_to_frame", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.simulation_nodes_cache_calculate_to_frame` to an `Impeller.Transaction`.
  """
  @spec tx_simulation_nodes_cache_calculate_to_frame(
          Transaction.t(),
          keyword() | map(),
          keyword()
        ) :: Transaction.t()
  def tx_simulation_nodes_cache_calculate_to_frame(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "simulation_nodes_cache_calculate_to_frame", kwargs, opts)
  end

  @doc """
  Delete cached/baked simulations in geometry nodes modifiers

  ## Options

  - `:selected` (`BOOLEAN`) — Delete cache on all selected objects
  """
  @spec simulation_nodes_cache_delete(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def simulation_nodes_cache_delete(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "simulation_nodes_cache_delete", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.simulation_nodes_cache_delete` to an `Impeller.Transaction`.
  """
  @spec tx_simulation_nodes_cache_delete(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_simulation_nodes_cache_delete(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "simulation_nodes_cache_delete", kwargs, opts)
  end

  @doc """
  Create an armature that parallels the skin layout

  ## Options

  - `:modifier` (`STRING`) — Name of the modifier to edit
  """
  @spec skin_armature_create(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def skin_armature_create(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "skin_armature_create", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.skin_armature_create` to an `Impeller.Transaction`.
  """
  @spec tx_skin_armature_create(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_skin_armature_create(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "skin_armature_create", kwargs, opts)
  end

  @doc """
  Mark/clear selected vertices as loose

  ## Options

  - `:action` (`ENUM`) (values: `"MARK"`, `"CLEAR"`)
  """
  @spec skin_loose_mark_clear(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def skin_loose_mark_clear(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "skin_loose_mark_clear", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.skin_loose_mark_clear` to an `Impeller.Transaction`.
  """
  @spec tx_skin_loose_mark_clear(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_skin_loose_mark_clear(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "skin_loose_mark_clear", kwargs, opts)
  end

  @doc """
  Make skin radii of selected vertices equal on each axis
  """
  @spec skin_radii_equalize(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def skin_radii_equalize(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "skin_radii_equalize", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.skin_radii_equalize` to an `Impeller.Transaction`.
  """
  @spec tx_skin_radii_equalize(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_skin_radii_equalize(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "skin_radii_equalize", kwargs, opts)
  end

  @doc """
  Mark selected vertices as roots
  """
  @spec skin_root_mark(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def skin_root_mark(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "skin_root_mark", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.skin_root_mark` to an `Impeller.Transaction`.
  """
  @spec tx_skin_root_mark(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_skin_root_mark(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "skin_root_mark", kwargs, opts)
  end

  @doc """
  Add a speaker object to the scene

  ## Options

  - `:enter_editmode` (`BOOLEAN`) — Enter edit mode when adding this object
  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  """
  @spec speaker_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def speaker_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "speaker_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.speaker_add` to an `Impeller.Transaction`.
  """
  @spec tx_speaker_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_speaker_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "speaker_add", kwargs, opts)
  end

  @doc """
  Sets a Subdivision Surface level (1 to 5)

  ## Options

  - `:level` (`INT`)
  - `:relative` (`BOOLEAN`) — Apply the subdivision surface level as an offset relative to the current level
  - `:ensure_modifier` (`BOOLEAN`) — Create the corresponding modifier if it does not exist
  """
  @spec subdivision_set(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def subdivision_set(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "subdivision_set", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.subdivision_set` to an `Impeller.Transaction`.
  """
  @spec tx_subdivision_set(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_subdivision_set(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "subdivision_set", kwargs, opts)
  end

  @doc """
  Bind mesh to target in surface deform modifier

  ## Options

  - `:modifier` (`STRING`) — Name of the modifier to edit
  """
  @spec surfacedeform_bind(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def surfacedeform_bind(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "surfacedeform_bind", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.surfacedeform_bind` to an `Impeller.Transaction`.
  """
  @spec tx_surfacedeform_bind(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_surfacedeform_bind(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "surfacedeform_bind", kwargs, opts)
  end

  @doc """
  Add a text object to the scene

  ## Options

  - `:radius` (`FLOAT`)
  - `:enter_editmode` (`BOOLEAN`) — Enter edit mode when adding this object
  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  """
  @spec text_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def text_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "text_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.text_add` to an `Impeller.Transaction`.
  """
  @spec tx_text_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_text_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "text_add", kwargs, opts)
  end

  @doc """
  Clear tracking constraint or flag from object

  ## Options

  - `:type` (`ENUM`) (values: `"CLEAR"`, `"CLEAR_KEEP_TRANSFORM"`)
  """
  @spec track_clear(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def track_clear(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "track_clear", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.track_clear` to an `Impeller.Transaction`.
  """
  @spec tx_track_clear(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_track_clear(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "track_clear", kwargs, opts)
  end

  @doc """
  Make the object track another object, using various methods/constraints

  ## Options

  - `:type` (`ENUM`) (values: `"DAMPTRACK"`, `"TRACKTO"`, `"LOCKTRACK"`)
  """
  @spec track_set(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def track_set(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "track_set", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.track_set` to an `Impeller.Transaction`.
  """
  @spec tx_track_set(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_track_set(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "track_set", kwargs, opts)
  end

  @doc """
  Switches the active object and assigns the same mode to a new one under the mouse cursor, leaving the active mode in the current one

  ## Options

  - `:use_flash_on_transfer` (`BOOLEAN`) — Flash the target object when transferring the mode
  """
  @spec transfer_mode(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def transfer_mode(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "transfer_mode", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.transfer_mode` to an `Impeller.Transaction`.
  """
  @spec tx_transfer_mode(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_transfer_mode(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "transfer_mode", kwargs, opts)
  end

  @doc """
  Apply the object's transformation to its data

  ## Options

  - `:location` (`BOOLEAN`)
  - `:rotation` (`BOOLEAN`)
  - `:scale` (`BOOLEAN`)
  - `:properties` (`BOOLEAN`) — Modify properties such as curve vertex radius, font size and bone envelope
  - `:corrective_flip_normals` (`BOOLEAN`) — Invert normals for negative scaled objects.
  - `:isolate_users` (`BOOLEAN`) — Create new object-data users if needed
  """
  @spec transform_apply(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def transform_apply(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "transform_apply", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.transform_apply` to an `Impeller.Transaction`.
  """
  @spec tx_transform_apply(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_transform_apply(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "transform_apply", kwargs, opts)
  end

  @doc """
  Interactively point cameras and lights to the surface under the pointer (Ctrl to translate)
  """
  @spec transform_axis_target(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def transform_axis_target(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "transform_axis_target", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.transform_axis_target` to an `Impeller.Transaction`.
  """
  @spec tx_transform_axis_target(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_transform_axis_target(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "transform_axis_target", kwargs, opts)
  end

  @doc """
  Snap selected item(s) to the mouse location

  ## Options

  - `:name` (`STRING`) — Object name to place (uses the active object when this and 'session_uid' are unset)
  - `:session_uid` (`INT`) — Session UUID of the object to place (uses the active object when this and 'name' are unset)
  - `:matrix` (`FLOAT`)
  - `:drop_x` (`INT`) — X-coordinate (screen space) to place the new object under
  - `:drop_y` (`INT`) — Y-coordinate (screen space) to place the new object under
  """
  @spec transform_to_mouse(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def transform_to_mouse(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "transform_to_mouse", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.transform_to_mouse` to an `Impeller.Transaction`.
  """
  @spec tx_transform_to_mouse(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_transform_to_mouse(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "transform_to_mouse", kwargs, opts)
  end

  @doc """
  Convert normal object transforms to delta transforms, any existing delta transforms will be included as well

  ## Options

  - `:mode` (`ENUM`) — Which transforms to transfer (values: `"ALL"`, `"LOC"`, `"ROT"`, `"SCALE"`)
  - `:reset_values` (`BOOLEAN`) — Clear transform values after transferring to deltas
  """
  @spec transforms_to_deltas(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def transforms_to_deltas(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "transforms_to_deltas", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.transforms_to_deltas` to an `Impeller.Transaction`.
  """
  @spec tx_transforms_to_deltas(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_transforms_to_deltas(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "transforms_to_deltas", kwargs, opts)
  end

  @doc """
  (undocumented operator)
  """
  @spec unlink_data(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def unlink_data(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "unlink_data", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.unlink_data` to an `Impeller.Transaction`.
  """
  @spec tx_unlink_data(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_unlink_data(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "unlink_data", kwargs, opts)
  end

  @doc """
  Update existing shape keys with the vertex positions of selected objects with matching names

  ## Options

  - `:use_mirror` (`BOOLEAN`) — Mirror the new shape key values
  """
  @spec update_shapes(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def update_shapes(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "update_shapes", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.update_shapes` to an `Impeller.Transaction`.
  """
  @spec tx_update_shapes(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_update_shapes(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "update_shapes", kwargs, opts)
  end

  @doc """
  Add a new vertex group to the active object
  """
  @spec vertex_group_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertex_group_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "vertex_group_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.vertex_group_add` to an `Impeller.Transaction`.
  """
  @spec tx_vertex_group_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_vertex_group_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "vertex_group_add", kwargs, opts)
  end

  @doc """
  Assign the selected vertices to the active vertex group
  """
  @spec vertex_group_assign(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertex_group_assign(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "vertex_group_assign", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.vertex_group_assign` to an `Impeller.Transaction`.
  """
  @spec tx_vertex_group_assign(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_vertex_group_assign(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "vertex_group_assign", kwargs, opts)
  end

  @doc """
  Assign the selected vertices to a new vertex group
  """
  @spec vertex_group_assign_new(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertex_group_assign_new(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "vertex_group_assign_new", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.vertex_group_assign_new` to an `Impeller.Transaction`.
  """
  @spec tx_vertex_group_assign_new(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_vertex_group_assign_new(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "vertex_group_assign_new", kwargs, opts)
  end

  @doc """
  Remove vertex group assignments which are not required

  ## Options

  - `:group_select_mode` (`ENUM`) — Define which subset of groups shall be used
  - `:limit` (`FLOAT`) — Remove vertices which weight is below or equal to this limit
  - `:keep_single` (`BOOLEAN`) — Keep verts assigned to at least one group when cleaning
  """
  @spec vertex_group_clean(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertex_group_clean(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "vertex_group_clean", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.vertex_group_clean` to an `Impeller.Transaction`.
  """
  @spec tx_vertex_group_clean(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_vertex_group_clean(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "vertex_group_clean", kwargs, opts)
  end

  @doc """
  Make a copy of the active vertex group
  """
  @spec vertex_group_copy(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertex_group_copy(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "vertex_group_copy", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.vertex_group_copy` to an `Impeller.Transaction`.
  """
  @spec tx_vertex_group_copy(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_vertex_group_copy(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "vertex_group_copy", kwargs, opts)
  end

  @doc """
  Replace vertex groups of selected objects by vertex groups of active object
  """
  @spec vertex_group_copy_to_selected(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertex_group_copy_to_selected(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "vertex_group_copy_to_selected", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.vertex_group_copy_to_selected` to an `Impeller.Transaction`.
  """
  @spec tx_vertex_group_copy_to_selected(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_vertex_group_copy_to_selected(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "vertex_group_copy_to_selected", kwargs, opts)
  end

  @doc """
  Deselect all selected vertices assigned to the active vertex group
  """
  @spec vertex_group_deselect(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertex_group_deselect(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "vertex_group_deselect", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.vertex_group_deselect` to an `Impeller.Transaction`.
  """
  @spec tx_vertex_group_deselect(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_vertex_group_deselect(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "vertex_group_deselect", kwargs, opts)
  end

  @doc """
  Invert active vertex group's weights

  ## Options

  - `:group_select_mode` (`ENUM`) — Define which subset of groups shall be used
  - `:auto_assign` (`BOOLEAN`) — Add vertices from groups that have zero weight before inverting
  - `:auto_remove` (`BOOLEAN`) — Remove vertices from groups that have zero weight after inverting
  """
  @spec vertex_group_invert(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertex_group_invert(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "vertex_group_invert", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.vertex_group_invert` to an `Impeller.Transaction`.
  """
  @spec tx_vertex_group_invert(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_vertex_group_invert(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "vertex_group_invert", kwargs, opts)
  end

  @doc """
  Add some offset and multiply with some gain the weights of the active vertex group

  ## Options

  - `:group_select_mode` (`ENUM`) — Define which subset of groups shall be used
  - `:offset` (`FLOAT`) — Value to add to weights
  - `:gain` (`FLOAT`) — Value to multiply weights by
  """
  @spec vertex_group_levels(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertex_group_levels(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "vertex_group_levels", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.vertex_group_levels` to an `Impeller.Transaction`.
  """
  @spec tx_vertex_group_levels(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_vertex_group_levels(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "vertex_group_levels", kwargs, opts)
  end

  @doc """
  Limit deform weights associated with a vertex to a specified number by removing lowest weights

  ## Options

  - `:group_select_mode` (`ENUM`) — Define which subset of groups shall be used
  - `:limit` (`INT`) — Maximum number of deform weights
  """
  @spec vertex_group_limit_total(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertex_group_limit_total(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "vertex_group_limit_total", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.vertex_group_limit_total` to an `Impeller.Transaction`.
  """
  @spec tx_vertex_group_limit_total(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_vertex_group_limit_total(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "vertex_group_limit_total", kwargs, opts)
  end

  @doc """
  Change the lock state of all or some vertex groups of active object

  ## Options

  - `:action` (`ENUM`) — Lock action to execute on vertex groups (values: `"TOGGLE"`, `"LOCK"`, `"UNLOCK"`, `"INVERT"`)
  - `:mask` (`ENUM`) — Apply the action based on vertex group selection (values: `"ALL"`, `"SELECTED"`, `"UNSELECTED"`, `"INVERT_UNSELECTED"`)
  """
  @spec vertex_group_lock(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertex_group_lock(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "vertex_group_lock", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.vertex_group_lock` to an `Impeller.Transaction`.
  """
  @spec tx_vertex_group_lock(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_vertex_group_lock(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "vertex_group_lock", kwargs, opts)
  end

  @doc """
  Mirror vertex group, flip weights and/or names, editing only selected vertices, flipping when both sides are selected otherwise copy from unselected

  ## Options

  - `:mirror_weights` (`BOOLEAN`) — Mirror weights
  - `:flip_group_names` (`BOOLEAN`) — Flip vertex group names
  - `:all_groups` (`BOOLEAN`) — Mirror all vertex groups weights
  - `:use_topology` (`BOOLEAN`) — Use topology based mirroring (for when both sides of mesh have matching, unique topology)
  """
  @spec vertex_group_mirror(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertex_group_mirror(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "vertex_group_mirror", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.vertex_group_mirror` to an `Impeller.Transaction`.
  """
  @spec tx_vertex_group_mirror(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_vertex_group_mirror(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "vertex_group_mirror", kwargs, opts)
  end

  @doc """
  Move the active vertex group up/down in the list

  ## Options

  - `:direction` (`ENUM`) — Direction to move the active vertex group towards (values: `"UP"`, `"DOWN"`)
  """
  @spec vertex_group_move(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertex_group_move(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "vertex_group_move", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.vertex_group_move` to an `Impeller.Transaction`.
  """
  @spec tx_vertex_group_move(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_vertex_group_move(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "vertex_group_move", kwargs, opts)
  end

  @doc """
  Normalize weights of the active vertex group, so that the highest ones are now 1.0
  """
  @spec vertex_group_normalize(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertex_group_normalize(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "vertex_group_normalize", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.vertex_group_normalize` to an `Impeller.Transaction`.
  """
  @spec tx_vertex_group_normalize(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_vertex_group_normalize(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "vertex_group_normalize", kwargs, opts)
  end

  @doc """
  Normalize all weights of all vertex groups, so that for each vertex, the sum of all weights is 1.0

  ## Options

  - `:group_select_mode` (`ENUM`) — Define which subset of groups shall be used
  - `:lock_active` (`BOOLEAN`) — Keep the values of the active group while normalizing others
  """
  @spec vertex_group_normalize_all(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertex_group_normalize_all(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "vertex_group_normalize_all", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.vertex_group_normalize_all` to an `Impeller.Transaction`.
  """
  @spec tx_vertex_group_normalize_all(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_vertex_group_normalize_all(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "vertex_group_normalize_all", kwargs, opts)
  end

  @doc """
  Set weights to a fixed number of steps

  ## Options

  - `:group_select_mode` (`ENUM`) — Define which subset of groups shall be used
  - `:steps` (`INT`) — Number of steps between 0 and 1
  """
  @spec vertex_group_quantize(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertex_group_quantize(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "vertex_group_quantize", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.vertex_group_quantize` to an `Impeller.Transaction`.
  """
  @spec tx_vertex_group_quantize(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_vertex_group_quantize(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "vertex_group_quantize", kwargs, opts)
  end

  @doc """
  Delete the active or all vertex groups from the active object

  ## Options

  - `:all` (`BOOLEAN`) — Remove all vertex groups
  - `:all_unlocked` (`BOOLEAN`) — Remove all unlocked vertex groups
  """
  @spec vertex_group_remove(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertex_group_remove(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "vertex_group_remove", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.vertex_group_remove` to an `Impeller.Transaction`.
  """
  @spec tx_vertex_group_remove(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_vertex_group_remove(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "vertex_group_remove", kwargs, opts)
  end

  @doc """
  Remove the selected vertices from active or all vertex group(s)

  ## Options

  - `:use_all_groups` (`BOOLEAN`) — Remove from all groups
  - `:use_all_verts` (`BOOLEAN`) — Clear the active group
  """
  @spec vertex_group_remove_from(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertex_group_remove_from(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "vertex_group_remove_from", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.vertex_group_remove_from` to an `Impeller.Transaction`.
  """
  @spec tx_vertex_group_remove_from(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_vertex_group_remove_from(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "vertex_group_remove_from", kwargs, opts)
  end

  @doc """
  Select all the vertices assigned to the active vertex group
  """
  @spec vertex_group_select(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertex_group_select(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "vertex_group_select", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.vertex_group_select` to an `Impeller.Transaction`.
  """
  @spec tx_vertex_group_select(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_vertex_group_select(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "vertex_group_select", kwargs, opts)
  end

  @doc """
  Set the active vertex group

  ## Options

  - `:group` (`ENUM`) — Vertex group to set as active
  """
  @spec vertex_group_set_active(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertex_group_set_active(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "vertex_group_set_active", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.vertex_group_set_active` to an `Impeller.Transaction`.
  """
  @spec tx_vertex_group_set_active(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_vertex_group_set_active(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "vertex_group_set_active", kwargs, opts)
  end

  @doc """
  Smooth weights for selected vertices

  ## Options

  - `:group_select_mode` (`ENUM`) — Define which subset of groups shall be used
  - `:factor` (`FLOAT`)
  - `:repeat` (`INT`)
  - `:expand` (`FLOAT`) — Expand/contract weights
  """
  @spec vertex_group_smooth(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertex_group_smooth(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "vertex_group_smooth", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.vertex_group_smooth` to an `Impeller.Transaction`.
  """
  @spec tx_vertex_group_smooth(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_vertex_group_smooth(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "vertex_group_smooth", kwargs, opts)
  end

  @doc """
  Sort vertex groups

  ## Options

  - `:sort_type` (`ENUM`) — Sort type (values: `"NAME"`, `"BONE_HIERARCHY"`)
  """
  @spec vertex_group_sort(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertex_group_sort(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "vertex_group_sort", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.vertex_group_sort` to an `Impeller.Transaction`.
  """
  @spec tx_vertex_group_sort(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_vertex_group_sort(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "vertex_group_sort", kwargs, opts)
  end

  @doc """
  Parent selected objects to the selected vertices
  """
  @spec vertex_parent_set(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertex_parent_set(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "vertex_parent_set", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.vertex_parent_set` to an `Impeller.Transaction`.
  """
  @spec tx_vertex_parent_set(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_vertex_parent_set(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "vertex_parent_set", kwargs, opts)
  end

  @doc """
  Copy weights from active to selected
  """
  @spec vertex_weight_copy(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertex_weight_copy(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "vertex_weight_copy", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.vertex_weight_copy` to an `Impeller.Transaction`.
  """
  @spec tx_vertex_weight_copy(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_vertex_weight_copy(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "vertex_weight_copy", kwargs, opts)
  end

  @doc """
  Delete this weight from the vertex (disabled if vertex group is locked)

  ## Options

  - `:weight_group` (`INT`) — Index of source weight in active vertex group
  """
  @spec vertex_weight_delete(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertex_weight_delete(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "vertex_weight_delete", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.vertex_weight_delete` to an `Impeller.Transaction`.
  """
  @spec tx_vertex_weight_delete(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_vertex_weight_delete(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "vertex_weight_delete", kwargs, opts)
  end

  @doc """
  Normalize active vertex's weights
  """
  @spec vertex_weight_normalize_active_vertex(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertex_weight_normalize_active_vertex(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "vertex_weight_normalize_active_vertex", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.vertex_weight_normalize_active_vertex` to an `Impeller.Transaction`.
  """
  @spec tx_vertex_weight_normalize_active_vertex(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_vertex_weight_normalize_active_vertex(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "vertex_weight_normalize_active_vertex", kwargs, opts)
  end

  @doc """
  Copy this group's weight to other selected vertices (disabled if vertex group is locked)

  ## Options

  - `:weight_group` (`INT`) — Index of source weight in active vertex group
  """
  @spec vertex_weight_paste(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertex_weight_paste(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "vertex_weight_paste", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.vertex_weight_paste` to an `Impeller.Transaction`.
  """
  @spec tx_vertex_weight_paste(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_vertex_weight_paste(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "vertex_weight_paste", kwargs, opts)
  end

  @doc """
  Set as active vertex group

  ## Options

  - `:weight_group` (`INT`) — Index of source weight in active vertex group
  """
  @spec vertex_weight_set_active(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertex_weight_set_active(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "vertex_weight_set_active", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.vertex_weight_set_active` to an `Impeller.Transaction`.
  """
  @spec tx_vertex_weight_set_active(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_vertex_weight_set_active(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "vertex_weight_set_active", kwargs, opts)
  end

  @doc """
  Convert geometry and instances into editable objects and collections
  """
  @spec visual_geometry_to_objects(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def visual_geometry_to_objects(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "visual_geometry_to_objects", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.visual_geometry_to_objects` to an `Impeller.Transaction`.
  """
  @spec tx_visual_geometry_to_objects(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_visual_geometry_to_objects(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "visual_geometry_to_objects", kwargs, opts)
  end

  @doc """
  Apply the object's visual transformation to its data
  """
  @spec visual_transform_apply(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def visual_transform_apply(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "visual_transform_apply", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.visual_transform_apply` to an `Impeller.Transaction`.
  """
  @spec tx_visual_transform_apply(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_visual_transform_apply(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "visual_transform_apply", kwargs, opts)
  end

  @doc """
  Add a volume object to the scene

  ## Options

  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  """
  @spec volume_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def volume_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "volume_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.volume_add` to an `Impeller.Transaction`.
  """
  @spec tx_volume_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_volume_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "volume_add", kwargs, opts)
  end

  @doc """
  Import OpenVDB volume file

  ## Options

  - `:filepath` (`STRING`) — Path to file
  - `:directory` (`STRING`) — Directory of the file
  - `:files` (`COLLECTION`)
  - `:hide_props_region` (`BOOLEAN`) — Collapse the region displaying the operator settings
  - `:check_existing` (`BOOLEAN`) — Check and warn on overwriting existing files
  - `:filter_blender` (`BOOLEAN`)
  - `:filter_backup` (`BOOLEAN`)
  - `:filter_image` (`BOOLEAN`)
  - `:filter_movie` (`BOOLEAN`)
  - `:filter_python` (`BOOLEAN`)
  - `:filter_font` (`BOOLEAN`)
  - `:filter_sound` (`BOOLEAN`)
  - `:filter_text` (`BOOLEAN`)
  - `:filter_archive` (`BOOLEAN`)
  - `:filter_btx` (`BOOLEAN`)
  - `:filter_alembic` (`BOOLEAN`)
  - `:filter_usd` (`BOOLEAN`)
  - `:filter_obj` (`BOOLEAN`)
  - `:filter_volume` (`BOOLEAN`)
  - `:filter_folder` (`BOOLEAN`)
  - `:filter_blenlib` (`BOOLEAN`)
  - `:filemode` (`INT`) — The setting for the file browser mode to load a .blend file, a library or a special file
  - `:relative_path` (`BOOLEAN`) — Select the file relative to the blend file
  - `:display_type` (`ENUM`) (values: `"DEFAULT"`, `"LIST_VERTICAL"`, `"LIST_HORIZONTAL"`, `"THUMBNAIL"`)
  - `:sort_method` (`ENUM`)
  - `:use_sequence_detection` (`BOOLEAN`) — Automatically detect animated sequences in selected volume files (based on file names)
  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  """
  @spec volume_import(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def volume_import(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "volume_import", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.volume_import` to an `Impeller.Transaction`.
  """
  @spec tx_volume_import(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_volume_import(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "volume_import", kwargs, opts)
  end

  @doc """
  Calculates a new manifold mesh based on the volume of the current mesh. All data layers will be lost
  """
  @spec voxel_remesh(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def voxel_remesh(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "voxel_remesh", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.voxel_remesh` to an `Impeller.Transaction`.
  """
  @spec tx_voxel_remesh(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_voxel_remesh(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "voxel_remesh", kwargs, opts)
  end

  @doc """
  Modify the mesh voxel size interactively used in the voxel remesher
  """
  @spec voxel_size_edit(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def voxel_size_edit(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "object", "voxel_size_edit", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.object.voxel_size_edit` to an `Impeller.Transaction`.
  """
  @spec tx_voxel_size_edit(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_voxel_size_edit(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "object", "voxel_size_edit", kwargs, opts)
  end
end
