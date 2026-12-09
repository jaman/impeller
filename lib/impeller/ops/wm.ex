defmodule Impeller.Ops.Wm do
  @moduledoc """
  Generated Impeller bindings for `bpy.ops.wm`.
  """

  alias Impeller.{Error, Transaction}

  @doc """
  Export current scene in an Alembic archive

  ## Options

  - `:filepath` (`STRING`) — Path to file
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
  - `:display_type` (`ENUM`) (values: `"DEFAULT"`, `"LIST_VERTICAL"`, `"LIST_HORIZONTAL"`, `"THUMBNAIL"`)
  - `:sort_method` (`ENUM`)
  - `:filter_glob` (`STRING`)
  - `:start` (`INT`) — Start frame of the export, use the default value to take the start frame of the current scene
  - `:end` (`INT`) — End frame of the export, use the default value to take the end frame of the current scene
  - `:xsamples` (`INT`) — Number of times per frame transformations are sampled
  - `:gsamples` (`INT`) — Number of times per frame object data are sampled
  - `:sh_open` (`FLOAT`) — Time at which the shutter is open
  - `:sh_close` (`FLOAT`) — Time at which the shutter is closed
  - `:selected` (`BOOLEAN`) — Export only selected objects
  - `:flatten` (`BOOLEAN`) — Do not preserve objects' parent/children relationship
  - `:collection` (`STRING`)
  - `:uvs` (`BOOLEAN`) — Export UV coordinates
  - `:packuv` (`BOOLEAN`)
  - `:normals` (`BOOLEAN`) — Export normals
  - `:vcolors` (`BOOLEAN`) — Export color attributes
  - `:orcos` (`BOOLEAN`) — Export undeformed mesh vertex coordinates
  - `:face_sets` (`BOOLEAN`) — Export per face shading group assignments
  - `:subdiv_schema` (`BOOLEAN`) — Export meshes using Alembic's subdivision schema
  - `:apply_subdiv` (`BOOLEAN`) — Export subdivision surfaces as meshes
  - `:curves_as_mesh` (`BOOLEAN`) — Export curves and NURBS surfaces as meshes
  - `:use_instancing` (`BOOLEAN`) — Export data of duplicated objects as Alembic instances; speeds up the export and can be disabled for compatibility with other software
  - `:global_scale` (`FLOAT`) — Value by which to enlarge or shrink the objects with respect to the world's origin
  - `:triangulate` (`BOOLEAN`) — Export polygons (quads and n-gons) as triangles
  - `:quad_method` (`ENUM`) — Method for splitting the quads into triangles (values: `"BEAUTY"`, `"FIXED"`, `"FIXED_ALTERNATE"`, `"SHORTEST_DIAGONAL"`, `"LONGEST_DIAGONAL"`)
  - `:ngon_method` (`ENUM`) — Method for splitting the n-gons into triangles (values: `"BEAUTY"`, `"CLIP"`)
  - `:export_hair` (`BOOLEAN`) — Exports hair particle systems as animated curves
  - `:export_particles` (`BOOLEAN`) — Exports non-hair particle systems
  - `:export_custom_properties` (`BOOLEAN`) — Export custom properties to Alembic .userProperties
  - `:as_background_job` (`BOOLEAN`) — Enable this to run the import in the background, disable to block Blender while importing. This option is deprecated; EXECUTE this operator to run in the foreground, and INVOKE it to run as a background job
  - `:evaluation_mode` (`ENUM`) — Determines visibility of objects, modifier settings, and other areas where there are different settings for viewport and rendering (values: `"RENDER"`, `"VIEWPORT"`)
  - `:init_scene_frame_range` (`BOOLEAN`)
  """
  @spec alembic_export(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def alembic_export(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "alembic_export", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.alembic_export` to an `Impeller.Transaction`.
  """
  @spec tx_alembic_export(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_alembic_export(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "alembic_export", kwargs, opts)
  end

  @doc """
  Load an Alembic archive

  ## Options

  - `:filepath` (`STRING`) — Path to file
  - `:directory` (`STRING`) — Directory of the file
  - `:files` (`COLLECTION`)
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
  - `:filter_glob` (`STRING`)
  - `:scale` (`FLOAT`) — Value by which to enlarge or shrink the objects with respect to the world's origin
  - `:set_frame_range` (`BOOLEAN`) — If checked, update scene's start and end frame to match those of the Alembic archive
  - `:validate_meshes` (`BOOLEAN`) — Ensure the data is valid (when disabled, data may be imported which causes crashes displaying or editing)
  - `:always_add_cache_reader` (`BOOLEAN`) — Add cache modifiers and constraints to imported objects even if they are not animated so that they can be updated when reloading the Alembic archive
  - `:is_sequence` (`BOOLEAN`) — Set to true if the cache is split into separate files
  - `:as_background_job` (`BOOLEAN`) — Enable this to run the export in the background, disable to block Blender while exporting. This option is deprecated; EXECUTE this operator to run in the foreground, and INVOKE it to run as a background job
  """
  @spec alembic_import(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def alembic_import(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "alembic_import", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.alembic_import` to an `Impeller.Transaction`.
  """
  @spec tx_alembic_import(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_alembic_import(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "alembic_import", kwargs, opts)
  end

  @doc """
  Append from a Library .blend file

  ## Options

  - `:filepath` (`STRING`) — Path to file
  - `:directory` (`STRING`) — Directory of the file
  - `:filename` (`STRING`) — Name of the file
  - `:files` (`COLLECTION`)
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
  - `:display_type` (`ENUM`) (values: `"DEFAULT"`, `"LIST_VERTICAL"`, `"LIST_HORIZONTAL"`, `"THUMBNAIL"`)
  - `:sort_method` (`ENUM`)
  - `:link` (`BOOLEAN`) — Link the objects or data-blocks rather than appending
  - `:do_reuse_local_id` (`BOOLEAN`) — Try to re-use previously matching appended data-blocks instead of appending a new copy
  - `:clear_asset_data` (`BOOLEAN`) — Don't add asset meta-data or tags from the original data-block
  - `:autoselect` (`BOOLEAN`) — Select new objects
  - `:active_collection` (`BOOLEAN`) — Put new objects on the active collection
  - `:instance_collections` (`BOOLEAN`) — Create instances for collections, rather than adding them directly to the scene
  - `:instance_object_data` (`BOOLEAN`) — Create instances for object data which are not referenced by any objects
  - `:set_fake` (`BOOLEAN`) — Set "Fake User" for appended items (except objects and collections)
  - `:use_recursive` (`BOOLEAN`) — Localize all appended data, including those indirectly linked from other libraries
  """
  @spec append(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def append(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "append", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.append` to an `Impeller.Transaction`.
  """
  @spec tx_append(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_append(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "append", kwargs, opts)
  end

  @doc """
  Rename multiple items at once

  ## Options

  - `:data_type` (`ENUM`) — Type of data to rename (values: `"OBJECT"`, `"COLLECTION"`, `"MATERIAL"`, `"MESH"`, `"CURVE"`, `"META"`, `"VOLUME"`, `"GREASEPENCIL"`)
  - `:data_source` (`ENUM`) (values: `"SELECT"`, `"ALL"`)
  - `:actions` (`COLLECTION`)
  """
  @spec batch_rename(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def batch_rename(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "batch_rename", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.batch_rename` to an `Impeller.Transaction`.
  """
  @spec tx_batch_rename(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_batch_rename(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "batch_rename", kwargs, opts)
  end

  @doc """
  Check and fix all strings in current .blend file to be valid UTF-8 Unicode (needed for some old, 2.4x area files)
  """
  @spec blend_strings_utf8_validate(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def blend_strings_utf8_validate(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "blend_strings_utf8_validate", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.blend_strings_utf8_validate` to an `Impeller.Transaction`.
  """
  @spec tx_blend_strings_utf8_validate(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_blend_strings_utf8_validate(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "blend_strings_utf8_validate", kwargs, opts)
  end

  @doc """
  Open a predefined asset shelf in a popup

  ## Options

  - `:name` (`STRING`) — Identifier of the asset shelf to display
  """
  @spec call_asset_shelf_popover(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def call_asset_shelf_popover(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "call_asset_shelf_popover", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.call_asset_shelf_popover` to an `Impeller.Transaction`.
  """
  @spec tx_call_asset_shelf_popover(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_call_asset_shelf_popover(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "call_asset_shelf_popover", kwargs, opts)
  end

  @doc """
  Open a predefined menu

  ## Options

  - `:name` (`STRING`) — Name of the menu
  """
  @spec call_menu(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def call_menu(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "call_menu", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.call_menu` to an `Impeller.Transaction`.
  """
  @spec tx_call_menu(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_call_menu(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "call_menu", kwargs, opts)
  end

  @doc """
  Open a predefined pie menu

  ## Options

  - `:name` (`STRING`) — Name of the pie menu
  """
  @spec call_menu_pie(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def call_menu_pie(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "call_menu_pie", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.call_menu_pie` to an `Impeller.Transaction`.
  """
  @spec tx_call_menu_pie(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_call_menu_pie(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "call_menu_pie", kwargs, opts)
  end

  @doc """
  Open a predefined panel

  ## Options

  - `:name` (`STRING`) — Name of the menu
  - `:keep_open` (`BOOLEAN`)
  """
  @spec call_panel(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def call_panel(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "call_panel", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.call_panel` to an `Impeller.Transaction`.
  """
  @spec tx_call_panel(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_call_panel(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "call_panel", kwargs, opts)
  end

  @doc """
  Clear the recent files list

  ## Options

  - `:remove` (`ENUM`) (values: `"ALL"`, `"MISSING"`)
  """
  @spec clear_recent_files(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def clear_recent_files(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "clear_recent_files", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.clear_recent_files` to an `Impeller.Transaction`.
  """
  @spec tx_clear_recent_files(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_clear_recent_files(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "clear_recent_files", kwargs, opts)
  end

  @doc """
  Invoke all configured exporters for all collections
  """
  @spec collection_export_all(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def collection_export_all(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "collection_export_all", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.collection_export_all` to an `Impeller.Transaction`.
  """
  @spec tx_collection_export_all(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_collection_export_all(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "collection_export_all", kwargs, opts)
  end

  @doc """
  Set boolean values for a collection of items

  ## Options

  - `:data_path_iter` (`STRING`) — The data path relative to the context, must point to an iterable
  - `:data_path_item` (`STRING`) — The data path from each iterable to the value (int or float)
  - `:type` (`ENUM`) (values: `"TOGGLE"`, `"ENABLE"`, `"DISABLE"`)
  """
  @spec context_collection_boolean_set(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def context_collection_boolean_set(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "context_collection_boolean_set", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.context_collection_boolean_set` to an `Impeller.Transaction`.
  """
  @spec tx_context_collection_boolean_set(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_context_collection_boolean_set(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "context_collection_boolean_set", kwargs, opts)
  end

  @doc """
  Set a context array value (useful for cycling the active mesh edit mode)

  ## Options

  - `:data_path` (`STRING`) — Context data-path (expanded using visible windows in the current .blend file)
  - `:reverse` (`BOOLEAN`) — Cycle backwards
  """
  @spec context_cycle_array(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def context_cycle_array(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "context_cycle_array", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.context_cycle_array` to an `Impeller.Transaction`.
  """
  @spec tx_context_cycle_array(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_context_cycle_array(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "context_cycle_array", kwargs, opts)
  end

  @doc """
  Toggle a context value

  ## Options

  - `:data_path` (`STRING`) — Context data-path (expanded using visible windows in the current .blend file)
  - `:reverse` (`BOOLEAN`) — Cycle backwards
  - `:wrap` (`BOOLEAN`) — Wrap back to the first/last values
  """
  @spec context_cycle_enum(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def context_cycle_enum(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "context_cycle_enum", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.context_cycle_enum` to an `Impeller.Transaction`.
  """
  @spec tx_context_cycle_enum(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_context_cycle_enum(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "context_cycle_enum", kwargs, opts)
  end

  @doc """
  Set a context value (useful for cycling active material, shape keys, groups, etc.)

  ## Options

  - `:data_path` (`STRING`) — Context data-path (expanded using visible windows in the current .blend file)
  - `:reverse` (`BOOLEAN`) — Cycle backwards
  - `:wrap` (`BOOLEAN`) — Wrap back to the first/last values
  """
  @spec context_cycle_int(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def context_cycle_int(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "context_cycle_int", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.context_cycle_int` to an `Impeller.Transaction`.
  """
  @spec tx_context_cycle_int(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_context_cycle_int(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "context_cycle_int", kwargs, opts)
  end

  @doc """
  (undocumented operator)

  ## Options

  - `:data_path` (`STRING`) — Context data-path (expanded using visible windows in the current .blend file)
  """
  @spec context_menu_enum(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def context_menu_enum(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "context_menu_enum", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.context_menu_enum` to an `Impeller.Transaction`.
  """
  @spec tx_context_menu_enum(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_context_menu_enum(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "context_menu_enum", kwargs, opts)
  end

  @doc """
  Adjust arbitrary values with mouse input

  ## Options

  - `:data_path_iter` (`STRING`) — The data path relative to the context, must point to an iterable
  - `:data_path_item` (`STRING`) — The data path from each iterable to the value (int or float)
  - `:header_text` (`STRING`) — Text to display in header during scale
  - `:input_scale` (`FLOAT`) — Scale the mouse movement by this value before applying the delta
  - `:invert` (`BOOLEAN`) — Invert the mouse input
  - `:initial_x` (`INT`)
  """
  @spec context_modal_mouse(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def context_modal_mouse(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "context_modal_mouse", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.context_modal_mouse` to an `Impeller.Transaction`.
  """
  @spec tx_context_modal_mouse(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_context_modal_mouse(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "context_modal_mouse", kwargs, opts)
  end

  @doc """
  (undocumented operator)

  ## Options

  - `:data_path` (`STRING`) — Context data-path (expanded using visible windows in the current .blend file)
  """
  @spec context_pie_enum(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def context_pie_enum(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "context_pie_enum", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.context_pie_enum` to an `Impeller.Transaction`.
  """
  @spec tx_context_pie_enum(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_context_pie_enum(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "context_pie_enum", kwargs, opts)
  end

  @doc """
  Scale a float context value

  ## Options

  - `:data_path` (`STRING`) — Context data-path (expanded using visible windows in the current .blend file)
  - `:value` (`FLOAT`) — Assign value
  """
  @spec context_scale_float(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def context_scale_float(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "context_scale_float", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.context_scale_float` to an `Impeller.Transaction`.
  """
  @spec tx_context_scale_float(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_context_scale_float(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "context_scale_float", kwargs, opts)
  end

  @doc """
  Scale an int context value

  ## Options

  - `:data_path` (`STRING`) — Context data-path (expanded using visible windows in the current .blend file)
  - `:value` (`FLOAT`) — Assign value
  - `:always_step` (`BOOLEAN`) — Always adjust the value by a minimum of 1 when 'value' is not 1.0
  """
  @spec context_scale_int(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def context_scale_int(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "context_scale_int", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.context_scale_int` to an `Impeller.Transaction`.
  """
  @spec tx_context_scale_int(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_context_scale_int(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "context_scale_int", kwargs, opts)
  end

  @doc """
  Set a context value

  ## Options

  - `:data_path` (`STRING`) — Context data-path (expanded using visible windows in the current .blend file)
  - `:value` (`BOOLEAN`) — Assignment value
  """
  @spec context_set_boolean(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def context_set_boolean(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "context_set_boolean", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.context_set_boolean` to an `Impeller.Transaction`.
  """
  @spec tx_context_set_boolean(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_context_set_boolean(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "context_set_boolean", kwargs, opts)
  end

  @doc """
  Set a context value

  ## Options

  - `:data_path` (`STRING`) — Context data-path (expanded using visible windows in the current .blend file)
  - `:value` (`STRING`) — Assignment value (as a string)
  """
  @spec context_set_enum(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def context_set_enum(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "context_set_enum", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.context_set_enum` to an `Impeller.Transaction`.
  """
  @spec tx_context_set_enum(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_context_set_enum(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "context_set_enum", kwargs, opts)
  end

  @doc """
  Set a context value

  ## Options

  - `:data_path` (`STRING`) — Context data-path (expanded using visible windows in the current .blend file)
  - `:value` (`FLOAT`) — Assignment value
  - `:relative` (`BOOLEAN`) — Apply relative to the current value (delta)
  """
  @spec context_set_float(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def context_set_float(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "context_set_float", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.context_set_float` to an `Impeller.Transaction`.
  """
  @spec tx_context_set_float(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_context_set_float(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "context_set_float", kwargs, opts)
  end

  @doc """
  Set a context value to an ID data-block

  ## Options

  - `:data_path` (`STRING`) — Context data-path (expanded using visible windows in the current .blend file)
  - `:value` (`STRING`) — Assign value
  """
  @spec context_set_id(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def context_set_id(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "context_set_id", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.context_set_id` to an `Impeller.Transaction`.
  """
  @spec tx_context_set_id(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_context_set_id(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "context_set_id", kwargs, opts)
  end

  @doc """
  Set a context value

  ## Options

  - `:data_path` (`STRING`) — Context data-path (expanded using visible windows in the current .blend file)
  - `:value` (`INT`) — Assign value
  - `:relative` (`BOOLEAN`) — Apply relative to the current value (delta)
  """
  @spec context_set_int(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def context_set_int(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "context_set_int", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.context_set_int` to an `Impeller.Transaction`.
  """
  @spec tx_context_set_int(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_context_set_int(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "context_set_int", kwargs, opts)
  end

  @doc """
  Set a context value

  ## Options

  - `:data_path` (`STRING`) — Context data-path (expanded using visible windows in the current .blend file)
  - `:value` (`STRING`) — Assign value
  """
  @spec context_set_string(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def context_set_string(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "context_set_string", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.context_set_string` to an `Impeller.Transaction`.
  """
  @spec tx_context_set_string(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_context_set_string(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "context_set_string", kwargs, opts)
  end

  @doc """
  Set a context value

  ## Options

  - `:data_path` (`STRING`) — Context data-path (expanded using visible windows in the current .blend file)
  - `:value` (`STRING`) — Assignment value (as a string)
  """
  @spec context_set_value(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def context_set_value(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "context_set_value", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.context_set_value` to an `Impeller.Transaction`.
  """
  @spec tx_context_set_value(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_context_set_value(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "context_set_value", kwargs, opts)
  end

  @doc """
  Toggle a context value

  ## Options

  - `:data_path` (`STRING`) — Context data-path (expanded using visible windows in the current .blend file)
  - `:module` (`STRING`) — Optionally override the context with a module
  """
  @spec context_toggle(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def context_toggle(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "context_toggle", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.context_toggle` to an `Impeller.Transaction`.
  """
  @spec tx_context_toggle(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_context_toggle(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "context_toggle", kwargs, opts)
  end

  @doc """
  Toggle a context value

  ## Options

  - `:data_path` (`STRING`) — Context data-path (expanded using visible windows in the current .blend file)
  - `:value_1` (`STRING`) — Toggle enum
  - `:value_2` (`STRING`) — Toggle enum
  """
  @spec context_toggle_enum(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def context_toggle_enum(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "context_toggle_enum", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.context_toggle_enum` to an `Impeller.Transaction`.
  """
  @spec tx_context_toggle_enum(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_context_toggle_enum(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "context_toggle_enum", kwargs, opts)
  end

  @doc """
  Open a popup to set the debug level

  ## Options

  - `:debug_value` (`INT`)
  """
  @spec debug_menu(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def debug_menu(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "debug_menu", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.debug_menu` to an `Impeller.Transaction`.
  """
  @spec tx_debug_menu(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_debug_menu(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "debug_menu", kwargs, opts)
  end

  @doc """
  Open online reference docs in a web browser

  ## Options

  - `:doc_id` (`STRING`)
  """
  @spec doc_view(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def doc_view(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "doc_view", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.doc_view` to an `Impeller.Transaction`.
  """
  @spec tx_doc_view(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_doc_view(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "doc_view", kwargs, opts)
  end

  @doc """
  Load online manual

  ## Options

  - `:doc_id` (`STRING`)
  """
  @spec doc_view_manual(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def doc_view_manual(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "doc_view_manual", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.doc_view_manual` to an `Impeller.Transaction`.
  """
  @spec tx_doc_view_manual(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_doc_view_manual(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "doc_view_manual", kwargs, opts)
  end

  @doc """
  View a context based online manual in a web browser
  """
  @spec doc_view_manual_ui_context(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def doc_view_manual_ui_context(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "doc_view_manual_ui_context", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.doc_view_manual_ui_context` to an `Impeller.Transaction`.
  """
  @spec tx_doc_view_manual_ui_context(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_doc_view_manual_ui_context(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "doc_view_manual_ui_context", kwargs, opts)
  end

  @doc """
  (undocumented operator)

  ## Options

  - `:filepath` (`STRING`)
  - `:use_scripts` (`BOOLEAN`)
  """
  @spec drop_blend_file(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def drop_blend_file(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "drop_blend_file", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.drop_blend_file` to an `Impeller.Transaction`.
  """
  @spec tx_drop_blend_file(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_drop_blend_file(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "drop_blend_file", kwargs, opts)
  end

  @doc """
  Operator that allows file handlers to receive file drops

  ## Options

  - `:directory` (`STRING`) — Directory of the file
  - `:files` (`COLLECTION`)
  """
  @spec drop_import_file(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def drop_import_file(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "drop_import_file", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.drop_import_file` to an `Impeller.Transaction`.
  """
  @spec tx_drop_import_file(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_drop_import_file(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "drop_import_file", kwargs, opts)
  end

  @doc """
  Import FBX file into current scene

  ## Options

  - `:filepath` (`STRING`) — Path to file
  - `:directory` (`STRING`) — Directory of the file
  - `:files` (`COLLECTION`)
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
  - `:display_type` (`ENUM`) (values: `"DEFAULT"`, `"LIST_VERTICAL"`, `"LIST_HORIZONTAL"`, `"THUMBNAIL"`)
  - `:sort_method` (`ENUM`)
  - `:global_scale` (`FLOAT`)
  - `:mtl_name_collision_mode` (`ENUM`) — Behavior when the name of an imported material conflicts with an existing material (values: `"MAKE_UNIQUE"`, `"REFERENCE_EXISTING"`)
  - `:import_colors` (`ENUM`) — Import vertex color attributes (values: `"NONE"`, `"SRGB"`, `"LINEAR"`)
  - `:use_custom_normals` (`BOOLEAN`) — Import custom normals, if available (otherwise Blender will compute them)
  - `:use_custom_props` (`BOOLEAN`) — Import user properties as custom properties
  - `:use_custom_props_enum_as_string` (`BOOLEAN`) — Store custom property enumeration values as strings
  - `:import_subdivision` (`BOOLEAN`) — Import FBX subdivision information as subdivision surface modifiers
  - `:ignore_leaf_bones` (`BOOLEAN`) — Ignore the last bone at the end of each chain (used to mark the length of the previous bone)
  - `:validate_meshes` (`BOOLEAN`) — Ensure the data is valid (when disabled, data may be imported which causes crashes displaying or editing)
  - `:use_anim` (`BOOLEAN`) — Import FBX animation
  - `:anim_offset` (`FLOAT`) — Offset to apply to animation timestamps, in frames
  - `:filter_glob` (`STRING`)
  """
  @spec fbx_import(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def fbx_import(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "fbx_import", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.fbx_import` to an `Impeller.Transaction`.
  """
  @spec tx_fbx_import(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_fbx_import(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "fbx_import", kwargs, opts)
  end

  @doc """
  Export Grease Pencil to PDF

  ## Options

  - `:filepath` (`STRING`) — Path to file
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
  - `:display_type` (`ENUM`) (values: `"DEFAULT"`, `"LIST_VERTICAL"`, `"LIST_HORIZONTAL"`, `"THUMBNAIL"`)
  - `:sort_method` (`ENUM`)
  - `:use_fill` (`BOOLEAN`) — Export strokes with fill enabled
  - `:selected_object_type` (`ENUM`) — Which objects to include in the export (values: `"ACTIVE"`, `"SELECTED"`, `"VISIBLE"`)
  - `:frame_mode` (`ENUM`) — Which frames to include in the export (values: `"ACTIVE"`, `"SELECTED"`, `"SCENE"`)
  - `:stroke_sample` (`FLOAT`) — Precision of stroke sampling. Low values mean a more precise result, and zero disables sampling
  - `:use_uniform_width` (`BOOLEAN`) — Export strokes with uniform width
  """
  @spec grease_pencil_export_pdf(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def grease_pencil_export_pdf(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "grease_pencil_export_pdf", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.grease_pencil_export_pdf` to an `Impeller.Transaction`.
  """
  @spec tx_grease_pencil_export_pdf(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_grease_pencil_export_pdf(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "grease_pencil_export_pdf", kwargs, opts)
  end

  @doc """
  Export Grease Pencil to SVG

  ## Options

  - `:filepath` (`STRING`) — Path to file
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
  - `:display_type` (`ENUM`) (values: `"DEFAULT"`, `"LIST_VERTICAL"`, `"LIST_HORIZONTAL"`, `"THUMBNAIL"`)
  - `:sort_method` (`ENUM`)
  - `:use_fill` (`BOOLEAN`) — Export strokes with fill enabled
  - `:selected_object_type` (`ENUM`) — Which objects to include in the export (values: `"ACTIVE"`, `"SELECTED"`, `"VISIBLE"`)
  - `:frame_mode` (`ENUM`) — Which frames to include in the export (values: `"ACTIVE"`, `"SELECTED"`, `"SCENE"`)
  - `:stroke_sample` (`FLOAT`) — Precision of stroke sampling. Low values mean a more precise result, and zero disables sampling
  - `:use_uniform_width` (`BOOLEAN`) — Export strokes with uniform width
  - `:use_clip_camera` (`BOOLEAN`) — Clip drawings to camera size when exporting in camera view
  """
  @spec grease_pencil_export_svg(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def grease_pencil_export_svg(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "grease_pencil_export_svg", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.grease_pencil_export_svg` to an `Impeller.Transaction`.
  """
  @spec tx_grease_pencil_export_svg(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_grease_pencil_export_svg(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "grease_pencil_export_svg", kwargs, opts)
  end

  @doc """
  Import SVG into Grease Pencil

  ## Options

  - `:filepath` (`STRING`) — Path to file
  - `:directory` (`STRING`) — Directory of the file
  - `:files` (`COLLECTION`)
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
  - `:resolution` (`INT`) — Resolution of the generated strokes
  - `:scale` (`FLOAT`) — Scale of the final strokes
  - `:use_scene_unit` (`BOOLEAN`) — Apply current scene's unit (as defined by unit scale) to imported data
  - `:recenter_bounds` (`BOOLEAN`) — Center the imported SVG on its bounding box
  """
  @spec grease_pencil_import_svg(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def grease_pencil_import_svg(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "grease_pencil_import_svg", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.grease_pencil_import_svg` to an `Impeller.Transaction`.
  """
  @spec tx_grease_pencil_import_svg(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_grease_pencil_import_svg(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "grease_pencil_import_svg", kwargs, opts)
  end

  @doc """
  Relocate a linked ID, i.e. select another ID to link, and remap its local usages to that newly linked data-block). Currently only designed as an internal operator, not directly exposed to the user

  ## Options

  - `:id_session_uid` (`INT`) — Unique runtime identifier for the linked ID to relocate
  - `:filepath` (`STRING`) — Path to file
  - `:directory` (`STRING`) — Directory of the file
  - `:filename` (`STRING`) — Name of the file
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
  - `:link` (`BOOLEAN`) — Link the objects or data-blocks rather than appending
  - `:do_reuse_local_id` (`BOOLEAN`) — Try to re-use previously matching appended data-blocks instead of appending a new copy
  - `:clear_asset_data` (`BOOLEAN`) — Don't add asset meta-data or tags from the original data-block
  - `:autoselect` (`BOOLEAN`) — Select new objects
  - `:active_collection` (`BOOLEAN`) — Put new objects on the active collection
  - `:instance_collections` (`BOOLEAN`) — Create instances for collections, rather than adding them directly to the scene
  - `:instance_object_data` (`BOOLEAN`) — Create instances for object data which are not referenced by any objects
  """
  @spec id_linked_relocate(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def id_linked_relocate(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "id_linked_relocate", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.id_linked_relocate` to an `Impeller.Transaction`.
  """
  @spec tx_id_linked_relocate(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_id_linked_relocate(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "id_linked_relocate", kwargs, opts)
  end

  @doc """
  Add a custom theme to the preset list

  ## Options

  - `:name` (`STRING`) — Name of the preset, used to make the path name
  - `:remove_name` (`BOOLEAN`)
  - `:remove_active` (`BOOLEAN`)
  """
  @spec interface_theme_preset_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def interface_theme_preset_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "interface_theme_preset_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.interface_theme_preset_add` to an `Impeller.Transaction`.
  """
  @spec tx_interface_theme_preset_add(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_interface_theme_preset_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "interface_theme_preset_add", kwargs, opts)
  end

  @doc """
  Remove a custom theme from the preset list

  ## Options

  - `:name` (`STRING`) — Name of the preset, used to make the path name
  - `:remove_name` (`BOOLEAN`)
  - `:remove_active` (`BOOLEAN`)
  """
  @spec interface_theme_preset_remove(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def interface_theme_preset_remove(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "interface_theme_preset_remove", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.interface_theme_preset_remove` to an `Impeller.Transaction`.
  """
  @spec tx_interface_theme_preset_remove(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_interface_theme_preset_remove(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "interface_theme_preset_remove", kwargs, opts)
  end

  @doc """
  Save a custom theme in the preset list

  ## Options

  - `:name` (`STRING`) — Name of the preset, used to make the path name
  - `:remove_name` (`BOOLEAN`)
  - `:remove_active` (`BOOLEAN`)
  """
  @spec interface_theme_preset_save(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def interface_theme_preset_save(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "interface_theme_preset_save", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.interface_theme_preset_save` to an `Impeller.Transaction`.
  """
  @spec tx_interface_theme_preset_save(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_interface_theme_preset_save(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "interface_theme_preset_save", kwargs, opts)
  end

  @doc """
  Add a custom keymap configuration to the preset list

  ## Options

  - `:name` (`STRING`) — Name of the preset, used to make the path name
  - `:remove_name` (`BOOLEAN`)
  - `:remove_active` (`BOOLEAN`)
  """
  @spec keyconfig_preset_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def keyconfig_preset_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "keyconfig_preset_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.keyconfig_preset_add` to an `Impeller.Transaction`.
  """
  @spec tx_keyconfig_preset_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_keyconfig_preset_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "keyconfig_preset_add", kwargs, opts)
  end

  @doc """
  Remove a custom keymap configuration from the preset list

  ## Options

  - `:name` (`STRING`) — Name of the preset, used to make the path name
  - `:remove_name` (`BOOLEAN`)
  - `:remove_active` (`BOOLEAN`)
  """
  @spec keyconfig_preset_remove(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def keyconfig_preset_remove(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "keyconfig_preset_remove", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.keyconfig_preset_remove` to an `Impeller.Transaction`.
  """
  @spec tx_keyconfig_preset_remove(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_keyconfig_preset_remove(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "keyconfig_preset_remove", kwargs, opts)
  end

  @doc """
  Reload the given library

  ## Options

  - `:library` (`STRING`) — Library to reload
  - `:filepath` (`STRING`) — Path to file
  - `:directory` (`STRING`) — Directory of the file
  - `:filename` (`STRING`) — Name of the file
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
  """
  @spec lib_reload(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def lib_reload(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "lib_reload", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.lib_reload` to an `Impeller.Transaction`.
  """
  @spec tx_lib_reload(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_lib_reload(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "lib_reload", kwargs, opts)
  end

  @doc """
  Relocate the given library to one or several others

  ## Options

  - `:library` (`STRING`) — Library to relocate
  - `:filepath` (`STRING`) — Path to file
  - `:directory` (`STRING`) — Directory of the file
  - `:filename` (`STRING`) — Name of the file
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
  """
  @spec lib_relocate(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def lib_relocate(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "lib_relocate", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.lib_relocate` to an `Impeller.Transaction`.
  """
  @spec tx_lib_relocate(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_lib_relocate(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "lib_relocate", kwargs, opts)
  end

  @doc """
  Link from a Library .blend file

  ## Options

  - `:filepath` (`STRING`) — Path to file
  - `:directory` (`STRING`) — Directory of the file
  - `:filename` (`STRING`) — Name of the file
  - `:files` (`COLLECTION`)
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
  - `:link` (`BOOLEAN`) — Link the objects or data-blocks rather than appending
  - `:do_reuse_local_id` (`BOOLEAN`) — Try to re-use previously matching appended data-blocks instead of appending a new copy
  - `:clear_asset_data` (`BOOLEAN`) — Don't add asset meta-data or tags from the original data-block
  - `:autoselect` (`BOOLEAN`) — Select new objects
  - `:active_collection` (`BOOLEAN`) — Put new objects on the active collection
  - `:instance_collections` (`BOOLEAN`) — Create instances for collections, rather than adding them directly to the scene
  - `:instance_object_data` (`BOOLEAN`) — Create instances for object data which are not referenced by any objects
  """
  @spec link(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def link(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "link", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.link` to an `Impeller.Transaction`.
  """
  @spec tx_link(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_link(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "link", kwargs, opts)
  end

  @doc """
  Print memory statistics to the console
  """
  @spec memory_statistics(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def memory_statistics(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "memory_statistics", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.memory_statistics` to an `Impeller.Transaction`.
  """
  @spec tx_memory_statistics(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_memory_statistics(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "memory_statistics", kwargs, opts)
  end

  @doc """
  Save the scene to a Wavefront OBJ file

  ## Options

  - `:filepath` (`STRING`) — Path to file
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
  - `:display_type` (`ENUM`) (values: `"DEFAULT"`, `"LIST_VERTICAL"`, `"LIST_HORIZONTAL"`, `"THUMBNAIL"`)
  - `:sort_method` (`ENUM`)
  - `:export_animation` (`BOOLEAN`) — Export multiple frames instead of the current frame only
  - `:start_frame` (`INT`) — The first frame to be exported
  - `:end_frame` (`INT`) — The last frame to be exported
  - `:forward_axis` (`ENUM`) (values: `"X"`, `"Y"`, `"Z"`, `"NEGATIVE_X"`, `"NEGATIVE_Y"`, `"NEGATIVE_Z"`)
  - `:up_axis` (`ENUM`) (values: `"X"`, `"Y"`, `"Z"`, `"NEGATIVE_X"`, `"NEGATIVE_Y"`, `"NEGATIVE_Z"`)
  - `:global_scale` (`FLOAT`) — Value by which to enlarge or shrink the objects with respect to the world's origin
  - `:apply_modifiers` (`BOOLEAN`) — Apply modifiers to exported meshes
  - `:apply_transform` (`BOOLEAN`) — Apply object transforms to exported vertices
  - `:export_eval_mode` (`ENUM`) — Determines properties like object visibility, modifiers etc., where they differ for Render and Viewport (values: `"DAG_EVAL_RENDER"`, `"DAG_EVAL_VIEWPORT"`)
  - `:export_selected_objects` (`BOOLEAN`) — Export only selected objects instead of all supported objects
  - `:export_uv` (`BOOLEAN`)
  - `:export_normals` (`BOOLEAN`) — Export per-face normals if the face is flat-shaded, per-face-corner normals if smooth-shaded
  - `:export_colors` (`BOOLEAN`) — Export per-vertex colors
  - `:export_materials` (`BOOLEAN`) — Export MTL library. There must be a Principled-BSDF node for image textures to be exported to the MTL file
  - `:export_pbr_extensions` (`BOOLEAN`) — Export MTL library using PBR extensions (roughness, metallic, sheen, coat, anisotropy, transmission)
  - `:path_mode` (`ENUM`) — Method used to reference paths (values: `"AUTO"`, `"ABSOLUTE"`, `"RELATIVE"`, `"MATCH"`, `"STRIP"`, `"COPY"`)
  - `:export_triangulated_mesh` (`BOOLEAN`) — All ngons with four or more vertices will be triangulated. Meshes in the scene will not be affected. Behaves like Triangulate Modifier with ngon-method: "Beauty", quad-method: "Shortest Diagonal", min vertices: 4
  - `:export_curves_as_nurbs` (`BOOLEAN`) — Export curves in parametric form instead of exporting as mesh
  - `:export_object_groups` (`BOOLEAN`) — Append mesh name to object name, separated by a '_'
  - `:export_material_groups` (`BOOLEAN`) — Generate an OBJ group for each part of a geometry using a different material
  - `:export_vertex_groups` (`BOOLEAN`) — Export the name of the vertex group of a face. It is approximated by choosing the vertex group with the most members among the vertices of a face
  - `:export_smooth_groups` (`BOOLEAN`) — Generate smooth groups identifiers for each group of smooth faces, as unique integer values by default
  - `:smooth_group_bitflags` (`BOOLEAN`) — If exporting smoothgroups, generate 'bitflags' values for the groups, instead of unique integer values. The same bitflag value can be re-used for different groups of smooth faces, as long as they have no common sharp edges or vertices
  - `:filter_glob` (`STRING`)
  - `:collection` (`STRING`)
  """
  @spec obj_export(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def obj_export(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "obj_export", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.obj_export` to an `Impeller.Transaction`.
  """
  @spec tx_obj_export(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_obj_export(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "obj_export", kwargs, opts)
  end

  @doc """
  Load a Wavefront OBJ scene

  ## Options

  - `:filepath` (`STRING`) — Path to file
  - `:directory` (`STRING`) — Directory of the file
  - `:files` (`COLLECTION`)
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
  - `:display_type` (`ENUM`) (values: `"DEFAULT"`, `"LIST_VERTICAL"`, `"LIST_HORIZONTAL"`, `"THUMBNAIL"`)
  - `:sort_method` (`ENUM`)
  - `:global_scale` (`FLOAT`) — Value by which to enlarge or shrink the objects with respect to the world's origin
  - `:clamp_size` (`FLOAT`) — Resize the objects to keep bounding box under this value. Value 0 disables clamping
  - `:forward_axis` (`ENUM`) (values: `"X"`, `"Y"`, `"Z"`, `"NEGATIVE_X"`, `"NEGATIVE_Y"`, `"NEGATIVE_Z"`)
  - `:up_axis` (`ENUM`) (values: `"X"`, `"Y"`, `"Z"`, `"NEGATIVE_X"`, `"NEGATIVE_Y"`, `"NEGATIVE_Z"`)
  - `:use_split_objects` (`BOOLEAN`) — Import each OBJ 'o' as a separate object
  - `:use_split_groups` (`BOOLEAN`) — Import each OBJ 'g' as a separate object
  - `:import_vertex_groups` (`BOOLEAN`) — Import OBJ groups as vertex groups
  - `:validate_meshes` (`BOOLEAN`) — Ensure the data is valid (when disabled, data may be imported which causes crashes displaying or editing)
  - `:close_spline_loops` (`BOOLEAN`) — Join curve endpoints if overlapping control points are detected (if disabled, no curves will be cyclic)
  - `:collection_separator` (`STRING`) — Character used to separate objects name into hierarchical structure
  - `:mtl_name_collision_mode` (`ENUM`) — How to handle naming collisions when importing materials (values: `"MAKE_UNIQUE"`, `"REFERENCE_EXISTING"`)
  - `:filter_glob` (`STRING`)
  """
  @spec obj_import(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def obj_import(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "obj_import", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.obj_import` to an `Impeller.Transaction`.
  """
  @spec tx_obj_import(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_obj_import(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "obj_import", kwargs, opts)
  end

  @doc """
  Open a Blender file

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
  - `:display_type` (`ENUM`) (values: `"DEFAULT"`, `"LIST_VERTICAL"`, `"LIST_HORIZONTAL"`, `"THUMBNAIL"`)
  - `:sort_method` (`ENUM`)
  - `:load_ui` (`BOOLEAN`) — Load user interface setup in the .blend file
  - `:use_scripts` (`BOOLEAN`) — Allow .blend file to execute scripts automatically, default available from system preferences
  - `:display_file_selector` (`BOOLEAN`)
  - `:state` (`INT`)
  """
  @spec open_mainfile(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def open_mainfile(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "open_mainfile", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.open_mainfile` to an `Impeller.Transaction`.
  """
  @spec tx_open_mainfile(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_open_mainfile(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "open_mainfile", kwargs, opts)
  end

  @doc """
  List all the operators in a text-block, useful for scripting
  """
  @spec operator_cheat_sheet(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def operator_cheat_sheet(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "operator_cheat_sheet", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.operator_cheat_sheet` to an `Impeller.Transaction`.
  """
  @spec tx_operator_cheat_sheet(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_operator_cheat_sheet(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "operator_cheat_sheet", kwargs, opts)
  end

  @doc """
  Set the active operator to its default values
  """
  @spec operator_defaults(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def operator_defaults(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "operator_defaults", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.operator_defaults` to an `Impeller.Transaction`.
  """
  @spec tx_operator_defaults(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_operator_defaults(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "operator_defaults", kwargs, opts)
  end

  @doc """
  (undocumented operator)

  ## Options

  - `:data_path` (`STRING`) — Operator name (in Python as string)
  - `:prop_string` (`STRING`) — Property name (as a string)
  """
  @spec operator_pie_enum(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def operator_pie_enum(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "operator_pie_enum", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.operator_pie_enum` to an `Impeller.Transaction`.
  """
  @spec tx_operator_pie_enum(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_operator_pie_enum(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "operator_pie_enum", kwargs, opts)
  end

  @doc """
  Add or remove an Operator Preset

  ## Options

  - `:name` (`STRING`) — Name of the preset, used to make the path name
  - `:remove_name` (`BOOLEAN`)
  - `:remove_active` (`BOOLEAN`)
  - `:operator` (`STRING`)
  """
  @spec operator_preset_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def operator_preset_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "operator_preset_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.operator_preset_add` to an `Impeller.Transaction`.
  """
  @spec tx_operator_preset_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_operator_preset_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "operator_preset_add", kwargs, opts)
  end

  @doc """
  Remove outdated operator properties from presets that may cause problems

  ## Options

  - `:operator` (`STRING`)
  - `:properties` (`COLLECTION`)
  """
  @spec operator_presets_cleanup(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def operator_presets_cleanup(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "operator_presets_cleanup", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.operator_presets_cleanup` to an `Impeller.Transaction`.
  """
  @spec tx_operator_presets_cleanup(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_operator_presets_cleanup(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "operator_presets_cleanup", kwargs, opts)
  end

  @doc """
  Disable add-on for workspace

  ## Options

  - `:owner_id` (`STRING`)
  """
  @spec owner_disable(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def owner_disable(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "owner_disable", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.owner_disable` to an `Impeller.Transaction`.
  """
  @spec tx_owner_disable(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_owner_disable(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "owner_disable", kwargs, opts)
  end

  @doc """
  Enable add-on for workspace

  ## Options

  - `:owner_id` (`STRING`)
  """
  @spec owner_enable(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def owner_enable(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "owner_enable", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.owner_enable` to an `Impeller.Transaction`.
  """
  @spec tx_owner_enable(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_owner_enable(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "owner_enable", kwargs, opts)
  end

  @doc """
  Open a path in a file browser

  ## Options

  - `:filepath` (`STRING`)
  """
  @spec path_open(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def path_open(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "path_open", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.path_open` to an `Impeller.Transaction`.
  """
  @spec tx_path_open(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_path_open(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "path_open", kwargs, opts)
  end

  @doc """
  Save the scene to a PLY file

  ## Options

  - `:filepath` (`STRING`) — Path to file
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
  - `:display_type` (`ENUM`) (values: `"DEFAULT"`, `"LIST_VERTICAL"`, `"LIST_HORIZONTAL"`, `"THUMBNAIL"`)
  - `:sort_method` (`ENUM`)
  - `:forward_axis` (`ENUM`) (values: `"X"`, `"Y"`, `"Z"`, `"NEGATIVE_X"`, `"NEGATIVE_Y"`, `"NEGATIVE_Z"`)
  - `:up_axis` (`ENUM`) (values: `"X"`, `"Y"`, `"Z"`, `"NEGATIVE_X"`, `"NEGATIVE_Y"`, `"NEGATIVE_Z"`)
  - `:global_scale` (`FLOAT`) — Value by which to enlarge or shrink the objects with respect to the world's origin
  - `:apply_modifiers` (`BOOLEAN`) — Apply modifiers to exported meshes
  - `:export_selected_objects` (`BOOLEAN`) — Export only selected objects instead of all supported objects
  - `:collection` (`STRING`) — Export only objects from this collection (and its children)
  - `:export_uv` (`BOOLEAN`)
  - `:export_normals` (`BOOLEAN`) — Export specific vertex normals if available, export calculated normals otherwise
  - `:export_colors` (`ENUM`) — Export vertex color attributes (values: `"NONE"`, `"SRGB"`, `"LINEAR"`)
  - `:export_attributes` (`BOOLEAN`) — Export custom vertex attributes
  - `:export_triangulated_mesh` (`BOOLEAN`) — All ngons with four or more vertices will be triangulated. Meshes in the scene will not be affected. Behaves like Triangulate Modifier with ngon-method: "Beauty", quad-method: "Shortest Diagonal", min vertices: 4
  - `:ascii_format` (`BOOLEAN`) — Export file in ASCII format, export as binary otherwise
  - `:filter_glob` (`STRING`)
  """
  @spec ply_export(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def ply_export(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "ply_export", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.ply_export` to an `Impeller.Transaction`.
  """
  @spec tx_ply_export(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_ply_export(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "ply_export", kwargs, opts)
  end

  @doc """
  Import an PLY file as an object

  ## Options

  - `:filepath` (`STRING`) — Path to file
  - `:directory` (`STRING`) — Directory of the file
  - `:files` (`COLLECTION`)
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
  - `:display_type` (`ENUM`) (values: `"DEFAULT"`, `"LIST_VERTICAL"`, `"LIST_HORIZONTAL"`, `"THUMBNAIL"`)
  - `:sort_method` (`ENUM`)
  - `:global_scale` (`FLOAT`)
  - `:use_scene_unit` (`BOOLEAN`) — Apply current scene's unit (as defined by unit scale) to imported data
  - `:forward_axis` (`ENUM`) (values: `"X"`, `"Y"`, `"Z"`, `"NEGATIVE_X"`, `"NEGATIVE_Y"`, `"NEGATIVE_Z"`)
  - `:up_axis` (`ENUM`) (values: `"X"`, `"Y"`, `"Z"`, `"NEGATIVE_X"`, `"NEGATIVE_Y"`, `"NEGATIVE_Z"`)
  - `:merge_verts` (`BOOLEAN`) — Merges vertices by distance
  - `:import_colors` (`ENUM`) — Import vertex color attributes (values: `"NONE"`, `"SRGB"`, `"LINEAR"`)
  - `:import_attributes` (`BOOLEAN`) — Import custom vertex attributes
  - `:filter_glob` (`STRING`)
  """
  @spec ply_import(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def ply_import(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "ply_import", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.ply_import` to an `Impeller.Transaction`.
  """
  @spec tx_ply_import(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_ply_import(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "ply_import", kwargs, opts)
  end

  @doc """
  Clear selected .blend file's previews

  ## Options

  - `:files` (`COLLECTION`)
  - `:directory` (`STRING`)
  - `:filter_blender` (`BOOLEAN`)
  - `:filter_folder` (`BOOLEAN`)
  - `:use_scenes` (`BOOLEAN`) — Clear scenes' previews
  - `:use_collections` (`BOOLEAN`) — Clear collections' previews
  - `:use_objects` (`BOOLEAN`) — Clear objects' previews
  - `:use_intern_data` (`BOOLEAN`) — Clear 'internal' previews (materials, textures, images, etc.)
  - `:use_trusted` (`BOOLEAN`) — Enable Python evaluation for selected files
  - `:use_backups` (`BOOLEAN`) — Keep a backup (.blend1) version of the files when saving with cleared previews
  """
  @spec previews_batch_clear(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def previews_batch_clear(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "previews_batch_clear", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.previews_batch_clear` to an `Impeller.Transaction`.
  """
  @spec tx_previews_batch_clear(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_previews_batch_clear(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "previews_batch_clear", kwargs, opts)
  end

  @doc """
  Generate selected .blend file's previews

  ## Options

  - `:files` (`COLLECTION`) — Collection of file paths with common ``directory`` root
  - `:directory` (`STRING`) — Root path of all files listed in ``files`` collection
  - `:filter_blender` (`BOOLEAN`) — Show Blender files in the File Browser
  - `:filter_folder` (`BOOLEAN`) — Show folders in the File Browser
  - `:use_scenes` (`BOOLEAN`) — Generate scenes' previews
  - `:use_collections` (`BOOLEAN`) — Generate collections' previews
  - `:use_objects` (`BOOLEAN`) — Generate objects' previews
  - `:use_intern_data` (`BOOLEAN`) — Generate 'internal' previews (materials, textures, images, etc.)
  - `:use_trusted` (`BOOLEAN`) — Enable Python evaluation for selected files
  - `:use_backups` (`BOOLEAN`) — Keep a backup (.blend1) version of the files when saving with generated previews
  """
  @spec previews_batch_generate(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def previews_batch_generate(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "previews_batch_generate", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.previews_batch_generate` to an `Impeller.Transaction`.
  """
  @spec tx_previews_batch_generate(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_previews_batch_generate(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "previews_batch_generate", kwargs, opts)
  end

  @doc """
  Clear data-block previews (only for some types like objects, materials, textures, etc.)

  ## Options

  - `:id_type` (`ENUM`) — Which data-block previews to clear (values: `"ALL"`, `"GEOMETRY"`, `"SHADING"`, `"SCENE"`, `"COLLECTION"`, `"OBJECT"`, `"MATERIAL"`, `"LIGHT"`)
  """
  @spec previews_clear(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def previews_clear(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "previews_clear", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.previews_clear` to an `Impeller.Transaction`.
  """
  @spec tx_previews_clear(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_previews_clear(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "previews_clear", kwargs, opts)
  end

  @doc """
  Ensure data-block previews are available and up-to-date (to be saved in .blend file, only for some types like materials, textures, etc.)
  """
  @spec previews_ensure(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def previews_ensure(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "previews_ensure", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.previews_ensure` to an `Impeller.Transaction`.
  """
  @spec tx_previews_ensure(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_previews_ensure(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "previews_ensure", kwargs, opts)
  end

  @doc """
  Add your own property to the data-block

  ## Options

  - `:data_path` (`STRING`) — Property data_path edit
  """
  @spec properties_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def properties_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "properties_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.properties_add` to an `Impeller.Transaction`.
  """
  @spec tx_properties_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_properties_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "properties_add", kwargs, opts)
  end

  @doc """
  Jump to a different tab inside the properties editor

  ## Options

  - `:context` (`STRING`)
  """
  @spec properties_context_change(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def properties_context_change(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "properties_context_change", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.properties_context_change` to an `Impeller.Transaction`.
  """
  @spec tx_properties_context_change(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_properties_context_change(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "properties_context_change", kwargs, opts)
  end

  @doc """
  Change a custom property's type, or adjust how it is displayed in the interface

  ## Options

  - `:data_path` (`STRING`) — Property data_path edit
  - `:property_name` (`STRING`) — Property name edit
  - `:property_type` (`ENUM`) (values: `"FLOAT"`, `"FLOAT_ARRAY"`, `"INT"`, `"INT_ARRAY"`, `"BOOL"`, `"BOOL_ARRAY"`, `"STRING"`, `"DATA_BLOCK"`)
  - `:is_overridable_library` (`BOOLEAN`) — Allow the property to be overridden when the data-block is linked
  - `:description` (`STRING`)
  - `:use_soft_limits` (`BOOLEAN`) — Limits the Property Value slider to a range, values outside the range must be inputted numerically
  - `:array_length` (`INT`)
  - `:default_int` (`INT`)
  - `:min_int` (`INT`)
  - `:max_int` (`INT`)
  - `:soft_min_int` (`INT`)
  - `:soft_max_int` (`INT`)
  - `:step_int` (`INT`)
  - `:default_bool` (`BOOLEAN`)
  - `:default_float` (`FLOAT`)
  - `:min_float` (`FLOAT`)
  - `:max_float` (`FLOAT`)
  - `:soft_min_float` (`FLOAT`)
  - `:soft_max_float` (`FLOAT`)
  - `:precision` (`INT`)
  - `:step_float` (`FLOAT`)
  - `:subtype` (`ENUM`)
  - `:default_string` (`STRING`)
  - `:id_type` (`ENUM`) (values: `"ACTION"`, `"ARMATURE"`, `"BRUSH"`, `"CACHEFILE"`, `"CAMERA"`, `"COLLECTION"`, `"CURVE"`, `"CURVES"`)
  - `:eval_string` (`STRING`) — Python value for unsupported custom property types
  """
  @spec properties_edit(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def properties_edit(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "properties_edit", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.properties_edit` to an `Impeller.Transaction`.
  """
  @spec tx_properties_edit(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_properties_edit(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "properties_edit", kwargs, opts)
  end

  @doc """
  Edit the value of a custom property

  ## Options

  - `:data_path` (`STRING`) — Property data_path edit
  - `:property_name` (`STRING`) — Property name edit
  - `:eval_string` (`STRING`) — Value for custom property types that can only be edited as a Python expression
  """
  @spec properties_edit_value(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def properties_edit_value(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "properties_edit_value", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.properties_edit_value` to an `Impeller.Transaction`.
  """
  @spec tx_properties_edit_value(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_properties_edit_value(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "properties_edit_value", kwargs, opts)
  end

  @doc """
  Internal use (edit a property data_path)

  ## Options

  - `:data_path` (`STRING`) — Property data_path edit
  - `:property_name` (`STRING`) — Property name edit
  """
  @spec properties_remove(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def properties_remove(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "properties_remove", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.properties_remove` to an `Impeller.Transaction`.
  """
  @spec tx_properties_remove(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_properties_remove(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "properties_remove", kwargs, opts)
  end

  @doc """
  Quit Blender
  """
  @spec quit_blender(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def quit_blender(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "quit_blender", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.quit_blender` to an `Impeller.Transaction`.
  """
  @spec tx_quit_blender(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_quit_blender(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "quit_blender", kwargs, opts)
  end

  @doc """
  Set some size property (e.g. brush size) with mouse wheel

  ## Options

  - `:data_path_primary` (`STRING`) — Primary path of property to be set by the radial control
  - `:data_path_secondary` (`STRING`) — Secondary path of property to be set by the radial control
  - `:use_secondary` (`STRING`) — Path of property to select between the primary and secondary data paths
  - `:rotation_path` (`STRING`) — Path of property used to rotate the texture display
  - `:color_path` (`STRING`) — Path of property used to set the color of the control
  - `:fill_color_path` (`STRING`) — Path of property used to set the fill color of the control
  - `:fill_color_override_path` (`STRING`)
  - `:fill_color_override_test_path` (`STRING`)
  - `:zoom_path` (`STRING`) — Path of property used to set the zoom level for the control
  - `:image_id` (`STRING`) — Path of ID that is used to generate an image for the control
  - `:secondary_tex` (`BOOLEAN`) — Tweak brush secondary/mask texture
  - `:release_confirm` (`BOOLEAN`) — Finish operation on key release
  """
  @spec radial_control(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def radial_control(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "radial_control", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.radial_control` to an `Impeller.Transaction`.
  """
  @spec tx_radial_control(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_radial_control(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "radial_control", kwargs, opts)
  end

  @doc """
  Load factory default startup file and preferences. To make changes permanent, use "Save Startup File" and "Save Preferences"

  ## Options

  - `:use_factory_startup_app_template_only` (`BOOLEAN`)
  - `:app_template` (`STRING`)
  - `:use_empty` (`BOOLEAN`) — After loading, remove everything except scenes, windows, and workspaces. This makes it possible to load the startup file with its scene configuration and window layout intact, but no objects, materials, animations, ...
  """
  @spec read_factory_settings(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def read_factory_settings(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "read_factory_settings", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.read_factory_settings` to an `Impeller.Transaction`.
  """
  @spec tx_read_factory_settings(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_read_factory_settings(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "read_factory_settings", kwargs, opts)
  end

  @doc """
  Load factory default preferences. To make changes to preferences permanent, use "Save Preferences"

  ## Options

  - `:use_factory_startup_app_template_only` (`BOOLEAN`)
  """
  @spec read_factory_userpref(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def read_factory_userpref(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "read_factory_userpref", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.read_factory_userpref` to an `Impeller.Transaction`.
  """
  @spec tx_read_factory_userpref(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_read_factory_userpref(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "read_factory_userpref", kwargs, opts)
  end

  @doc """
  Reloads history and bookmarks
  """
  @spec read_history(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def read_history(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "read_history", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.read_history` to an `Impeller.Transaction`.
  """
  @spec tx_read_history(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_read_history(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "read_history", kwargs, opts)
  end

  @doc """
  Open the default file

  ## Options

  - `:filepath` (`STRING`) — Path to an alternative start-up file
  - `:load_ui` (`BOOLEAN`) — Load user interface setup from the .blend file
  - `:use_splash` (`BOOLEAN`)
  - `:use_factory_startup` (`BOOLEAN`) — Load the default ('factory startup') blend file. This is independent of the normal start-up file that the user can save
  - `:use_factory_startup_app_template_only` (`BOOLEAN`)
  - `:app_template` (`STRING`)
  - `:use_empty` (`BOOLEAN`) — After loading, remove everything except scenes, windows, and workspaces. This makes it possible to load the startup file with its scene configuration and window layout intact, but no objects, materials, animations, ...
  """
  @spec read_homefile(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def read_homefile(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "read_homefile", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.read_homefile` to an `Impeller.Transaction`.
  """
  @spec tx_read_homefile(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_read_homefile(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "read_homefile", kwargs, opts)
  end

  @doc """
  Load last saved preferences
  """
  @spec read_userpref(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def read_userpref(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "read_userpref", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.read_userpref` to an `Impeller.Transaction`.
  """
  @spec tx_read_userpref(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_read_userpref(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "read_userpref", kwargs, opts)
  end

  @doc """
  Open an automatically saved file to recover it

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
  - `:display_type` (`ENUM`) (values: `"DEFAULT"`, `"LIST_VERTICAL"`, `"LIST_HORIZONTAL"`, `"THUMBNAIL"`)
  - `:sort_method` (`ENUM`)
  - `:use_scripts` (`BOOLEAN`) — Allow .blend file to execute scripts automatically, default available from system preferences
  """
  @spec recover_auto_save(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def recover_auto_save(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "recover_auto_save", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.recover_auto_save` to an `Impeller.Transaction`.
  """
  @spec tx_recover_auto_save(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_recover_auto_save(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "recover_auto_save", kwargs, opts)
  end

  @doc """
  Open the last closed file ("quit.blend")

  ## Options

  - `:use_scripts` (`BOOLEAN`) — Allow .blend file to execute scripts automatically, default available from system preferences
  """
  @spec recover_last_session(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def recover_last_session(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "recover_last_session", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.recover_last_session` to an `Impeller.Transaction`.
  """
  @spec tx_recover_last_session(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_recover_last_session(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "recover_last_session", kwargs, opts)
  end

  @doc """
  Simple redraw timer to test the speed of updating the interface

  ## Options

  - `:type` (`ENUM`) (values: `"DRAW"`, `"DRAW_SWAP"`, `"DRAW_WIN"`, `"DRAW_WIN_SWAP"`, `"ANIM_STEP"`, `"ANIM_PLAY"`, `"UNDO"`)
  - `:iterations` (`INT`) — Number of times to redraw
  - `:time_limit` (`FLOAT`) — Seconds to run the test for (override iterations)
  """
  @spec redraw_timer(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def redraw_timer(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "redraw_timer", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.redraw_timer` to an `Impeller.Transaction`.
  """
  @spec tx_redraw_timer(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_redraw_timer(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "redraw_timer", kwargs, opts)
  end

  @doc """
  Reload the saved file

  ## Options

  - `:use_scripts` (`BOOLEAN`) — Allow .blend file to execute scripts automatically, default available from system preferences
  """
  @spec revert_mainfile(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def revert_mainfile(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "revert_mainfile", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.revert_mainfile` to an `Impeller.Transaction`.
  """
  @spec tx_revert_mainfile(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_revert_mainfile(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "revert_mainfile", kwargs, opts)
  end

  @doc """
  Save the current file in the desired location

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
  - `:display_type` (`ENUM`) (values: `"DEFAULT"`, `"LIST_VERTICAL"`, `"LIST_HORIZONTAL"`, `"THUMBNAIL"`)
  - `:sort_method` (`ENUM`)
  - `:compress` (`BOOLEAN`) — Write compressed .blend file
  - `:relative_remap` (`BOOLEAN`) — Remap relative paths when saving to a different directory
  - `:copy` (`BOOLEAN`) — Save a copy of the actual working state but does not make saved file active
  - `:show_save_modified_images_dialog` (`BOOLEAN`) — Show a popup dialog to save modified images before saving the blend file
  """
  @spec save_as_mainfile(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def save_as_mainfile(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "save_as_mainfile", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.save_as_mainfile` to an `Impeller.Transaction`.
  """
  @spec tx_save_as_mainfile(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_save_as_mainfile(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "save_as_mainfile", kwargs, opts)
  end

  @doc """
  Create an autosave in the temp directory for the current file
  """
  @spec save_auto_save(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def save_auto_save(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "save_auto_save", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.save_auto_save` to an `Impeller.Transaction`.
  """
  @spec tx_save_auto_save(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_save_auto_save(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "save_auto_save", kwargs, opts)
  end

  @doc """
  Make the current file the default startup file
  """
  @spec save_homefile(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def save_homefile(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "save_homefile", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.save_homefile` to an `Impeller.Transaction`.
  """
  @spec tx_save_homefile(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_save_homefile(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "save_homefile", kwargs, opts)
  end

  @doc """
  Save the current Blender file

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
  - `:display_type` (`ENUM`) (values: `"DEFAULT"`, `"LIST_VERTICAL"`, `"LIST_HORIZONTAL"`, `"THUMBNAIL"`)
  - `:sort_method` (`ENUM`)
  - `:compress` (`BOOLEAN`) — Write compressed .blend file
  - `:relative_remap` (`BOOLEAN`) — Remap relative paths when saving to a different directory
  - `:exit` (`BOOLEAN`) — Exit Blender after saving
  - `:incremental` (`BOOLEAN`) — Save the current Blender file with a numerically incremented name that does not overwrite any existing files
  - `:show_save_modified_images_dialog` (`BOOLEAN`) — Show a popup dialog to save modified images before saving the blend file
  """
  @spec save_mainfile(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def save_mainfile(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "save_mainfile", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.save_mainfile` to an `Impeller.Transaction`.
  """
  @spec tx_save_mainfile(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_save_mainfile(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "save_mainfile", kwargs, opts)
  end

  @doc """
  Make the current preferences default
  """
  @spec save_userpref(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def save_userpref(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "save_userpref", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.save_userpref` to an `Impeller.Transaction`.
  """
  @spec tx_save_userpref(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_save_userpref(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "save_userpref", kwargs, opts)
  end

  @doc """
  Pop-up a search over all menus in the current context
  """
  @spec search_menu(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def search_menu(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "search_menu", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.search_menu` to an `Impeller.Transaction`.
  """
  @spec tx_search_menu(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_search_menu(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "search_menu", kwargs, opts)
  end

  @doc """
  Pop-up a search over all available operators in current context
  """
  @spec search_operator(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def search_operator(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "search_operator", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.search_operator` to an `Impeller.Transaction`.
  """
  @spec tx_search_operator(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_search_operator(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "search_operator", kwargs, opts)
  end

  @doc """
  Pop-up a search for a menu in current context

  ## Options

  - `:menu_idname` (`STRING`) — Menu to search in
  - `:initial_query` (`STRING`) — Query to insert into the search box
  """
  @spec search_single_menu(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def search_single_menu(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "search_single_menu", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.search_single_menu` to an `Impeller.Transaction`.
  """
  @spec tx_search_single_menu(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_search_single_menu(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "search_single_menu", kwargs, opts)
  end

  @doc """
  Toggle 3D stereo support for current window (or change the display mode)

  ## Options

  - `:display_mode` (`ENUM`) (values: `"ANAGLYPH"`, `"INTERLACE"`, `"TIMESEQUENTIAL"`, `"SIDEBYSIDE"`, `"TOPBOTTOM"`)
  - `:anaglyph_type` (`ENUM`) (values: `"RED_CYAN"`, `"GREEN_MAGENTA"`, `"YELLOW_BLUE"`)
  - `:interlace_type` (`ENUM`) (values: `"ROW_INTERLEAVED"`, `"COLUMN_INTERLEAVED"`, `"CHECKERBOARD_INTERLEAVED"`)
  - `:use_interlace_swap` (`BOOLEAN`) — Swap left and right stereo channels
  - `:use_sidebyside_crosseyed` (`BOOLEAN`) — Right eye should see left image and vice versa
  """
  @spec set_stereo_3d(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def set_stereo_3d(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "set_stereo_3d", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.set_stereo_3d` to an `Impeller.Transaction`.
  """
  @spec tx_set_stereo_3d(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_set_stereo_3d(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "set_stereo_3d", kwargs, opts)
  end

  @doc """
  Change the working color space of all colors in this blend file

  ## Options

  - `:convert_colors` (`BOOLEAN`) — Change colors in all data-blocks to the new working space
  - `:working_space` (`ENUM`) — Color space to set
  """
  @spec set_working_color_space(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def set_working_color_space(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "set_working_color_space", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.set_working_color_space` to an `Impeller.Transaction`.
  """
  @spec tx_set_working_color_space(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_set_working_color_space(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "set_working_color_space", kwargs, opts)
  end

  @doc """
  Open the splash screen with release info
  """
  @spec splash(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def splash(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "splash", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.splash` to an `Impeller.Transaction`.
  """
  @spec tx_splash(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_splash(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "splash", kwargs, opts)
  end

  @doc """
  Open a window with information about Blender
  """
  @spec splash_about(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def splash_about(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "splash_about", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.splash_about` to an `Impeller.Transaction`.
  """
  @spec tx_splash_about(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_splash_about(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "splash_about", kwargs, opts)
  end

  @doc """
  Save the scene to an STL file

  ## Options

  - `:filepath` (`STRING`) — Path to file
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
  - `:display_type` (`ENUM`) (values: `"DEFAULT"`, `"LIST_VERTICAL"`, `"LIST_HORIZONTAL"`, `"THUMBNAIL"`)
  - `:sort_method` (`ENUM`)
  - `:ascii_format` (`BOOLEAN`) — Export file in ASCII format, export as binary otherwise
  - `:use_batch` (`BOOLEAN`) — Export each object to a separate file
  - `:export_selected_objects` (`BOOLEAN`) — Export only selected objects instead of all supported objects
  - `:collection` (`STRING`) — Export only objects from this collection (and its children)
  - `:global_scale` (`FLOAT`)
  - `:use_scene_unit` (`BOOLEAN`) — Apply current scene's unit (as defined by unit scale) to exported data
  - `:forward_axis` (`ENUM`) (values: `"X"`, `"Y"`, `"Z"`, `"NEGATIVE_X"`, `"NEGATIVE_Y"`, `"NEGATIVE_Z"`)
  - `:up_axis` (`ENUM`) (values: `"X"`, `"Y"`, `"Z"`, `"NEGATIVE_X"`, `"NEGATIVE_Y"`, `"NEGATIVE_Z"`)
  - `:apply_modifiers` (`BOOLEAN`) — Apply modifiers to exported meshes
  - `:evaluation_mode` (`ENUM`) — Determines properties like object visibility, modifiers etc., where they differ for Render and Viewport (values: `"DAG_EVAL_RENDER"`, `"DAG_EVAL_VIEWPORT"`)
  - `:filter_glob` (`STRING`)
  """
  @spec stl_export(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def stl_export(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "stl_export", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.stl_export` to an `Impeller.Transaction`.
  """
  @spec tx_stl_export(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_stl_export(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "stl_export", kwargs, opts)
  end

  @doc """
  Import an STL file as an object

  ## Options

  - `:filepath` (`STRING`) — Path to file
  - `:directory` (`STRING`) — Directory of the file
  - `:files` (`COLLECTION`)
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
  - `:display_type` (`ENUM`) (values: `"DEFAULT"`, `"LIST_VERTICAL"`, `"LIST_HORIZONTAL"`, `"THUMBNAIL"`)
  - `:sort_method` (`ENUM`)
  - `:global_scale` (`FLOAT`)
  - `:use_scene_unit` (`BOOLEAN`) — Apply current scene's unit (as defined by unit scale) to imported data
  - `:use_facet_normal` (`BOOLEAN`) — Use (import) facet normals (note that this will still give flat shading)
  - `:forward_axis` (`ENUM`) (values: `"X"`, `"Y"`, `"Z"`, `"NEGATIVE_X"`, `"NEGATIVE_Y"`, `"NEGATIVE_Z"`)
  - `:up_axis` (`ENUM`) (values: `"X"`, `"Y"`, `"Z"`, `"NEGATIVE_X"`, `"NEGATIVE_Y"`, `"NEGATIVE_Z"`)
  - `:use_mesh_validate` (`BOOLEAN`) — Ensure the data is valid (when disabled, data may be imported which causes crashes displaying or editing)
  - `:filter_glob` (`STRING`)
  """
  @spec stl_import(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def stl_import(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "stl_import", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.stl_import` to an `Impeller.Transaction`.
  """
  @spec tx_stl_import(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_stl_import(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "stl_import", kwargs, opts)
  end

  @doc """
  Generate system information, saved into a text file

  ## Options

  - `:filepath` (`STRING`)
  """
  @spec sysinfo(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def sysinfo(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "sysinfo", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.sysinfo` to an `Impeller.Transaction`.
  """
  @spec tx_sysinfo(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_sysinfo(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "sysinfo", kwargs, opts)
  end

  @doc """
  Look up the most appropriate tool for the given brush type and activate that

  ## Options

  - `:brush_type` (`STRING`) — Brush type identifier for which the most appropriate tool will be looked up
  - `:space_type` (`ENUM`) (values: `"EMPTY"`, `"VIEW_3D"`, `"IMAGE_EDITOR"`, `"NODE_EDITOR"`, `"SEQUENCE_EDITOR"`, `"CLIP_EDITOR"`, `"DOPESHEET_EDITOR"`, `"GRAPH_EDITOR"`)
  """
  @spec tool_set_by_brush_type(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def tool_set_by_brush_type(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "tool_set_by_brush_type", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.tool_set_by_brush_type` to an `Impeller.Transaction`.
  """
  @spec tx_tool_set_by_brush_type(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_tool_set_by_brush_type(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "tool_set_by_brush_type", kwargs, opts)
  end

  @doc """
  Set the tool by name (for key-maps)

  ## Options

  - `:name` (`STRING`) — Identifier of the tool
  - `:cycle` (`BOOLEAN`) — Cycle through tools in this group
  - `:as_fallback` (`BOOLEAN`) — Set the fallback tool instead of the primary tool
  - `:space_type` (`ENUM`) (values: `"EMPTY"`, `"VIEW_3D"`, `"IMAGE_EDITOR"`, `"NODE_EDITOR"`, `"SEQUENCE_EDITOR"`, `"CLIP_EDITOR"`, `"DOPESHEET_EDITOR"`, `"GRAPH_EDITOR"`)
  """
  @spec tool_set_by_id(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def tool_set_by_id(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "tool_set_by_id", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.tool_set_by_id` to an `Impeller.Transaction`.
  """
  @spec tx_tool_set_by_id(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_tool_set_by_id(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "tool_set_by_id", kwargs, opts)
  end

  @doc """
  Set the tool by index (for key-maps)

  ## Options

  - `:index` (`INT`)
  - `:cycle` (`BOOLEAN`) — Cycle through tools in this group
  - `:expand` (`BOOLEAN`) — Include tool subgroups
  - `:as_fallback` (`BOOLEAN`) — Set the fallback tool instead of the primary
  - `:space_type` (`ENUM`) (values: `"EMPTY"`, `"VIEW_3D"`, `"IMAGE_EDITOR"`, `"NODE_EDITOR"`, `"SEQUENCE_EDITOR"`, `"CLIP_EDITOR"`, `"DOPESHEET_EDITOR"`, `"GRAPH_EDITOR"`)
  """
  @spec tool_set_by_index(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def tool_set_by_index(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "tool_set_by_index", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.tool_set_by_index` to an `Impeller.Transaction`.
  """
  @spec tx_tool_set_by_index(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_tool_set_by_index(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "tool_set_by_index", kwargs, opts)
  end

  @doc """
  (undocumented operator)
  """
  @spec toolbar(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def toolbar(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "toolbar", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.toolbar` to an `Impeller.Transaction`.
  """
  @spec tx_toolbar(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_toolbar(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "toolbar", kwargs, opts)
  end

  @doc """
  (undocumented operator)
  """
  @spec toolbar_fallback_pie(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def toolbar_fallback_pie(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "toolbar_fallback_pie", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.toolbar_fallback_pie` to an `Impeller.Transaction`.
  """
  @spec tx_toolbar_fallback_pie(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_toolbar_fallback_pie(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "toolbar_fallback_pie", kwargs, opts)
  end

  @doc """
  Leader key like functionality for accessing tools
  """
  @spec toolbar_prompt(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def toolbar_prompt(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "toolbar_prompt", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.toolbar_prompt` to an `Impeller.Transaction`.
  """
  @spec tx_toolbar_prompt(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_toolbar_prompt(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "toolbar_prompt", kwargs, opts)
  end

  @doc """
  Open a website in the web browser

  ## Options

  - `:url` (`STRING`) — URL to open
  """
  @spec url_open(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def url_open(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "url_open", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.url_open` to an `Impeller.Transaction`.
  """
  @spec tx_url_open(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_url_open(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "url_open", kwargs, opts)
  end

  @doc """
  Open a preset website in the web browser

  ## Options

  - `:type` (`ENUM`)
  """
  @spec url_open_preset(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def url_open_preset(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "url_open_preset", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.url_open_preset` to an `Impeller.Transaction`.
  """
  @spec tx_url_open_preset(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_url_open_preset(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "url_open_preset", kwargs, opts)
  end

  @doc """
  Export current scene in a USD archive

  ## Options

  - `:filepath` (`STRING`) — Path to file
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
  - `:display_type` (`ENUM`) (values: `"DEFAULT"`, `"LIST_VERTICAL"`, `"LIST_HORIZONTAL"`, `"THUMBNAIL"`)
  - `:sort_method` (`ENUM`)
  - `:filter_glob` (`STRING`)
  - `:selected_objects_only` (`BOOLEAN`) — Only export selected objects. Unselected parents of selected objects are exported as empty transform
  - `:collection` (`STRING`)
  - `:export_animation` (`BOOLEAN`) — Export all frames in the render frame range, rather than only the current frame
  - `:incremental_frames` (`INT`) — Incrementally save after the specified number of frames to reduce peak memory usage. Incremental saves can result in longer export times and potential issues with some file synchronization services. Zero disables incremental save
  - `:export_hair` (`BOOLEAN`) — Export hair particle systems as USD curves
  - `:export_uvmaps` (`BOOLEAN`) — Include all mesh UV maps in the export
  - `:rename_uvmaps` (`BOOLEAN`) — Rename active render UV map to "st" to match USD conventions
  - `:export_mesh_colors` (`BOOLEAN`) — Include mesh color attributes in the export
  - `:export_normals` (`BOOLEAN`) — Include normals of exported meshes in the export
  - `:export_materials` (`BOOLEAN`) — Export viewport settings of materials as USD preview materials, and export material assignments as geometry subsets
  - `:export_subdivision` (`ENUM`) — Choose how subdivision modifiers will be mapped to the USD subdivision scheme during export (values: `"IGNORE"`, `"TESSELLATE"`, `"BEST_MATCH"`)
  - `:export_armatures` (`BOOLEAN`) — Export armatures and meshes with armature modifiers as USD skeletons and skinned meshes
  - `:only_deform_bones` (`BOOLEAN`) — Only export deform bones and their parents
  - `:export_shapekeys` (`BOOLEAN`) — Export shape keys as USD blend shapes
  - `:use_instancing` (`BOOLEAN`) — Export instanced objects as references in USD rather than real objects
  - `:evaluation_mode` (`ENUM`) — Determines visibility of objects, modifier settings, and other areas where there are different settings for viewport and rendering (values: `"RENDER"`, `"VIEWPORT"`)
  - `:generate_preview_surface` (`BOOLEAN`) — Generate an approximate USD Preview Surface shader representation of a Principled BSDF node network
  - `:generate_materialx_network` (`BOOLEAN`) — Generate a MaterialX network representation of the materials
  - `:convert_orientation` (`BOOLEAN`) — Convert orientation axis to a different convention to match other applications
  - `:export_global_forward_selection` (`ENUM`) (values: `"X"`, `"Y"`, `"Z"`, `"NEGATIVE_X"`, `"NEGATIVE_Y"`, `"NEGATIVE_Z"`)
  - `:export_global_up_selection` (`ENUM`) (values: `"X"`, `"Y"`, `"Z"`, `"NEGATIVE_X"`, `"NEGATIVE_Y"`, `"NEGATIVE_Z"`)
  - `:export_textures_mode` (`ENUM`) — Texture export method (values: `"KEEP"`, `"PRESERVE"`, `"NEW"`)
  - `:overwrite_textures` (`BOOLEAN`) — Overwrite existing files when exporting textures
  - `:relative_paths` (`BOOLEAN`) — Use relative paths to reference external files (i.e. textures, volumes) in USD, otherwise use absolute paths
  - `:xform_op_mode` (`ENUM`) — The type of transform operators to write (values: `"TRS"`, `"TOS"`, `"MAT"`)
  - `:root_prim_path` (`STRING`) — If set, add a transform primitive with the given path to the stage as the parent of all exported data
  - `:export_custom_properties` (`BOOLEAN`) — Export custom properties as USD attributes
  - `:custom_properties_namespace` (`STRING`) — If set, add the given namespace as a prefix to exported custom property names. This only applies to property names that do not already have a prefix (e.g., it would apply to name 'bar' but not 'foo:bar') and does not apply to blender object and data names which are always exported in the 'userProperties:blender' namespace
  - `:accessibility_label` (`STRING`) — Set the accessibility label for the exported stage's default prim
  - `:accessibility_description` (`STRING`) — Set the accessibility description for the exported stage's default prim
  - `:author_blender_name` (`BOOLEAN`) — Author USD custom attributes containing the original Blender object and object data names
  - `:convert_world_material` (`BOOLEAN`) — Convert the world material to a USD dome light. Currently works for simple materials, consisting of an environment texture connected to a background shader, with an optional vector multiply of the texture color
  - `:allow_unicode` (`BOOLEAN`) — Preserve UTF-8 encoded characters when writing USD prim and property names (requires software utilizing USD 24.03 or greater when opening the resulting files)
  - `:export_meshes` (`BOOLEAN`) — Export all meshes
  - `:export_lights` (`BOOLEAN`) — Export all lights
  - `:export_cameras` (`BOOLEAN`) — Export all cameras
  - `:export_curves` (`BOOLEAN`) — Export all curves
  - `:export_points` (`BOOLEAN`) — Export all point clouds
  - `:export_volumes` (`BOOLEAN`) — Export all volumes
  - `:triangulate_meshes` (`BOOLEAN`) — Triangulate meshes during export
  - `:quad_method` (`ENUM`) — Method for splitting the quads into triangles (values: `"BEAUTY"`, `"FIXED"`, `"FIXED_ALTERNATE"`, `"SHORTEST_DIAGONAL"`, `"LONGEST_DIAGONAL"`)
  - `:ngon_method` (`ENUM`) — Method for splitting the n-gons into triangles (values: `"BEAUTY"`, `"CLIP"`)
  - `:usdz_downscale_size` (`ENUM`) — Choose a maximum size for all exported textures (values: `"KEEP"`, `"256"`, `"512"`, `"1024"`, `"2048"`, `"4096"`, `"CUSTOM"`)
  - `:usdz_downscale_custom_size` (`INT`) — Custom size for downscaling exported textures
  - `:merge_parent_xform` (`BOOLEAN`) — Merge USD primitives with their Xform parent if possible. USD does not allow nested UsdGeomGprims, intermediary Xform prims will be defined to keep the USD file valid when encountering object hierarchies.
  - `:convert_scene_units` (`ENUM`) — Set the USD Stage meters per unit to the chosen measurement, or a custom value (values: `"METERS"`, `"KILOMETERS"`, `"CENTIMETERS"`, `"MILLIMETERS"`, `"INCHES"`, `"FEET"`, `"YARDS"`, `"CUSTOM"`)
  - `:meters_per_unit` (`FLOAT`) — Custom value for meters per unit in the USD Stage
  """
  @spec usd_export(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def usd_export(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "usd_export", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.usd_export` to an `Impeller.Transaction`.
  """
  @spec tx_usd_export(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_usd_export(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "usd_export", kwargs, opts)
  end

  @doc """
  Import USD stage into current scene

  ## Options

  - `:filepath` (`STRING`) — Path to file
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
  - `:filter_glob` (`STRING`)
  - `:scale` (`FLOAT`) — Value by which to enlarge or shrink the objects with respect to the world's origin
  - `:set_frame_range` (`BOOLEAN`) — Update the scene's start and end frame to match those of the USD archive
  - `:import_cameras` (`BOOLEAN`)
  - `:import_curves` (`BOOLEAN`)
  - `:import_lights` (`BOOLEAN`)
  - `:import_materials` (`BOOLEAN`)
  - `:import_meshes` (`BOOLEAN`)
  - `:import_volumes` (`BOOLEAN`)
  - `:import_shapes` (`BOOLEAN`)
  - `:import_skeletons` (`BOOLEAN`)
  - `:import_blendshapes` (`BOOLEAN`)
  - `:import_points` (`BOOLEAN`)
  - `:import_subdivision` (`BOOLEAN`) — Create subdivision surface modifiers based on the USD SubdivisionScheme attribute
  - `:support_scene_instancing` (`BOOLEAN`) — Import USD scene graph instances as collection instances
  - `:import_visible_only` (`BOOLEAN`) — Do not import invisible USD primitives. Only applies to primitives with a non-animated visibility attribute. Primitives with animated visibility will always be imported
  - `:create_collection` (`BOOLEAN`) — Add all imported objects to a new collection
  - `:read_mesh_uvs` (`BOOLEAN`) — Read mesh UV coordinates
  - `:read_mesh_colors` (`BOOLEAN`) — Read mesh color attributes
  - `:read_mesh_attributes` (`BOOLEAN`) — Read USD Primvars as mesh attributes
  - `:prim_path_mask` (`STRING`) — Import only the primitive at the given path and its descendants. Multiple paths may be specified in a list delimited by commas or semicolons
  - `:import_guide` (`BOOLEAN`) — Import guide geometry
  - `:import_proxy` (`BOOLEAN`) — Import proxy geometry
  - `:import_render` (`BOOLEAN`) — Import final render geometry
  - `:import_all_materials` (`BOOLEAN`) — Also import materials that are not used by any geometry. Note that when this option is false, materials referenced by geometry will still be imported
  - `:import_usd_preview` (`BOOLEAN`) — Convert UsdPreviewSurface shaders to Principled BSDF shader networks
  - `:set_material_blend` (`BOOLEAN`) — If the Import USD Preview option is enabled, the material blend method will automatically be set based on the shader's opacity and opacityThreshold inputs
  - `:light_intensity_scale` (`FLOAT`) — Scale for the intensity of imported lights
  - `:mtl_purpose` (`ENUM`) — Attempt to import materials with the given purpose. If no material with this purpose is bound to the primitive, fall back on loading any other bound material (values: `"MTL_ALL_PURPOSE"`, `"MTL_PREVIEW"`, `"MTL_FULL"`)
  - `:mtl_name_collision_mode` (`ENUM`) — Behavior when the name of an imported material conflicts with an existing material (values: `"MAKE_UNIQUE"`, `"REFERENCE_EXISTING"`)
  - `:import_textures_mode` (`ENUM`) — Behavior when importing textures from a USDZ archive (values: `"IMPORT_NONE"`, `"IMPORT_PACK"`, `"IMPORT_COPY"`)
  - `:import_textures_dir` (`STRING`) — Path to the directory where imported textures will be copied
  - `:tex_name_collision_mode` (`ENUM`) — Behavior when the name of an imported texture file conflicts with an existing file (values: `"USE_EXISTING"`, `"OVERWRITE"`)
  - `:property_import_mode` (`ENUM`) — Behavior when importing USD attributes as Blender custom properties (values: `"NONE"`, `"USER"`, `"ALL"`)
  - `:validate_meshes` (`BOOLEAN`) — Ensure the data is valid (when disabled, data may be imported which causes crashes displaying or editing)
  - `:create_world_material` (`BOOLEAN`) — Convert the first discovered USD dome light to a world background shader
  - `:import_defined_only` (`BOOLEAN`) — Import only defined USD primitives. When disabled this allows importing USD primitives which are not defined, such as those with an override specifier
  - `:merge_parent_xform` (`BOOLEAN`) — Allow USD primitives to merge with their Xform parent if they are the only child in the hierarchy
  - `:apply_unit_conversion_scale` (`BOOLEAN`) — Scale the scene objects by the USD stage's meters per unit value. This scaling is applied in addition to the value specified in the Scale option
  """
  @spec usd_import(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def usd_import(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "usd_import", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.usd_import` to an `Impeller.Transaction`.
  """
  @spec tx_usd_import(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_usd_import(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "usd_import", kwargs, opts)
  end

  @doc """
  Close the current window
  """
  @spec window_close(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def window_close(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "window_close", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.window_close` to an `Impeller.Transaction`.
  """
  @spec tx_window_close(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_window_close(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "window_close", kwargs, opts)
  end

  @doc """
  Toggle the current window full-screen
  """
  @spec window_fullscreen_toggle(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def window_fullscreen_toggle(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "window_fullscreen_toggle", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.window_fullscreen_toggle` to an `Impeller.Transaction`.
  """
  @spec tx_window_fullscreen_toggle(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_window_fullscreen_toggle(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "window_fullscreen_toggle", kwargs, opts)
  end

  @doc """
  Create a new window
  """
  @spec window_new(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def window_new(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "window_new", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.window_new` to an `Impeller.Transaction`.
  """
  @spec tx_window_new(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_window_new(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "window_new", kwargs, opts)
  end

  @doc """
  Create a new main window with its own workspace and scene selection
  """
  @spec window_new_main(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def window_new_main(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "window_new_main", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.window_new_main` to an `Impeller.Transaction`.
  """
  @spec tx_window_new_main(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_window_new_main(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "window_new_main", kwargs, opts)
  end

  @doc """
  Move/turn relative to the VR viewer or controller

  ## Options

  - `:mode` (`ENUM`) — Fly mode (values: `"FORWARD"`, `"BACK"`, `"LEFT"`, `"RIGHT"`, `"UP"`, `"DOWN"`, `"TURNLEFT"`, `"TURNRIGHT"`)
  - `:snap_turn_threshold` (`FLOAT`) — Input state threshold when using snap turn
  - `:lock_location_z` (`BOOLEAN`) — Prevent changes to viewer elevation
  - `:lock_direction` (`BOOLEAN`) — Limit movement to viewer's initial direction
  - `:speed_frame_based` (`BOOLEAN`) — Apply fixed movement deltas every update
  - `:turn_speed_factor` (`FLOAT`) — Ratio between the min and max turn speed
  - `:fly_speed_factor` (`FLOAT`) — Ratio between the min and max fly speed
  - `:speed_interpolation0` (`FLOAT`) — First cubic spline control point between min/max speeds
  - `:speed_interpolation1` (`FLOAT`) — Second cubic spline control point between min/max speeds
  - `:alt_mode` (`ENUM`) — Fly mode when hands are swapped (values: `"FORWARD"`, `"BACK"`, `"LEFT"`, `"RIGHT"`, `"UP"`, `"DOWN"`, `"TURNLEFT"`, `"TURNRIGHT"`)
  - `:alt_lock_location_z` (`BOOLEAN`) — When hands are swapped, prevent changes to viewer elevation
  - `:alt_lock_direction` (`BOOLEAN`) — When hands are swapped, limit movement to viewer's initial direction
  """
  @spec xr_navigation_fly(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def xr_navigation_fly(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "xr_navigation_fly", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.xr_navigation_fly` to an `Impeller.Transaction`.
  """
  @spec tx_xr_navigation_fly(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_xr_navigation_fly(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "xr_navigation_fly", kwargs, opts)
  end

  @doc """
  Navigate the VR scene by grabbing with controllers

  ## Options

  - `:lock_location` (`BOOLEAN`) — Prevent changes to viewer location
  - `:lock_location_z` (`BOOLEAN`) — Prevent changes to viewer elevation
  - `:lock_rotation` (`BOOLEAN`) — Prevent changes to viewer rotation
  - `:lock_rotation_z` (`BOOLEAN`) — Prevent changes to viewer up orientation
  - `:lock_scale` (`BOOLEAN`) — Prevent changes to viewer scale
  """
  @spec xr_navigation_grab(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def xr_navigation_grab(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "xr_navigation_grab", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.xr_navigation_grab` to an `Impeller.Transaction`.
  """
  @spec tx_xr_navigation_grab(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_xr_navigation_grab(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "xr_navigation_grab", kwargs, opts)
  end

  @doc """
  Reset VR navigation deltas relative to session base pose

  ## Options

  - `:location` (`BOOLEAN`) — Reset location deltas
  - `:rotation` (`BOOLEAN`) — Reset rotation deltas
  - `:scale` (`BOOLEAN`) — Reset scale deltas
  """
  @spec xr_navigation_reset(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def xr_navigation_reset(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "xr_navigation_reset", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.xr_navigation_reset` to an `Impeller.Transaction`.
  """
  @spec tx_xr_navigation_reset(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_xr_navigation_reset(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "xr_navigation_reset", kwargs, opts)
  end

  @doc """
  Swap VR navigation controls between left / right controllers
  """
  @spec xr_navigation_swap_hands(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def xr_navigation_swap_hands(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "xr_navigation_swap_hands", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.xr_navigation_swap_hands` to an `Impeller.Transaction`.
  """
  @spec tx_xr_navigation_swap_hands(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_xr_navigation_swap_hands(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "xr_navigation_swap_hands", kwargs, opts)
  end

  @doc """
  Set VR viewer location to controller raycast hit location

  ## Options

  - `:selectable_only` (`BOOLEAN`) — Only allow selectable objects to influence raycast result
  - `:force` (`FLOAT`) — Velocity force controlling the teleportation arc parabola in m/s
  - `:range` (`FLOAT`) — Time step range controlling the teleportation arc parabola
  - `:ray_line_width` (`FLOAT`) — Visual width of the teleportation ray line
  - `:destination_indicator_width` (`FLOAT`) — Visual width of the hit destination indicator
  - `:hit_color` (`FLOAT`) — Color of raycast when it succeeds
  - `:miss_color` (`FLOAT`) — Color of raycast when it misses
  - `:fallback_color` (`FLOAT`) — Color of raycast when a fallback case succeeds
  """
  @spec xr_navigation_teleport(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def xr_navigation_teleport(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "xr_navigation_teleport", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.xr_navigation_teleport` to an `Impeller.Transaction`.
  """
  @spec tx_xr_navigation_teleport(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_xr_navigation_teleport(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "xr_navigation_teleport", kwargs, opts)
  end

  @doc """
  Open a view for use with virtual reality headsets, or close it if already opened
  """
  @spec xr_session_toggle(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def xr_session_toggle(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "wm", "xr_session_toggle", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.wm.xr_session_toggle` to an `Impeller.Transaction`.
  """
  @spec tx_xr_session_toggle(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_xr_session_toggle(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "wm", "xr_session_toggle", kwargs, opts)
  end
end
