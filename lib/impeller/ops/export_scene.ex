defmodule Impeller.Ops.ExportScene do
  @moduledoc """
  Generated Impeller bindings for `bpy.ops.export_scene`.
  """

  alias Impeller.{Error, Transaction}

  @doc """
  Write a FBX file

  ## Options

  - `:filepath` (`STRING`) — Filepath used for exporting the file
  - `:check_existing` (`BOOLEAN`) — Check and warn on overwriting existing files
  - `:filter_glob` (`STRING`)
  - `:use_selection` (`BOOLEAN`) — Export selected and visible objects only
  - `:use_visible` (`BOOLEAN`) — Export visible objects only
  - `:use_active_collection` (`BOOLEAN`) — Export only objects from the active collection (and its children)
  - `:collection` (`STRING`) — Export only objects from this collection (and its children)
  - `:global_scale` (`FLOAT`) — Scale all data (Some importers do not support scaled armatures!)
  - `:apply_unit_scale` (`BOOLEAN`) — Take into account current Blender units settings (if unset, raw Blender Units values are used as-is)
  - `:apply_scale_options` (`ENUM`) — How to apply custom and units scalings in generated FBX file (Blender uses FBX scale to detect units on import, but many other applications do not handle the same way) (values: `"FBX_SCALE_NONE"`, `"FBX_SCALE_UNITS"`, `"FBX_SCALE_CUSTOM"`, `"FBX_SCALE_ALL"`)
  - `:use_space_transform` (`BOOLEAN`) — Apply global space transform to the object rotations. When disabled only the axis space is written to the file and all object transforms are left as-is
  - `:bake_space_transform` (`BOOLEAN`) — Bake space transform into object data, avoids getting unwanted rotations to objects when target space is not aligned with Blender's space (WARNING! experimental option, use at own risk, known to be broken with armatures/animations)
  - `:object_types` (`ENUM`) — Which kind of object to export (values: `"EMPTY"`, `"CAMERA"`, `"LIGHT"`, `"ARMATURE"`, `"MESH"`, `"OTHER"`)
  - `:use_mesh_modifiers` (`BOOLEAN`) — Apply modifiers to mesh objects (except Armature ones) - WARNING: prevents exporting shape keys
  - `:use_mesh_modifiers_render` (`BOOLEAN`) — Use render settings when applying modifiers to mesh objects (DISABLED in Blender 2.8)
  - `:mesh_smooth_type` (`ENUM`) — Export smoothing information (prefer 'Normals Only' option if your target importer understands custom normals) (values: `"OFF"`, `"FACE"`, `"EDGE"`, `"SMOOTH_GROUP"`)
  - `:colors_type` (`ENUM`) — Export vertex color attributes (values: `"NONE"`, `"SRGB"`, `"LINEAR"`)
  - `:prioritize_active_color` (`BOOLEAN`) — Make sure active color will be exported first. Could be important since some other software can discard other color attributes besides the first one
  - `:use_subsurf` (`BOOLEAN`) — Export the last Catmull-Rom subdivision modifier as FBX subdivision (does not apply the modifier even if 'Apply Modifiers' is enabled)
  - `:use_mesh_edges` (`BOOLEAN`) — Export loose edges (as two-vertices polygons)
  - `:use_tspace` (`BOOLEAN`) — Add binormal and tangent vectors, together with normal they form the tangent space (will only work correctly with tris/quads only meshes!)
  - `:use_triangles` (`BOOLEAN`) — Convert all faces to triangles
  - `:use_custom_props` (`BOOLEAN`) — Export custom properties
  - `:add_leaf_bones` (`BOOLEAN`) — Append a final bone to the end of each chain to specify last bone length (use this when you intend to edit the armature from exported data)
  - `:primary_bone_axis` (`ENUM`) (values: `"X"`, `"Y"`, `"Z"`, `"-X"`, `"-Y"`, `"-Z"`)
  - `:secondary_bone_axis` (`ENUM`) (values: `"X"`, `"Y"`, `"Z"`, `"-X"`, `"-Y"`, `"-Z"`)
  - `:use_armature_deform_only` (`BOOLEAN`) — Only write deforming bones (and non-deforming ones when they have deforming children)
  - `:armature_nodetype` (`ENUM`) — FBX type of node (object) used to represent Blender's armatures (use the Null type unless you experience issues with the other app, as other choices may not import back perfectly into Blender...) (values: `"NULL"`, `"ROOT"`, `"LIMBNODE"`)
  - `:bake_anim` (`BOOLEAN`) — Export baked keyframe animation
  - `:bake_anim_use_all_bones` (`BOOLEAN`) — Force exporting at least one key of animation for all bones (needed with some target applications, like UE4)
  - `:bake_anim_use_nla_strips` (`BOOLEAN`) — Export each non-muted NLA strip as a separated FBX's AnimStack, if any, instead of global scene animation
  - `:bake_anim_use_all_actions` (`BOOLEAN`) — Export each action as a separated FBX's AnimStack, instead of global scene animation (note that animated objects will get all actions compatible with them, others will get no animation at all)
  - `:bake_anim_force_startend_keying` (`BOOLEAN`) — Always add a keyframe at start and end of actions for animated channels
  - `:bake_anim_step` (`FLOAT`) — How often to evaluate animated values (in frames)
  - `:bake_anim_simplify_factor` (`FLOAT`) — How much to simplify baked values (0.0 to disable, the higher the more simplified)
  - `:path_mode` (`ENUM`) — Method used to reference paths (values: `"AUTO"`, `"ABSOLUTE"`, `"RELATIVE"`, `"MATCH"`, `"STRIP"`, `"COPY"`)
  - `:embed_textures` (`BOOLEAN`) — Embed textures in FBX binary file (only for "Copy" path mode!)
  - `:batch_mode` (`ENUM`) (values: `"OFF"`, `"SCENE"`, `"COLLECTION"`, `"SCENE_COLLECTION"`, `"ACTIVE_SCENE_COLLECTION"`)
  - `:use_batch_own_dir` (`BOOLEAN`) — Create a dir for each exported file
  - `:use_metadata` (`BOOLEAN`)
  - `:axis_forward` (`ENUM`) (values: `"X"`, `"Y"`, `"Z"`, `"-X"`, `"-Y"`, `"-Z"`)
  - `:axis_up` (`ENUM`) (values: `"X"`, `"Y"`, `"Z"`, `"-X"`, `"-Y"`, `"-Z"`)
  """
  @spec fbx(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def fbx(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "export_scene", "fbx", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.export_scene.fbx` to an `Impeller.Transaction`.
  """
  @spec tx_fbx(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_fbx(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "export_scene", "fbx", kwargs, opts)
  end

  @doc """
  Export scene as glTF 2.0 file

  ## Options

  - `:filepath` (`STRING`) — Filepath used for exporting the file
  - `:check_existing` (`BOOLEAN`) — Check and warn on overwriting existing files
  - `:export_import_convert_lighting_mode` (`ENUM`) — Optional backwards compatibility for non-standard render engines. Applies to lights (values: `"SPEC"`, `"COMPAT"`, `"RAW"`)
  - `:gltf_export_id` (`STRING`) — Identifier of caller (in case of add-on calling this exporter). Can be useful in case of Extension added by other add-ons
  - `:export_use_gltfpack` (`BOOLEAN`) — Use gltfpack to simplify the mesh and/or compress its textures
  - `:export_gltfpack_tc` (`BOOLEAN`) — Convert all textures to KTX2 with BasisU supercompression
  - `:export_gltfpack_tq` (`INT`) — Texture encoding quality
  - `:export_gltfpack_si` (`FLOAT`) — Simplify meshes targeting triangle count ratio
  - `:export_gltfpack_sa` (`BOOLEAN`) — Aggressively simplify to the target ratio disregarding quality
  - `:export_gltfpack_slb` (`BOOLEAN`) — Lock border vertices during simplification to avoid gaps on connected meshes
  - `:export_gltfpack_vp` (`INT`) — Use N-bit quantization for positions
  - `:export_gltfpack_vt` (`INT`) — Use N-bit quantization for texture coordinates
  - `:export_gltfpack_vn` (`INT`) — Use N-bit quantization for normals and tangents
  - `:export_gltfpack_vc` (`INT`) — Use N-bit quantization for colors
  - `:export_gltfpack_vpi` (`ENUM`) — Type to use for vertex position attributes (values: `"Integer"`, `"Normalized"`, `"Floating-point"`)
  - `:export_gltfpack_noq` (`BOOLEAN`) — Disable quantization; produces much larger glTF files with no extensions
  - `:export_gltfpack_kn` (`BOOLEAN`) — Restrict some optimization to keep named nodes and meshes attached to named nodes so that named nodes can be transformed externally
  - `:export_format` (`ENUM`) — Output format. Binary is most efficient, but JSON may be easier to edit later
  - `:ui_tab` (`ENUM`) — Export setting categories (values: `"GENERAL"`, `"MESHES"`, `"OBJECTS"`, `"ANIMATION"`)
  - `:export_copyright` (`STRING`) — Legal rights and conditions for the model
  - `:export_image_format` (`ENUM`) — Output format for images. PNG is lossless and generally preferred, but JPEG might be preferable for web applications due to the smaller file size. Alternatively they can be omitted if they are not needed (values: `"AUTO"`, `"JPEG"`, `"WEBP"`, `"NONE"`)
  - `:export_image_add_webp` (`BOOLEAN`) — Creates WebP textures for every texture. For already WebP textures, nothing happens
  - `:export_image_webp_fallback` (`BOOLEAN`) — For all WebP textures, create a PNG fallback texture
  - `:export_texture_dir` (`STRING`) — Folder to place texture files in. Relative to the .gltf file
  - `:export_jpeg_quality` (`INT`) — Quality of JPEG export
  - `:export_image_quality` (`INT`) — Quality of image export
  - `:export_keep_originals` (`BOOLEAN`) — Keep original textures files if possible. WARNING: if you use more than one texture, where pbr standard requires only one, only one texture will be used. This can lead to unexpected results
  - `:export_texcoords` (`BOOLEAN`) — Export UVs (texture coordinates) with meshes
  - `:export_normals` (`BOOLEAN`) — Export vertex normals with meshes
  - `:export_gn_mesh` (`BOOLEAN`) — Export Geometry nodes instance meshes
  - `:export_meshopt_compression_enable` (`BOOLEAN`) — Compress mesh using Meshopt
  - `:export_meshopt_extension` (`ENUM`) — Extension to use for meshopt compression (values: `"EXT_meshopt_compression"`, `"KHR_meshopt_compression"`)
  - `:export_draco_mesh_compression_enable` (`BOOLEAN`) — Compress mesh using Draco
  - `:export_draco_mesh_compression_level` (`INT`) — Compression level (0 = most speed, 6 = most compression, higher values currently not supported)
  - `:export_draco_position_quantization` (`INT`) — Quantization bits for position values (0 = no quantization)
  - `:export_draco_normal_quantization` (`INT`) — Quantization bits for normal values (0 = no quantization)
  - `:export_draco_texcoord_quantization` (`INT`) — Quantization bits for texture coordinate values (0 = no quantization)
  - `:export_draco_color_quantization` (`INT`) — Quantization bits for color values (0 = no quantization)
  - `:export_draco_generic_quantization` (`INT`) — Quantization bits for generic values like weights or joints (0 = no quantization)
  - `:export_tangents` (`BOOLEAN`) — Export vertex tangents with meshes
  - `:export_materials` (`ENUM`) — Export materials (values: `"EXPORT"`, `"PLACEHOLDER"`, `"VIEWPORT"`, `"NONE"`)
  - `:export_unused_images` (`BOOLEAN`) — Export images not assigned to any material
  - `:export_unused_textures` (`BOOLEAN`) — Export image texture nodes not assigned to any material. This feature is not standard and needs an external extension to be included in the glTF file
  - `:export_vertex_color` (`ENUM`) — How to export vertex color (values: `"MATERIAL"`, `"ACTIVE"`, `"NAME"`, `"NONE"`)
  - `:export_vertex_color_name` (`STRING`) — Name of vertex color to export
  - `:export_all_vertex_colors` (`BOOLEAN`) — Export all vertex colors, even if not used by any material. If no Vertex Color is used in the mesh materials, a fake COLOR_0 will be created, in order to keep material unchanged
  - `:export_active_vertex_color_when_no_material` (`BOOLEAN`) — When there is no material on object, export active vertex color
  - `:export_attributes` (`BOOLEAN`) — Export Attributes (when starting with underscore)
  - `:use_mesh_edges` (`BOOLEAN`) — Export loose edges as lines, using the material from the first material slot
  - `:use_mesh_vertices` (`BOOLEAN`) — Export loose points as glTF points, using the material from the first material slot
  - `:export_cameras` (`BOOLEAN`) — Export cameras
  - `:use_selection` (`BOOLEAN`) — Export selected objects only
  - `:use_visible` (`BOOLEAN`) — Export visible objects only
  - `:use_renderable` (`BOOLEAN`) — Export renderable objects only
  - `:use_active_collection_with_nested` (`BOOLEAN`) — Include active collection and nested collections
  - `:use_active_collection` (`BOOLEAN`) — Export objects in the active collection only
  - `:use_active_scene` (`BOOLEAN`) — Export active scene only
  - `:collection` (`STRING`) — Export only objects from this collection (and its children)
  - `:at_collection_center` (`BOOLEAN`) — Export at Collection center of mass of root objects of the collection
  - `:export_extras` (`BOOLEAN`) — Export custom properties as glTF extras
  - `:export_yup` (`BOOLEAN`) — Export using glTF convention, +Y up
  - `:export_apply` (`BOOLEAN`) — Apply modifiers (excluding Armatures) to mesh objects -WARNING: prevents exporting shape keys
  - `:export_shared_accessors` (`BOOLEAN`) — Export Primitives using shared accessors for attributes
  - `:export_animations` (`BOOLEAN`) — Exports active actions and NLA tracks as glTF animations
  - `:export_frame_range` (`BOOLEAN`) — Clips animations to selected playback range
  - `:export_frame_step` (`INT`) — How often to evaluate animated values (in frames)
  - `:export_force_sampling` (`BOOLEAN`) — Apply sampling to all animations
  - `:export_sampling_interpolation_fallback` (`ENUM`) — Interpolation fallback for sampled animations, when the property is not keyed (values: `"LINEAR"`, `"STEP"`)
  - `:export_pointer_animation` (`BOOLEAN`) — Export material, Light & Camera animation as Animation Pointer. Available only for baked animation mode 'NLA Tracks' and 'Scene'
  - `:export_animation_mode` (`ENUM`) — Export Animation mode (values: `"ACTIONS"`, `"ACTIVE_ACTIONS"`, `"BROADCAST"`, `"NLA_TRACKS"`, `"SCENE"`)
  - `:export_nla_strips_merged_animation_name` (`STRING`) — Name of single glTF animation to be exported
  - `:export_def_bones` (`BOOLEAN`) — Export Deformation bones only
  - `:export_hierarchy_flatten_bones` (`BOOLEAN`) — Flatten Bone Hierarchy. Useful in case of non decomposable transformation matrix
  - `:export_hierarchy_flatten_objs` (`BOOLEAN`) — Flatten Object Hierarchy. Useful in case of non decomposable transformation matrix
  - `:export_armature_object_remove` (`BOOLEAN`) — Remove Armature object if possible. If Armature has multiple root bones, object will not be removed
  - `:export_leaf_bone` (`BOOLEAN`) — Append a final bone to the end of each chain to specify last bone length (use this when you intend to edit the armature from exported data)
  - `:export_optimize_animation_size` (`BOOLEAN`) — Reduce exported file size by removing duplicate keyframes
  - `:export_optimize_animation_keep_anim_armature` (`BOOLEAN`) — If all keyframes are identical in a rig, force keeping the minimal animation. When off, all possible channels for the bones will be exported, even if empty (minimal animation, 2 keyframes)
  - `:export_optimize_animation_keep_anim_object` (`BOOLEAN`) — If all keyframes are identical for object transformations, force keeping the minimal animation
  - `:export_optimize_disable_viewport` (`BOOLEAN`) — When exporting animations, disable viewport for other objects, for performance
  - `:export_negative_frame` (`ENUM`) — Negative Frames are slid or cropped (values: `"SLIDE"`, `"CROP"`)
  - `:export_anim_slide_to_zero` (`BOOLEAN`) — Set all glTF animation starting at 0.0s. Can be useful for looping animations
  - `:export_bake_animation` (`BOOLEAN`) — Force exporting animation on every object. Can be useful when using constraints or driver. Also useful when exporting only selection
  - `:export_merge_animation` (`ENUM`) — Merge Animations (values: `"NLA_TRACK"`, `"ACTION"`, `"NONE"`)
  - `:export_anim_single_armature` (`BOOLEAN`) — Export all actions, bound to a single armature. WARNING: Option does not support exports including multiple armatures
  - `:export_reset_pose_bones` (`BOOLEAN`) — Reset pose bones between each action exported. This is needed when some bones are not keyed on some animations
  - `:export_current_frame` (`BOOLEAN`) — Export the scene in the current animation frame. When off, frame 0 is used as rest transformations for objects
  - `:export_rest_position_armature` (`BOOLEAN`) — Export armatures using rest position as joints' rest pose. When off, current frame pose is used as rest pose
  - `:export_anim_scene_split_object` (`BOOLEAN`) — Export Scene as seen in Viewport, But split animation by Object
  - `:export_skins` (`BOOLEAN`) — Export skinning (armature) data
  - `:export_influence_nb` (`INT`) — Choose how many Bone influences to export
  - `:export_all_influences` (`BOOLEAN`) — Allow export of all joint vertex influences. Models may appear incorrectly in many viewers
  - `:export_morph` (`BOOLEAN`) — Export shape keys (morph targets)
  - `:export_morph_normal` (`BOOLEAN`) — Export vertex normals with shape keys (morph targets)
  - `:export_morph_tangent` (`BOOLEAN`) — Export vertex tangents with shape keys (morph targets)
  - `:export_morph_animation` (`BOOLEAN`) — Export shape keys animations (morph targets)
  - `:export_morph_reset_sk_data` (`BOOLEAN`) — Reset shape keys between each action exported. This is needed when some SK channels are not keyed on some animations
  - `:export_lights` (`BOOLEAN`) — Export directional, point, and spot lights. Uses "KHR_lights_punctual" glTF extension
  - `:export_try_sparse_sk` (`BOOLEAN`) — Try using Sparse Accessor if it saves space
  - `:export_try_omit_sparse_sk` (`BOOLEAN`) — Omitting Sparse Accessor if data is empty
  - `:export_gpu_instances` (`BOOLEAN`) — Export using EXT_mesh_gpu_instancing. Limited to children of a given Empty. Multiple materials might be omitted
  - `:export_action_filter` (`BOOLEAN`) — Filter Actions to be exported
  - `:export_convert_animation_pointer` (`BOOLEAN`) — Export TRS and weights as Animation Pointer. Using KHR_animation_pointer extension
  - `:export_nla_strips` (`BOOLEAN`) — When on, multiple actions become part of the same glTF animation if they're pushed onto NLA tracks with the same name. When off, all the currently assigned actions become one glTF animation
  - `:export_original_specular` (`BOOLEAN`) — Export original glTF PBR Specular, instead of Blender Principled Shader Specular
  - `:will_save_settings` (`BOOLEAN`) — Store glTF export settings in the Blender project
  - `:export_hierarchy_full_collections` (`BOOLEAN`) — Export full hierarchy, including intermediate collections
  - `:export_extra_animations` (`BOOLEAN`) — Export additional animations. This feature is not standard and needs an external extension to be included in the glTF file
  - `:export_loglevel` (`INT`) — Log Level
  - `:filter_glob` (`STRING`)
  """
  @spec gltf(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def gltf(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "export_scene", "gltf", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.export_scene.gltf` to an `Impeller.Transaction`.
  """
  @spec tx_gltf(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_gltf(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "export_scene", "gltf", kwargs, opts)
  end
end
