defmodule Impeller.Ops.Mesh do
  @moduledoc """
  Generated Impeller bindings for `bpy.ops.mesh`.
  """

  alias Impeller.{Error, Transaction}

  @doc """
  Set values of the active attribute for selected elements

  ## Options

  - `:value_float` (`FLOAT`)
  - `:value_float_vector_2d` (`FLOAT`)
  - `:value_float_vector_3d` (`FLOAT`)
  - `:value_float_vector_4d` (`FLOAT`)
  - `:value_int` (`INT`)
  - `:value_int_vector_2d` (`INT`)
  - `:value_color` (`FLOAT`)
  - `:value_bool` (`BOOLEAN`)
  """
  @spec attribute_set(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def attribute_set(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "attribute_set", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.attribute_set` to an `Impeller.Transaction`.
  """
  @spec tx_attribute_set(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_attribute_set(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "attribute_set", kwargs, opts)
  end

  @doc """
  Average custom normals of selected vertices

  ## Options

  - `:average_type` (`ENUM`) — Averaging method (values: `"CUSTOM_NORMAL"`, `"FACE_AREA"`, `"CORNER_ANGLE"`)
  - `:weight` (`INT`) — Weight applied per face
  - `:threshold` (`FLOAT`) — Threshold value for different weights to be considered equal
  """
  @spec average_normals(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def average_normals(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "average_normals", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.average_normals` to an `Impeller.Transaction`.
  """
  @spec tx_average_normals(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_average_normals(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "average_normals", kwargs, opts)
  end

  @doc """
  Rearrange some faces to try to get less degenerated geometry

  ## Options

  - `:angle_limit` (`FLOAT`) — Angle limit
  """
  @spec beautify_fill(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def beautify_fill(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "beautify_fill", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.beautify_fill` to an `Impeller.Transaction`.
  """
  @spec tx_beautify_fill(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_beautify_fill(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "beautify_fill", kwargs, opts)
  end

  @doc """
  Cut into selected items at an angle to create bevel or chamfer

  ## Options

  - `:offset_type` (`ENUM`) — The method for determining the size of the bevel (values: `"OFFSET"`, `"WIDTH"`, `"DEPTH"`, `"PERCENT"`, `"ABSOLUTE"`)
  - `:offset` (`FLOAT`) — Bevel amount
  - `:profile_type` (`ENUM`) — The type of shape used to rebuild a beveled section (values: `"SUPERELLIPSE"`, `"CUSTOM"`)
  - `:offset_pct` (`FLOAT`) — Bevel amount for percentage method
  - `:segments` (`INT`) — Segments for curved edge
  - `:profile` (`FLOAT`) — Controls profile shape (0.5 = round)
  - `:affect` (`ENUM`) — Affect edges or vertices (values: `"VERTICES"`, `"EDGES"`)
  - `:clamp_overlap` (`BOOLEAN`) — Do not allow beveled edges/vertices to overlap each other
  - `:loop_slide` (`BOOLEAN`) — Prefer sliding along edges to even widths
  - `:mark_seam` (`BOOLEAN`) — Preserve seams along beveled edges
  - `:mark_sharp` (`BOOLEAN`) — Preserve sharp edges along beveled edges
  - `:material` (`INT`) — Material for bevel faces (-1 means use adjacent faces)
  - `:harden_normals` (`BOOLEAN`) — Match normals of new faces to adjacent faces
  - `:face_strength_mode` (`ENUM`) — Whether to set face strength, and which faces to set face strength on (values: `"NONE"`, `"NEW"`, `"AFFECTED"`, `"ALL"`)
  - `:miter_outer` (`ENUM`) — Pattern to use for outside of miters (values: `"SHARP"`, `"PATCH"`, `"ARC"`)
  - `:miter_inner` (`ENUM`) — Pattern to use for inside of miters (values: `"SHARP"`, `"ARC"`)
  - `:spread` (`FLOAT`) — Amount to spread arcs for arc inner miters
  - `:vmesh_method` (`ENUM`) — The method to use to create meshes at intersections (values: `"ADJ"`, `"CUTOFF"`)
  - `:release_confirm` (`BOOLEAN`)
  """
  @spec bevel(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def bevel(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "bevel", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.bevel` to an `Impeller.Transaction`.
  """
  @spec tx_bevel(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_bevel(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "bevel", kwargs, opts)
  end

  @doc """
  Cut geometry along a plane (click-drag to define plane)

  ## Options

  - `:plane_co` (`FLOAT`) — A point on the plane
  - `:plane_no` (`FLOAT`) — The direction the plane points
  - `:use_fill` (`BOOLEAN`) — Fill in the cut
  - `:clear_inner` (`BOOLEAN`) — Remove geometry behind the plane
  - `:clear_outer` (`BOOLEAN`) — Remove geometry in front of the plane
  - `:threshold` (`FLOAT`) — Preserves the existing geometry along the cut plane
  - `:xstart` (`INT`)
  - `:xend` (`INT`)
  - `:ystart` (`INT`)
  - `:yend` (`INT`)
  - `:flip` (`BOOLEAN`)
  - `:cursor` (`INT`) — Mouse cursor style to use during the modal operator
  """
  @spec bisect(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def bisect(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "bisect", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.bisect` to an `Impeller.Transaction`.
  """
  @spec tx_bisect(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_bisect(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "bisect", kwargs, opts)
  end

  @doc """
  Blend in shape from a shape key

  ## Options

  - `:shape` (`ENUM`) — Shape key to use for blending
  - `:blend` (`FLOAT`) — Blending factor
  - `:add` (`BOOLEAN`) — Add rather than blend between shapes
  """
  @spec blend_from_shape(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def blend_from_shape(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "blend_from_shape", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.blend_from_shape` to an `Impeller.Transaction`.
  """
  @spec tx_blend_from_shape(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_blend_from_shape(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "blend_from_shape", kwargs, opts)
  end

  @doc """
  Create a bridge of faces between two or more selected edge loops

  ## Options

  - `:type` (`ENUM`) — Method of bridging multiple loops (values: `"SINGLE"`, `"CLOSED"`, `"PAIRS"`)
  - `:use_merge` (`BOOLEAN`) — Merge rather than creating faces
  - `:merge_factor` (`FLOAT`)
  - `:twist_offset` (`INT`) — Twist offset for closed loops
  - `:number_cuts` (`INT`)
  - `:interpolation` (`ENUM`) — Interpolation method (values: `"LINEAR"`, `"PATH"`, `"SURFACE"`)
  - `:smoothness` (`FLOAT`) — Smoothness factor
  - `:profile_shape_factor` (`FLOAT`) — How much intermediary new edges are shrunk/expanded
  - `:profile_shape` (`ENUM`) — Shape of the profile (values: `"SMOOTH"`, `"SPHERE"`, `"ROOT"`, `"INVERSE_SQUARE"`, `"SHARP"`, `"LINEAR"`)
  """
  @spec bridge_edge_loops(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def bridge_edge_loops(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "bridge_edge_loops", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.bridge_edge_loops` to an `Impeller.Transaction`.
  """
  @spec tx_bridge_edge_loops(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_bridge_edge_loops(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "bridge_edge_loops", kwargs, opts)
  end

  @doc """
  Shape selected geometry into a circle

  ## Options

  - `:factor` (`FLOAT`) — Circularization factor
  - `:fit_method` (`ENUM`) — Method used for fitting a circle to the vertices (values: `"LEAST_SQUARE"`, `"CONTRACT"`)
  - `:angle` (`FLOAT`) — Rotate the circle
  - `:use_custom_radius` (`BOOLEAN`) — Enable custom radius
  - `:custom_radius` (`FLOAT`) — Radius of the circle
  - `:regular` (`BOOLEAN`) — Distribute vertices at constant distances along the circle, otherwise preserves original spacing
  - `:flatten` (`FLOAT`) — Flatten the circle, instead of projecting it on the mesh
  - `:lock` (`BOOLEAN`) — Lock editing of the axis
  """
  @spec circularize(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def circularize(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "circularize", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.circularize` to an `Impeller.Transaction`.
  """
  @spec tx_circularize(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_circularize(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "circularize", kwargs, opts)
  end

  @doc """
  Flip direction of face corner color attribute inside faces
  """
  @spec colors_reverse(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def colors_reverse(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "colors_reverse", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.colors_reverse` to an `Impeller.Transaction`.
  """
  @spec tx_colors_reverse(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_colors_reverse(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "colors_reverse", kwargs, opts)
  end

  @doc """
  Rotate face corner color attribute inside faces

  ## Options

  - `:use_ccw` (`BOOLEAN`)
  """
  @spec colors_rotate(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def colors_rotate(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "colors_rotate", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.colors_rotate` to an `Impeller.Transaction`.
  """
  @spec tx_colors_rotate(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_colors_rotate(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "colors_rotate", kwargs, opts)
  end

  @doc """
  Enclose selected vertices in a convex polyhedron

  ## Options

  - `:delete_unused` (`BOOLEAN`) — Delete selected elements that are not used by the hull
  - `:use_existing_faces` (`BOOLEAN`) — Skip hull triangles that are covered by a pre-existing face
  - `:make_holes` (`BOOLEAN`) — Delete selected faces that are used by the hull
  - `:join_triangles` (`BOOLEAN`) — Merge adjacent triangles into quads
  - `:face_threshold` (`FLOAT`) — Face angle limit
  - `:shape_threshold` (`FLOAT`) — Shape angle limit
  - `:topology_influence` (`FLOAT`) — How much to prioritize regular grids of quads as well as quads that touch existing quads
  - `:uvs` (`BOOLEAN`)
  - `:vcols` (`BOOLEAN`)
  - `:seam` (`BOOLEAN`)
  - `:sharp` (`BOOLEAN`)
  - `:materials` (`BOOLEAN`)
  - `:deselect_joined` (`BOOLEAN`) — Only select remaining triangles that were not merged
  """
  @spec convex_hull(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def convex_hull(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "convex_hull", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.convex_hull` to an `Impeller.Transaction`.
  """
  @spec tx_convex_hull(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_convex_hull(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "convex_hull", kwargs, opts)
  end

  @doc """
  Add a custom normals layer, if none exists yet
  """
  @spec customdata_custom_splitnormals_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def customdata_custom_splitnormals_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "customdata_custom_splitnormals_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.customdata_custom_splitnormals_add` to an `Impeller.Transaction`.
  """
  @spec tx_customdata_custom_splitnormals_add(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_customdata_custom_splitnormals_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "customdata_custom_splitnormals_add", kwargs, opts)
  end

  @doc """
  Remove the custom normals layer, if it exists
  """
  @spec customdata_custom_splitnormals_clear(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def customdata_custom_splitnormals_clear(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "customdata_custom_splitnormals_clear", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.customdata_custom_splitnormals_clear` to an `Impeller.Transaction`.
  """
  @spec tx_customdata_custom_splitnormals_clear(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_customdata_custom_splitnormals_clear(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "customdata_custom_splitnormals_clear", kwargs, opts)
  end

  @doc """
  Clear sculpt face set data from the mesh
  """
  @spec customdata_face_sets_clear(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def customdata_face_sets_clear(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "customdata_face_sets_clear", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.customdata_face_sets_clear` to an `Impeller.Transaction`.
  """
  @spec tx_customdata_face_sets_clear(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_customdata_face_sets_clear(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "customdata_face_sets_clear", kwargs, opts)
  end

  @doc """
  Clear vertex sculpt masking data from the mesh
  """
  @spec customdata_mask_clear(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def customdata_mask_clear(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "customdata_mask_clear", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.customdata_mask_clear` to an `Impeller.Transaction`.
  """
  @spec tx_customdata_mask_clear(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_customdata_mask_clear(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "customdata_mask_clear", kwargs, opts)
  end

  @doc """
  Add a vertex skin layer
  """
  @spec customdata_skin_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def customdata_skin_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "customdata_skin_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.customdata_skin_add` to an `Impeller.Transaction`.
  """
  @spec tx_customdata_skin_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_customdata_skin_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "customdata_skin_add", kwargs, opts)
  end

  @doc """
  Clear vertex skin layer
  """
  @spec customdata_skin_clear(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def customdata_skin_clear(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "customdata_skin_clear", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.customdata_skin_clear` to an `Impeller.Transaction`.
  """
  @spec tx_customdata_skin_clear(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_customdata_skin_clear(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "customdata_skin_clear", kwargs, opts)
  end

  @doc """
  Simplify geometry by collapsing edges

  ## Options

  - `:ratio` (`FLOAT`)
  - `:use_vertex_group` (`BOOLEAN`) — Use active vertex group as an influence
  - `:vertex_group_factor` (`FLOAT`) — Vertex group strength
  - `:invert_vertex_group` (`BOOLEAN`) — Invert vertex group influence
  - `:use_symmetry` (`BOOLEAN`) — Maintain symmetry on an axis
  - `:symmetry_axis` (`ENUM`) — Axis of symmetry (values: `"X"`, `"Y"`, `"Z"`)
  """
  @spec decimate(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def decimate(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "decimate", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.decimate` to an `Impeller.Transaction`.
  """
  @spec tx_decimate(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_decimate(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "decimate", kwargs, opts)
  end

  @doc """
  Delete selected vertices, edges or faces

  ## Options

  - `:type` (`ENUM`) — Method used for deleting mesh data (values: `"VERT"`, `"EDGE"`, `"FACE"`, `"EDGE_FACE"`, `"ONLY_FACE"`)
  """
  @spec delete(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def delete(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "delete", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.delete` to an `Impeller.Transaction`.
  """
  @spec tx_delete(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_delete(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "delete", kwargs, opts)
  end

  @doc """
  Delete an edge loop by merging the faces on each side

  ## Options

  - `:use_face_split` (`BOOLEAN`) — Split off face corners to maintain surrounding geometry
  """
  @spec delete_edgeloop(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def delete_edgeloop(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "delete_edgeloop", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.delete_edgeloop` to an `Impeller.Transaction`.
  """
  @spec tx_delete_edgeloop(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_delete_edgeloop(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "delete_edgeloop", kwargs, opts)
  end

  @doc """
  Delete loose vertices, edges or faces

  ## Options

  - `:use_verts` (`BOOLEAN`) — Remove loose vertices
  - `:use_edges` (`BOOLEAN`) — Remove loose edges
  - `:use_faces` (`BOOLEAN`) — Remove loose faces
  """
  @spec delete_loose(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def delete_loose(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "delete_loose", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.delete_loose` to an `Impeller.Transaction`.
  """
  @spec tx_delete_loose(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_delete_loose(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "delete_loose", kwargs, opts)
  end

  @doc """
  Dissolve zero area faces and zero length edges

  ## Options

  - `:threshold` (`FLOAT`) — Maximum distance between elements to merge
  """
  @spec dissolve_degenerate(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def dissolve_degenerate(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "dissolve_degenerate", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.dissolve_degenerate` to an `Impeller.Transaction`.
  """
  @spec tx_dissolve_degenerate(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_dissolve_degenerate(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "dissolve_degenerate", kwargs, opts)
  end

  @doc """
  Dissolve edges, merging faces

  ## Options

  - `:use_verts` (`BOOLEAN`) — Dissolve remaining vertices which connect to only two edges
  - `:angle_threshold` (`FLOAT`) — Remaining vertices which separate edge pairs are preserved if their edge angle exceeds this threshold.
  - `:use_face_split` (`BOOLEAN`) — Split off face corners to maintain surrounding geometry
  - `:use_preserve_quads` (`BOOLEAN`) — When dissolving the edge between two triangles, don't dissolve vertices
  """
  @spec dissolve_edges(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def dissolve_edges(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "dissolve_edges", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.dissolve_edges` to an `Impeller.Transaction`.
  """
  @spec tx_dissolve_edges(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_dissolve_edges(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "dissolve_edges", kwargs, opts)
  end

  @doc """
  Dissolve faces

  ## Options

  - `:use_verts` (`BOOLEAN`) — Dissolve remaining vertices which connect to only two edges
  """
  @spec dissolve_faces(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def dissolve_faces(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "dissolve_faces", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.dissolve_faces` to an `Impeller.Transaction`.
  """
  @spec tx_dissolve_faces(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_dissolve_faces(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "dissolve_faces", kwargs, opts)
  end

  @doc """
  Dissolve selected edges and vertices, limited by the angle of surrounding geometry

  ## Options

  - `:angle_limit` (`FLOAT`) — Angle limit
  - `:use_dissolve_boundaries` (`BOOLEAN`) — Dissolve all vertices in between face boundaries
  - `:delimit` (`ENUM`) — Delimit dissolve operation (values: `"NORMAL"`, `"MATERIAL"`, `"SEAM"`, `"SHARP"`, `"UV"`)
  """
  @spec dissolve_limited(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def dissolve_limited(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "dissolve_limited", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.dissolve_limited` to an `Impeller.Transaction`.
  """
  @spec tx_dissolve_limited(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_dissolve_limited(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "dissolve_limited", kwargs, opts)
  end

  @doc """
  Dissolve geometry based on the selection mode

  ## Options

  - `:use_verts` (`BOOLEAN`) — Dissolve remaining vertices which connect to only two edges
  - `:angle_threshold` (`FLOAT`) — Remaining vertices which separate edge pairs are preserved if their edge angle exceeds this threshold.
  - `:use_preserve_quads` (`BOOLEAN`) — When dissolving the edge between two triangles, don't dissolve vertices
  - `:use_face_split` (`BOOLEAN`) — Split off face corners to maintain surrounding geometry
  - `:use_boundary_tear` (`BOOLEAN`) — Split off face corners instead of merging faces
  """
  @spec dissolve_mode(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def dissolve_mode(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "dissolve_mode", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.dissolve_mode` to an `Impeller.Transaction`.
  """
  @spec tx_dissolve_mode(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_dissolve_mode(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "dissolve_mode", kwargs, opts)
  end

  @doc """
  Dissolve vertices, merge edges and faces

  ## Options

  - `:use_face_split` (`BOOLEAN`) — Split off face corners to maintain surrounding geometry
  - `:use_boundary_tear` (`BOOLEAN`) — Split off face corners instead of merging faces
  """
  @spec dissolve_verts(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def dissolve_verts(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "dissolve_verts", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.dissolve_verts` to an `Impeller.Transaction`.
  """
  @spec tx_dissolve_verts(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_dissolve_verts(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "dissolve_verts", kwargs, opts)
  end

  @doc """
  Duplicate and extrude selected vertices, edges or faces towards the mouse cursor

  ## Options

  - `:rotate_source` (`BOOLEAN`) — Rotate initial selection giving better shape
  """
  @spec dupli_extrude_cursor(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def dupli_extrude_cursor(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "dupli_extrude_cursor", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.dupli_extrude_cursor` to an `Impeller.Transaction`.
  """
  @spec tx_dupli_extrude_cursor(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_dupli_extrude_cursor(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "dupli_extrude_cursor", kwargs, opts)
  end

  @doc """
  Duplicate selected vertices, edges or faces

  ## Options

  - `:mode` (`INT`)
  """
  @spec duplicate(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def duplicate(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "duplicate", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.duplicate` to an `Impeller.Transaction`.
  """
  @spec tx_duplicate(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_duplicate(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "duplicate", kwargs, opts)
  end

  @doc """
  Duplicate mesh and move

  ## Options

  - `:MESH_OT_duplicate` (`POINTER`) — Duplicate selected vertices, edges or faces
  - `:TRANSFORM_OT_translate` (`POINTER`) — Move selected items
  """
  @spec duplicate_move(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def duplicate_move(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "duplicate_move", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.duplicate_move` to an `Impeller.Transaction`.
  """
  @spec tx_duplicate_move(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_duplicate_move(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "duplicate_move", kwargs, opts)
  end

  @doc """
  Collapse isolated edge and face regions, merging data such as UVs and color attributes. This can collapse edge-rings as well as regions of connected faces into vertices
  """
  @spec edge_collapse(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def edge_collapse(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "edge_collapse", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.edge_collapse` to an `Impeller.Transaction`.
  """
  @spec tx_edge_collapse(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_edge_collapse(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "edge_collapse", kwargs, opts)
  end

  @doc """
  Add an edge or face to selected
  """
  @spec edge_face_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def edge_face_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "edge_face_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.edge_face_add` to an `Impeller.Transaction`.
  """
  @spec tx_edge_face_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_edge_face_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "edge_face_add", kwargs, opts)
  end

  @doc """
  Rotate selected edge or adjoining faces

  ## Options

  - `:use_ccw` (`BOOLEAN`)
  """
  @spec edge_rotate(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def edge_rotate(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "edge_rotate", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.edge_rotate` to an `Impeller.Transaction`.
  """
  @spec tx_edge_rotate(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_edge_rotate(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "edge_rotate", kwargs, opts)
  end

  @doc """
  Split selected edges so that each neighbor face gets its own copy

  ## Options

  - `:type` (`ENUM`) — Method to use for splitting (values: `"EDGE"`, `"VERT"`)
  """
  @spec edge_split(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def edge_split(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "edge_split", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.edge_split` to an `Impeller.Transaction`.
  """
  @spec tx_edge_split(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_edge_split(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "edge_split", kwargs, opts)
  end

  @doc """
  Select an edge ring

  ## Options

  - `:delimit_edge_ring` (`ENUM`) — Delimit edge ring selection (values: `"SEAM"`, `"SHARP"`, `"MATERIAL"`, `"NGONS"`)
  - `:extend` (`BOOLEAN`) — Extend the selection
  - `:deselect` (`BOOLEAN`) — Remove from the selection
  - `:toggle` (`BOOLEAN`) — Toggle the selection
  - `:object_index` (`INT`)
  - `:edge_index` (`INT`)
  - `:vert_index` (`INT`)
  - `:face_index` (`INT`)
  """
  @spec edgering_select(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def edgering_select(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "edgering_select", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.edgering_select` to an `Impeller.Transaction`.
  """
  @spec tx_edgering_select(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_edgering_select(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "edgering_select", kwargs, opts)
  end

  @doc """
  Select all sharp enough edges

  ## Options

  - `:sharpness` (`FLOAT`)
  """
  @spec edges_select_sharp(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def edges_select_sharp(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "edges_select_sharp", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.edges_select_sharp` to an `Impeller.Transaction`.
  """
  @spec tx_edges_select_sharp(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_edges_select_sharp(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "edges_select_sharp", kwargs, opts)
  end

  @doc """
  Extrude selection

  ## Options

  - `:use_normal_flip` (`BOOLEAN`)
  - `:use_dissolve_ortho_edges` (`BOOLEAN`)
  - `:mirror` (`BOOLEAN`)
  """
  @spec extrude_context(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def extrude_context(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "extrude_context", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.extrude_context` to an `Impeller.Transaction`.
  """
  @spec tx_extrude_context(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_extrude_context(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "extrude_context", kwargs, opts)
  end

  @doc """
  Extrude region together along the average normal

  ## Options

  - `:MESH_OT_extrude_context` (`POINTER`) — Extrude selection
  - `:TRANSFORM_OT_translate` (`POINTER`) — Move selected items
  """
  @spec extrude_context_move(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def extrude_context_move(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "extrude_context_move", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.extrude_context_move` to an `Impeller.Transaction`.
  """
  @spec tx_extrude_context_move(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_extrude_context_move(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "extrude_context_move", kwargs, opts)
  end

  @doc """
  Extrude individual edges only

  ## Options

  - `:use_normal_flip` (`BOOLEAN`)
  - `:mirror` (`BOOLEAN`)
  """
  @spec extrude_edges_indiv(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def extrude_edges_indiv(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "extrude_edges_indiv", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.extrude_edges_indiv` to an `Impeller.Transaction`.
  """
  @spec tx_extrude_edges_indiv(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_extrude_edges_indiv(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "extrude_edges_indiv", kwargs, opts)
  end

  @doc """
  Extrude edges and move result

  ## Options

  - `:MESH_OT_extrude_edges_indiv` (`POINTER`) — Extrude individual edges only
  - `:TRANSFORM_OT_translate` (`POINTER`) — Move selected items
  """
  @spec extrude_edges_move(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def extrude_edges_move(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "extrude_edges_move", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.extrude_edges_move` to an `Impeller.Transaction`.
  """
  @spec tx_extrude_edges_move(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_extrude_edges_move(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "extrude_edges_move", kwargs, opts)
  end

  @doc """
  Extrude individual faces only

  ## Options

  - `:mirror` (`BOOLEAN`)
  """
  @spec extrude_faces_indiv(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def extrude_faces_indiv(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "extrude_faces_indiv", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.extrude_faces_indiv` to an `Impeller.Transaction`.
  """
  @spec tx_extrude_faces_indiv(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_extrude_faces_indiv(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "extrude_faces_indiv", kwargs, opts)
  end

  @doc """
  Extrude each individual face separately along local normals

  ## Options

  - `:MESH_OT_extrude_faces_indiv` (`POINTER`) — Extrude individual faces only
  - `:TRANSFORM_OT_shrink_fatten` (`POINTER`) — Shrink/fatten selected vertices along normals
  """
  @spec extrude_faces_move(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def extrude_faces_move(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "extrude_faces_move", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.extrude_faces_move` to an `Impeller.Transaction`.
  """
  @spec tx_extrude_faces_move(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_extrude_faces_move(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "extrude_faces_move", kwargs, opts)
  end

  @doc """
  Extrude, dissolves edges whose faces form a flat surface and intersect new edges

  ## Options

  - `:MESH_OT_extrude_region` (`POINTER`) — Extrude region of faces
  - `:TRANSFORM_OT_translate` (`POINTER`) — Move selected items
  """
  @spec extrude_manifold(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def extrude_manifold(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "extrude_manifold", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.extrude_manifold` to an `Impeller.Transaction`.
  """
  @spec tx_extrude_manifold(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_extrude_manifold(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "extrude_manifold", kwargs, opts)
  end

  @doc """
  Extrude region of faces

  ## Options

  - `:use_normal_flip` (`BOOLEAN`)
  - `:use_dissolve_ortho_edges` (`BOOLEAN`)
  - `:mirror` (`BOOLEAN`)
  """
  @spec extrude_region(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def extrude_region(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "extrude_region", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.extrude_region` to an `Impeller.Transaction`.
  """
  @spec tx_extrude_region(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_extrude_region(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "extrude_region", kwargs, opts)
  end

  @doc """
  Extrude region and move result

  ## Options

  - `:MESH_OT_extrude_region` (`POINTER`) — Extrude region of faces
  - `:TRANSFORM_OT_translate` (`POINTER`) — Move selected items
  """
  @spec extrude_region_move(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def extrude_region_move(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "extrude_region_move", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.extrude_region_move` to an `Impeller.Transaction`.
  """
  @spec tx_extrude_region_move(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_extrude_region_move(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "extrude_region_move", kwargs, opts)
  end

  @doc """
  Extrude region together along local normals

  ## Options

  - `:MESH_OT_extrude_region` (`POINTER`) — Extrude region of faces
  - `:TRANSFORM_OT_shrink_fatten` (`POINTER`) — Shrink/fatten selected vertices along normals
  """
  @spec extrude_region_shrink_fatten(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def extrude_region_shrink_fatten(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "extrude_region_shrink_fatten", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.extrude_region_shrink_fatten` to an `Impeller.Transaction`.
  """
  @spec tx_extrude_region_shrink_fatten(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_extrude_region_shrink_fatten(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "extrude_region_shrink_fatten", kwargs, opts)
  end

  @doc """
  Extrude selected vertices, edges or faces repeatedly

  ## Options

  - `:steps` (`INT`)
  - `:offset` (`FLOAT`) — Offset vector
  - `:scale_offset` (`FLOAT`)
  """
  @spec extrude_repeat(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def extrude_repeat(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "extrude_repeat", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.extrude_repeat` to an `Impeller.Transaction`.
  """
  @spec tx_extrude_repeat(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_extrude_repeat(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "extrude_repeat", kwargs, opts)
  end

  @doc """
  Extrude vertices and move result

  ## Options

  - `:MESH_OT_extrude_verts_indiv` (`POINTER`) — Extrude individual vertices only
  - `:TRANSFORM_OT_translate` (`POINTER`) — Move selected items
  """
  @spec extrude_vertices_move(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def extrude_vertices_move(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "extrude_vertices_move", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.extrude_vertices_move` to an `Impeller.Transaction`.
  """
  @spec tx_extrude_vertices_move(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_extrude_vertices_move(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "extrude_vertices_move", kwargs, opts)
  end

  @doc """
  Extrude individual vertices only

  ## Options

  - `:mirror` (`BOOLEAN`)
  """
  @spec extrude_verts_indiv(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def extrude_verts_indiv(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "extrude_verts_indiv", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.extrude_verts_indiv` to an `Impeller.Transaction`.
  """
  @spec tx_extrude_verts_indiv(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_extrude_verts_indiv(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "extrude_verts_indiv", kwargs, opts)
  end

  @doc """
  Flatten selected faces

  ## Options

  - `:factor` (`FLOAT`)
  - `:repeat` (`INT`)
  """
  @spec face_make_planar(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def face_make_planar(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "face_make_planar", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.face_make_planar` to an `Impeller.Transaction`.
  """
  @spec tx_face_make_planar(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_face_make_planar(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "face_make_planar", kwargs, opts)
  end

  @doc """
  Weld loose edges into faces (splitting them into new faces)
  """
  @spec face_split_by_edges(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def face_split_by_edges(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "face_split_by_edges", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.face_split_by_edges` to an `Impeller.Transaction`.
  """
  @spec tx_face_split_by_edges(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_face_split_by_edges(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "face_split_by_edges", kwargs, opts)
  end

  @doc """
  Select linked faces by angle

  ## Options

  - `:sharpness` (`FLOAT`)
  """
  @spec faces_select_linked_flat(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def faces_select_linked_flat(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "faces_select_linked_flat", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.faces_select_linked_flat` to an `Impeller.Transaction`.
  """
  @spec tx_faces_select_linked_flat(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_faces_select_linked_flat(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "faces_select_linked_flat", kwargs, opts)
  end

  @doc """
  Display faces flat
  """
  @spec faces_shade_flat(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def faces_shade_flat(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "faces_shade_flat", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.faces_shade_flat` to an `Impeller.Transaction`.
  """
  @spec tx_faces_shade_flat(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_faces_shade_flat(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "faces_shade_flat", kwargs, opts)
  end

  @doc """
  Display faces smooth (using vertex normals)
  """
  @spec faces_shade_smooth(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def faces_shade_smooth(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "faces_shade_smooth", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.faces_shade_smooth` to an `Impeller.Transaction`.
  """
  @spec tx_faces_shade_smooth(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_faces_shade_smooth(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "faces_shade_smooth", kwargs, opts)
  end

  @doc """
  Fill a selected edge loop with faces

  ## Options

  - `:use_beauty` (`BOOLEAN`) — Use best triangulation division
  """
  @spec fill(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def fill(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "fill", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.fill` to an `Impeller.Transaction`.
  """
  @spec tx_fill(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_fill(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "fill", kwargs, opts)
  end

  @doc """
  Fill grid from two loops

  ## Options

  - `:span` (`INT`) — Number of grid columns
  - `:offset` (`INT`) — Vertex that is the corner of the grid
  - `:use_interp_simple` (`BOOLEAN`) — Use simple interpolation of grid vertices
  """
  @spec fill_grid(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def fill_grid(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "fill_grid", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.fill_grid` to an `Impeller.Transaction`.
  """
  @spec tx_fill_grid(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_fill_grid(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "fill_grid", kwargs, opts)
  end

  @doc """
  Fill in holes (boundary edge loops)

  ## Options

  - `:sides` (`INT`) — Number of sides in hole required to fill (zero fills all holes)
  """
  @spec fill_holes(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def fill_holes(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "fill_holes", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.fill_holes` to an `Impeller.Transaction`.
  """
  @spec tx_fill_holes(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_fill_holes(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "fill_holes", kwargs, opts)
  end

  @doc """
  Flatten vertices on a best-fitting plane

  ## Options

  - `:factor` (`FLOAT`) — Flattening factor
  - `:method` (`ENUM`) — Plane on which vertices are flattened (values: `"BEST_FIT"`, `"NORMAL"`, `"VIEW"`)
  - `:lock` (`BOOLEAN`) — Lock editing of the axis
  """
  @spec flatten(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def flatten(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "flatten", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.flatten` to an `Impeller.Transaction`.
  """
  @spec tx_flatten(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_flatten(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "flatten", kwargs, opts)
  end

  @doc """
  Flip the direction of selected faces' normals (and of their vertices)

  ## Options

  - `:only_clnors` (`BOOLEAN`) — Only flip the custom loop normals of the selected elements
  """
  @spec flip_normals(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def flip_normals(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "flip_normals", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.flip_normals` to an `Impeller.Transaction`.
  """
  @spec tx_flip_normals(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_flip_normals(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "flip_normals", kwargs, opts)
  end

  @doc """
  Flips the tessellation of selected quads
  """
  @spec flip_quad_tessellation(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def flip_quad_tessellation(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "flip_quad_tessellation", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.flip_quad_tessellation` to an `Impeller.Transaction`.
  """
  @spec tx_flip_quad_tessellation(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_flip_quad_tessellation(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "flip_quad_tessellation", kwargs, opts)
  end

  @doc """
  Hide (un)selected vertices, edges or faces

  ## Options

  - `:unselected` (`BOOLEAN`) — Hide unselected rather than selected
  """
  @spec hide(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def hide(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "hide", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.hide` to an `Impeller.Transaction`.
  """
  @spec tx_hide(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_hide(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "hide", kwargs, opts)
  end

  @doc """
  Inset new faces into selected faces

  ## Options

  - `:use_boundary` (`BOOLEAN`) — Inset face boundaries
  - `:use_even_offset` (`BOOLEAN`) — Scale the offset to give more even thickness
  - `:use_relative_offset` (`BOOLEAN`) — Scale the offset by surrounding geometry
  - `:use_edge_rail` (`BOOLEAN`) — Inset the region along existing edges
  - `:thickness` (`FLOAT`)
  - `:depth` (`FLOAT`)
  - `:use_outset` (`BOOLEAN`) — Outset rather than inset
  - `:use_select_inset` (`BOOLEAN`) — Select the new inset faces
  - `:use_individual` (`BOOLEAN`) — Individual face inset
  - `:use_interpolate` (`BOOLEAN`) — Blend face data across the inset
  - `:release_confirm` (`BOOLEAN`)
  """
  @spec inset(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def inset(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "inset", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.inset` to an `Impeller.Transaction`.
  """
  @spec tx_inset(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_inset(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "inset", kwargs, opts)
  end

  @doc """
  Cut an intersection into faces

  ## Options

  - `:mode` (`ENUM`) (values: `"SELECT"`, `"SELECT_UNSELECT"`)
  - `:separate_mode` (`ENUM`) (values: `"ALL"`, `"CUT"`, `"NONE"`)
  - `:threshold` (`FLOAT`)
  - `:solver` (`ENUM`) — Which Intersect solver to use (values: `"FLOAT"`, `"EXACT"`)
  """
  @spec intersect(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def intersect(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "intersect", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.intersect` to an `Impeller.Transaction`.
  """
  @spec tx_intersect(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_intersect(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "intersect", kwargs, opts)
  end

  @doc """
  Cut solid geometry from selected to unselected

  ## Options

  - `:operation` (`ENUM`) — Which boolean operation to apply (values: `"INTERSECT"`, `"UNION"`, `"DIFFERENCE"`)
  - `:use_swap` (`BOOLEAN`) — Use with difference intersection to swap which side is kept
  - `:use_self` (`BOOLEAN`) — Do self-union or self-intersection
  - `:threshold` (`FLOAT`)
  - `:solver` (`ENUM`) — Which Boolean solver to use (values: `"FLOAT"`, `"EXACT"`)
  """
  @spec intersect_boolean(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def intersect_boolean(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "intersect_boolean", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.intersect_boolean` to an `Impeller.Transaction`.
  """
  @spec tx_intersect_boolean(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_intersect_boolean(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "intersect_boolean", kwargs, opts)
  end

  @doc """
  Use other objects outlines and boundaries to project knife cuts

  ## Options

  - `:cut_through` (`BOOLEAN`) — Cut through all faces, not just visible ones
  """
  @spec knife_project(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def knife_project(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "knife_project", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.knife_project` to an `Impeller.Transaction`.
  """
  @spec tx_knife_project(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_knife_project(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "knife_project", kwargs, opts)
  end

  @doc """
  Cut new topology

  ## Options

  - `:use_occlude_geometry` (`BOOLEAN`) — Only cut the front most geometry
  - `:only_selected` (`BOOLEAN`) — Only cut selected geometry
  - `:xray` (`BOOLEAN`) — Show cuts hidden by geometry
  - `:visible_measurements` (`ENUM`) — Visible distance and angle measurements (values: `"NONE"`, `"BOTH"`, `"DISTANCE"`, `"ANGLE"`)
  - `:angle_snapping` (`ENUM`) — Angle snapping mode (values: `"NONE"`, `"SCREEN"`, `"RELATIVE"`)
  - `:angle_snapping_increment` (`FLOAT`) — The angle snap increment used when in constrained angle mode
  - `:wait_for_input` (`BOOLEAN`)
  """
  @spec knife_tool(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def knife_tool(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "knife_tool", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.knife_tool` to an `Impeller.Transaction`.
  """
  @spec tx_knife_tool(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_knife_tool(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "knife_tool", kwargs, opts)
  end

  @doc """
  Select a loop of connected edges

  ## Options

  - `:delimit_edge_loop` (`ENUM`) — Delimit edge loop selection (values: `"SEAM"`, `"SHARP"`, `"NGONS"`, `"INNER_CORNERS"`, `"OUTER_CORNERS"`)
  - `:delimit_face_loop` (`ENUM`) — Delimit face loop selection (values: `"SEAM"`, `"SHARP"`, `"MATERIAL"`)
  - `:extend` (`BOOLEAN`) — Extend the selection
  - `:deselect` (`BOOLEAN`) — Remove from the selection
  - `:toggle` (`BOOLEAN`) — Toggle the selection
  - `:object_index` (`INT`)
  - `:edge_index` (`INT`)
  - `:vert_index` (`INT`)
  - `:face_index` (`INT`)
  """
  @spec loop_select(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def loop_select(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "loop_select", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.loop_select` to an `Impeller.Transaction`.
  """
  @spec tx_loop_select(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_loop_select(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "loop_select", kwargs, opts)
  end

  @doc """
  Select region of faces inside of a selected loop of edges

  ## Options

  - `:select_bigger` (`BOOLEAN`) — Select bigger regions instead of smaller ones
  """
  @spec loop_to_region(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def loop_to_region(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "loop_to_region", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.loop_to_region` to an `Impeller.Transaction`.
  """
  @spec tx_loop_to_region(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_loop_to_region(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "loop_to_region", kwargs, opts)
  end

  @doc """
  Add a new loop between existing loops

  ## Options

  - `:number_cuts` (`INT`)
  - `:smoothness` (`FLOAT`) — Smoothness factor
  - `:falloff` (`ENUM`) — Falloff type of the feather (values: `"SMOOTH"`, `"SPHERE"`, `"ROOT"`, `"INVERSE_SQUARE"`, `"SHARP"`, `"LINEAR"`)
  - `:object_index` (`INT`)
  - `:edge_index` (`INT`)
  - `:mesh_select_mode_init` (`BOOLEAN`)
  """
  @spec loopcut(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def loopcut(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "loopcut", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.loopcut` to an `Impeller.Transaction`.
  """
  @spec tx_loopcut(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_loopcut(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "loopcut", kwargs, opts)
  end

  @doc """
  Cut mesh loop and slide it

  ## Options

  - `:MESH_OT_loopcut` (`POINTER`) — Add a new loop between existing loops
  - `:TRANSFORM_OT_edge_slide` (`POINTER`) — Slide an edge loop along a mesh
  """
  @spec loopcut_slide(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def loopcut_slide(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "loopcut_slide", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.loopcut_slide` to an `Impeller.Transaction`.
  """
  @spec tx_loopcut_slide(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_loopcut_slide(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "loopcut_slide", kwargs, opts)
  end

  @doc """
  (Un)mark selected edges as Freestyle feature edges

  ## Options

  - `:clear` (`BOOLEAN`)
  """
  @spec mark_freestyle_edge(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def mark_freestyle_edge(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "mark_freestyle_edge", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.mark_freestyle_edge` to an `Impeller.Transaction`.
  """
  @spec tx_mark_freestyle_edge(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_mark_freestyle_edge(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "mark_freestyle_edge", kwargs, opts)
  end

  @doc """
  (Un)mark selected faces for exclusion from Freestyle feature edge detection

  ## Options

  - `:clear` (`BOOLEAN`)
  """
  @spec mark_freestyle_face(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def mark_freestyle_face(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "mark_freestyle_face", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.mark_freestyle_face` to an `Impeller.Transaction`.
  """
  @spec tx_mark_freestyle_face(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_mark_freestyle_face(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "mark_freestyle_face", kwargs, opts)
  end

  @doc """
  (Un)mark selected edges as a seam

  ## Options

  - `:clear` (`BOOLEAN`)
  """
  @spec mark_seam(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def mark_seam(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "mark_seam", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.mark_seam` to an `Impeller.Transaction`.
  """
  @spec tx_mark_seam(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_mark_seam(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "mark_seam", kwargs, opts)
  end

  @doc """
  (Un)mark selected edges as sharp

  ## Options

  - `:clear` (`BOOLEAN`)
  - `:use_verts` (`BOOLEAN`) — Consider vertices instead of edges to select which edges to (un)tag as sharp
  """
  @spec mark_sharp(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def mark_sharp(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "mark_sharp", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.mark_sharp` to an `Impeller.Transaction`.
  """
  @spec tx_mark_sharp(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_mark_sharp(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "mark_sharp", kwargs, opts)
  end

  @doc """
  Merge selected vertices

  ## Options

  - `:type` (`ENUM`) — Merge method to use (values: `"CENTER"`, `"CURSOR"`, `"COLLAPSE"`, `"FIRST"`, `"LAST"`)
  - `:uvs` (`BOOLEAN`) — Move UVs according to merge
  """
  @spec merge(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def merge(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "merge", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.merge` to an `Impeller.Transaction`.
  """
  @spec tx_merge(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_merge(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "merge", kwargs, opts)
  end

  @doc """
  Merge custom normals of selected vertices
  """
  @spec merge_normals(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def merge_normals(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "merge_normals", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.merge_normals` to an `Impeller.Transaction`.
  """
  @spec tx_merge_normals(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_merge_normals(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "merge_normals", kwargs, opts)
  end

  @doc """
  Set/Get strength of face (used in Weighted Normal modifier)

  ## Options

  - `:set` (`BOOLEAN`) — Set value of faces
  - `:face_strength` (`ENUM`) — Strength to use for assigning or selecting face influence for weighted normal modifier (values: `"WEAK"`, `"MEDIUM"`, `"STRONG"`)
  """
  @spec mod_weighted_strength(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def mod_weighted_strength(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "mod_weighted_strength", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.mod_weighted_strength` to an `Impeller.Transaction`.
  """
  @spec tx_mod_weighted_strength(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_mod_weighted_strength(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "mod_weighted_strength", kwargs, opts)
  end

  @doc """
  Make face and vertex normals point either outside or inside the mesh

  ## Options

  - `:inside` (`BOOLEAN`)
  """
  @spec normals_make_consistent(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def normals_make_consistent(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "normals_make_consistent", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.normals_make_consistent` to an `Impeller.Transaction`.
  """
  @spec tx_normals_make_consistent(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_normals_make_consistent(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "normals_make_consistent", kwargs, opts)
  end

  @doc """
  Custom normals tools using Normal Vector of UI

  ## Options

  - `:mode` (`ENUM`) — Mode of tools taking input from interface (values: `"COPY"`, `"PASTE"`, `"ADD"`, `"MULTIPLY"`, `"RESET"`)
  - `:absolute` (`BOOLEAN`) — Copy Absolute coordinates of Normal vector
  """
  @spec normals_tools(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def normals_tools(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "normals_tools", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.normals_tools` to an `Impeller.Transaction`.
  """
  @spec tx_normals_tools(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_normals_tools(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "normals_tools", kwargs, opts)
  end

  @doc """
  Create offset edge loop from the current selection

  ## Options

  - `:use_cap_endpoint` (`BOOLEAN`) — Extend loop around end-points
  """
  @spec offset_edge_loops(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def offset_edge_loops(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "offset_edge_loops", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.offset_edge_loops` to an `Impeller.Transaction`.
  """
  @spec tx_offset_edge_loops(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_offset_edge_loops(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "offset_edge_loops", kwargs, opts)
  end

  @doc """
  Offset edge loop slide

  ## Options

  - `:MESH_OT_offset_edge_loops` (`POINTER`) — Create offset edge loop from the current selection
  - `:TRANSFORM_OT_edge_slide` (`POINTER`) — Slide an edge loop along a mesh
  """
  @spec offset_edge_loops_slide(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def offset_edge_loops_slide(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "offset_edge_loops_slide", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.offset_edge_loops_slide` to an `Impeller.Transaction`.
  """
  @spec tx_offset_edge_loops_slide(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_offset_edge_loops_slide(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "offset_edge_loops_slide", kwargs, opts)
  end

  @doc """
  Point selected custom normals to specified Target

  ## Options

  - `:mode` (`ENUM`) — How to define coordinates to point custom normals to (values: `"COORDINATES"`, `"MOUSE"`)
  - `:invert` (`BOOLEAN`) — Invert affected normals
  - `:align` (`BOOLEAN`) — Make all affected normals parallel
  - `:target_location` (`FLOAT`) — Target location to which normals will point
  - `:spherize` (`BOOLEAN`) — Interpolate between original and new normals
  - `:spherize_strength` (`FLOAT`) — Ratio of spherized normal to original normal
  """
  @spec point_normals(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def point_normals(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "point_normals", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.point_normals` to an `Impeller.Transaction`.
  """
  @spec tx_point_normals(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_point_normals(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "point_normals", kwargs, opts)
  end

  @doc """
  Split a face into a fan

  ## Options

  - `:offset` (`FLOAT`) — Poke Offset
  - `:use_relative_offset` (`BOOLEAN`) — Scale the offset by surrounding geometry
  - `:center_mode` (`ENUM`) — Poke face center calculation (values: `"MEDIAN_WEIGHTED"`, `"MEDIAN"`, `"BOUNDS"`)
  """
  @spec poke(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def poke(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "poke", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.poke` to an `Impeller.Transaction`.
  """
  @spec tx_poke(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_poke(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "poke", kwargs, opts)
  end

  @doc """
  (undocumented operator)

  ## Options

  - `:mirror` (`BOOLEAN`)
  - `:use_proportional_edit` (`BOOLEAN`)
  - `:proportional_edit_falloff` (`ENUM`) — Falloff type for proportional editing mode (values: `"SMOOTH"`, `"SPHERE"`, `"ROOT"`, `"INVERSE_SQUARE"`, `"SHARP"`, `"LINEAR"`, `"CONSTANT"`, `"RANDOM"`)
  - `:proportional_size` (`FLOAT`)
  - `:use_proportional_connected` (`BOOLEAN`)
  - `:use_proportional_projected` (`BOOLEAN`)
  - `:release_confirm` (`BOOLEAN`) — Always confirm operation when releasing button
  - `:use_accurate` (`BOOLEAN`) — Use accurate transformation
  """
  @spec polybuild_delete_at_cursor(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def polybuild_delete_at_cursor(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "polybuild_delete_at_cursor", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.polybuild_delete_at_cursor` to an `Impeller.Transaction`.
  """
  @spec tx_polybuild_delete_at_cursor(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_polybuild_delete_at_cursor(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "polybuild_delete_at_cursor", kwargs, opts)
  end

  @doc """
  (undocumented operator)
  """
  @spec polybuild_dissolve_at_cursor(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def polybuild_dissolve_at_cursor(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "polybuild_dissolve_at_cursor", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.polybuild_dissolve_at_cursor` to an `Impeller.Transaction`.
  """
  @spec tx_polybuild_dissolve_at_cursor(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_polybuild_dissolve_at_cursor(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "polybuild_dissolve_at_cursor", kwargs, opts)
  end

  @doc """
  (undocumented operator)

  ## Options

  - `:MESH_OT_polybuild_transform_at_cursor` (`POINTER`)
  - `:MESH_OT_extrude_edges_indiv` (`POINTER`) — Extrude individual edges only
  - `:TRANSFORM_OT_translate` (`POINTER`) — Move selected items
  """
  @spec polybuild_extrude_at_cursor_move(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def polybuild_extrude_at_cursor_move(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "polybuild_extrude_at_cursor_move", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.polybuild_extrude_at_cursor_move` to an `Impeller.Transaction`.
  """
  @spec tx_polybuild_extrude_at_cursor_move(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_polybuild_extrude_at_cursor_move(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "polybuild_extrude_at_cursor_move", kwargs, opts)
  end

  @doc """
  (undocumented operator)

  ## Options

  - `:create_quads` (`BOOLEAN`) — Automatically split edges in triangles to maintain quad topology
  - `:mirror` (`BOOLEAN`)
  - `:use_proportional_edit` (`BOOLEAN`)
  - `:proportional_edit_falloff` (`ENUM`) — Falloff type for proportional editing mode (values: `"SMOOTH"`, `"SPHERE"`, `"ROOT"`, `"INVERSE_SQUARE"`, `"SHARP"`, `"LINEAR"`, `"CONSTANT"`, `"RANDOM"`)
  - `:proportional_size` (`FLOAT`)
  - `:use_proportional_connected` (`BOOLEAN`)
  - `:use_proportional_projected` (`BOOLEAN`)
  - `:release_confirm` (`BOOLEAN`) — Always confirm operation when releasing button
  - `:use_accurate` (`BOOLEAN`) — Use accurate transformation
  """
  @spec polybuild_face_at_cursor(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def polybuild_face_at_cursor(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "polybuild_face_at_cursor", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.polybuild_face_at_cursor` to an `Impeller.Transaction`.
  """
  @spec tx_polybuild_face_at_cursor(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_polybuild_face_at_cursor(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "polybuild_face_at_cursor", kwargs, opts)
  end

  @doc """
  (undocumented operator)

  ## Options

  - `:MESH_OT_polybuild_face_at_cursor` (`POINTER`)
  - `:TRANSFORM_OT_translate` (`POINTER`) — Move selected items
  """
  @spec polybuild_face_at_cursor_move(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def polybuild_face_at_cursor_move(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "polybuild_face_at_cursor_move", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.polybuild_face_at_cursor_move` to an `Impeller.Transaction`.
  """
  @spec tx_polybuild_face_at_cursor_move(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_polybuild_face_at_cursor_move(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "polybuild_face_at_cursor_move", kwargs, opts)
  end

  @doc """
  (undocumented operator)

  ## Options

  - `:mirror` (`BOOLEAN`)
  - `:use_proportional_edit` (`BOOLEAN`)
  - `:proportional_edit_falloff` (`ENUM`) — Falloff type for proportional editing mode (values: `"SMOOTH"`, `"SPHERE"`, `"ROOT"`, `"INVERSE_SQUARE"`, `"SHARP"`, `"LINEAR"`, `"CONSTANT"`, `"RANDOM"`)
  - `:proportional_size` (`FLOAT`)
  - `:use_proportional_connected` (`BOOLEAN`)
  - `:use_proportional_projected` (`BOOLEAN`)
  - `:release_confirm` (`BOOLEAN`) — Always confirm operation when releasing button
  - `:use_accurate` (`BOOLEAN`) — Use accurate transformation
  """
  @spec polybuild_split_at_cursor(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def polybuild_split_at_cursor(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "polybuild_split_at_cursor", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.polybuild_split_at_cursor` to an `Impeller.Transaction`.
  """
  @spec tx_polybuild_split_at_cursor(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_polybuild_split_at_cursor(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "polybuild_split_at_cursor", kwargs, opts)
  end

  @doc """
  (undocumented operator)

  ## Options

  - `:MESH_OT_polybuild_split_at_cursor` (`POINTER`)
  - `:TRANSFORM_OT_translate` (`POINTER`) — Move selected items
  """
  @spec polybuild_split_at_cursor_move(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def polybuild_split_at_cursor_move(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "polybuild_split_at_cursor_move", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.polybuild_split_at_cursor_move` to an `Impeller.Transaction`.
  """
  @spec tx_polybuild_split_at_cursor_move(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_polybuild_split_at_cursor_move(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "polybuild_split_at_cursor_move", kwargs, opts)
  end

  @doc """
  (undocumented operator)

  ## Options

  - `:mirror` (`BOOLEAN`)
  - `:use_proportional_edit` (`BOOLEAN`)
  - `:proportional_edit_falloff` (`ENUM`) — Falloff type for proportional editing mode (values: `"SMOOTH"`, `"SPHERE"`, `"ROOT"`, `"INVERSE_SQUARE"`, `"SHARP"`, `"LINEAR"`, `"CONSTANT"`, `"RANDOM"`)
  - `:proportional_size` (`FLOAT`)
  - `:use_proportional_connected` (`BOOLEAN`)
  - `:use_proportional_projected` (`BOOLEAN`)
  - `:release_confirm` (`BOOLEAN`) — Always confirm operation when releasing button
  - `:use_accurate` (`BOOLEAN`) — Use accurate transformation
  """
  @spec polybuild_transform_at_cursor(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def polybuild_transform_at_cursor(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "polybuild_transform_at_cursor", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.polybuild_transform_at_cursor` to an `Impeller.Transaction`.
  """
  @spec tx_polybuild_transform_at_cursor(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_polybuild_transform_at_cursor(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "polybuild_transform_at_cursor", kwargs, opts)
  end

  @doc """
  (undocumented operator)

  ## Options

  - `:MESH_OT_polybuild_transform_at_cursor` (`POINTER`)
  - `:TRANSFORM_OT_translate` (`POINTER`) — Move selected items
  """
  @spec polybuild_transform_at_cursor_move(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def polybuild_transform_at_cursor_move(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "polybuild_transform_at_cursor_move", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.polybuild_transform_at_cursor_move` to an `Impeller.Transaction`.
  """
  @spec tx_polybuild_transform_at_cursor_move(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_polybuild_transform_at_cursor_move(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "polybuild_transform_at_cursor_move", kwargs, opts)
  end

  @doc """
  Construct a circle mesh

  ## Options

  - `:vertices` (`INT`)
  - `:radius` (`FLOAT`)
  - `:fill_type` (`ENUM`) (values: `"NOTHING"`, `"NGON"`, `"TRIFAN"`)
  - `:calc_uvs` (`BOOLEAN`) — Generate a default UV map
  - `:enter_editmode` (`BOOLEAN`) — Enter edit mode when adding this object
  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  """
  @spec primitive_circle_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def primitive_circle_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "primitive_circle_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.primitive_circle_add` to an `Impeller.Transaction`.
  """
  @spec tx_primitive_circle_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_primitive_circle_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "primitive_circle_add", kwargs, opts)
  end

  @doc """
  Construct a conic mesh

  ## Options

  - `:vertices` (`INT`)
  - `:radius1` (`FLOAT`)
  - `:radius2` (`FLOAT`)
  - `:depth` (`FLOAT`)
  - `:end_fill_type` (`ENUM`) (values: `"NOTHING"`, `"NGON"`, `"TRIFAN"`)
  - `:calc_uvs` (`BOOLEAN`) — Generate a default UV map
  - `:enter_editmode` (`BOOLEAN`) — Enter edit mode when adding this object
  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  """
  @spec primitive_cone_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def primitive_cone_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "primitive_cone_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.primitive_cone_add` to an `Impeller.Transaction`.
  """
  @spec tx_primitive_cone_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_primitive_cone_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "primitive_cone_add", kwargs, opts)
  end

  @doc """
  Construct a cube mesh that consists of six square faces

  ## Options

  - `:size` (`FLOAT`)
  - `:calc_uvs` (`BOOLEAN`) — Generate a default UV map
  - `:enter_editmode` (`BOOLEAN`) — Enter edit mode when adding this object
  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  """
  @spec primitive_cube_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def primitive_cube_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "primitive_cube_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.primitive_cube_add` to an `Impeller.Transaction`.
  """
  @spec tx_primitive_cube_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_primitive_cube_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "primitive_cube_add", kwargs, opts)
  end

  @doc """
  Construct a cube mesh

  ## Options

  - `:calc_uvs` (`BOOLEAN`) — Generate a default UV map
  - `:enter_editmode` (`BOOLEAN`) — Enter edit mode when adding this object
  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  - `:matrix` (`FLOAT`)
  """
  @spec primitive_cube_add_gizmo(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def primitive_cube_add_gizmo(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "primitive_cube_add_gizmo", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.primitive_cube_add_gizmo` to an `Impeller.Transaction`.
  """
  @spec tx_primitive_cube_add_gizmo(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_primitive_cube_add_gizmo(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "primitive_cube_add_gizmo", kwargs, opts)
  end

  @doc """
  Construct a cylinder mesh

  ## Options

  - `:vertices` (`INT`)
  - `:radius` (`FLOAT`)
  - `:depth` (`FLOAT`)
  - `:end_fill_type` (`ENUM`) (values: `"NOTHING"`, `"NGON"`, `"TRIFAN"`)
  - `:calc_uvs` (`BOOLEAN`) — Generate a default UV map
  - `:enter_editmode` (`BOOLEAN`) — Enter edit mode when adding this object
  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  """
  @spec primitive_cylinder_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def primitive_cylinder_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "primitive_cylinder_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.primitive_cylinder_add` to an `Impeller.Transaction`.
  """
  @spec tx_primitive_cylinder_add(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_primitive_cylinder_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "primitive_cylinder_add", kwargs, opts)
  end

  @doc """
  Construct a subdivided plane mesh

  ## Options

  - `:x_subdivisions` (`INT`)
  - `:y_subdivisions` (`INT`)
  - `:size` (`FLOAT`)
  - `:calc_uvs` (`BOOLEAN`) — Generate a default UV map
  - `:enter_editmode` (`BOOLEAN`) — Enter edit mode when adding this object
  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  """
  @spec primitive_grid_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def primitive_grid_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "primitive_grid_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.primitive_grid_add` to an `Impeller.Transaction`.
  """
  @spec tx_primitive_grid_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_primitive_grid_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "primitive_grid_add", kwargs, opts)
  end

  @doc """
  Construct a spherical mesh that consists of equally sized triangles

  ## Options

  - `:subdivisions` (`INT`)
  - `:radius` (`FLOAT`)
  - `:calc_uvs` (`BOOLEAN`) — Generate a default UV map
  - `:enter_editmode` (`BOOLEAN`) — Enter edit mode when adding this object
  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  """
  @spec primitive_ico_sphere_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def primitive_ico_sphere_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "primitive_ico_sphere_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.primitive_ico_sphere_add` to an `Impeller.Transaction`.
  """
  @spec tx_primitive_ico_sphere_add(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_primitive_ico_sphere_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "primitive_ico_sphere_add", kwargs, opts)
  end

  @doc """
  Construct a Suzanne mesh

  ## Options

  - `:size` (`FLOAT`)
  - `:calc_uvs` (`BOOLEAN`) — Generate a default UV map
  - `:enter_editmode` (`BOOLEAN`) — Enter edit mode when adding this object
  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  """
  @spec primitive_monkey_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def primitive_monkey_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "primitive_monkey_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.primitive_monkey_add` to an `Impeller.Transaction`.
  """
  @spec tx_primitive_monkey_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_primitive_monkey_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "primitive_monkey_add", kwargs, opts)
  end

  @doc """
  Construct a filled planar mesh with 4 vertices

  ## Options

  - `:size` (`FLOAT`)
  - `:calc_uvs` (`BOOLEAN`) — Generate a default UV map
  - `:enter_editmode` (`BOOLEAN`) — Enter edit mode when adding this object
  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  """
  @spec primitive_plane_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def primitive_plane_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "primitive_plane_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.primitive_plane_add` to an `Impeller.Transaction`.
  """
  @spec tx_primitive_plane_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_primitive_plane_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "primitive_plane_add", kwargs, opts)
  end

  @doc """
  Construct a torus mesh

  ## Options

  - `:align` (`ENUM`) (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`)
  - `:rotation` (`FLOAT`)
  - `:major_segments` (`INT`) — Number of segments for the main ring of the torus
  - `:minor_segments` (`INT`) — Number of segments for the minor ring of the torus
  - `:mode` (`ENUM`) (values: `"MAJOR_MINOR"`, `"EXT_INT"`)
  - `:major_radius` (`FLOAT`) — Radius from the origin to the center of the cross sections
  - `:minor_radius` (`FLOAT`) — Radius of the torus's cross section
  - `:abso_major_rad` (`FLOAT`) — Total Exterior Radius of the torus
  - `:abso_minor_rad` (`FLOAT`) — Total Interior Radius of the torus
  - `:generate_uvs` (`BOOLEAN`) — Generate a default UV map
  """
  @spec primitive_torus_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def primitive_torus_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "primitive_torus_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.primitive_torus_add` to an `Impeller.Transaction`.
  """
  @spec tx_primitive_torus_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_primitive_torus_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "primitive_torus_add", kwargs, opts)
  end

  @doc """
  Construct a spherical mesh with quad faces, except for triangle faces at the top and bottom

  ## Options

  - `:segments` (`INT`)
  - `:ring_count` (`INT`)
  - `:radius` (`FLOAT`)
  - `:calc_uvs` (`BOOLEAN`) — Generate a default UV map
  - `:enter_editmode` (`BOOLEAN`) — Enter edit mode when adding this object
  - `:align` (`ENUM`) — The alignment of the new object (values: `"WORLD"`, `"VIEW"`, `"CURSOR"`)
  - `:location` (`FLOAT`) — Location for the newly added object
  - `:rotation` (`FLOAT`) — Rotation for the newly added object
  - `:scale` (`FLOAT`) — Scale for the newly added object
  """
  @spec primitive_uv_sphere_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def primitive_uv_sphere_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "primitive_uv_sphere_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.primitive_uv_sphere_add` to an `Impeller.Transaction`.
  """
  @spec tx_primitive_uv_sphere_add(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_primitive_uv_sphere_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "primitive_uv_sphere_add", kwargs, opts)
  end

  @doc """
  Triangulate selected faces

  ## Options

  - `:quad_method` (`ENUM`) — Method for splitting the quads into triangles (values: `"BEAUTY"`, `"FIXED"`, `"FIXED_ALTERNATE"`, `"SHORTEST_DIAGONAL"`, `"LONGEST_DIAGONAL"`)
  - `:ngon_method` (`ENUM`) — Method for splitting the n-gons into triangles (values: `"BEAUTY"`, `"CLIP"`)
  """
  @spec quads_convert_to_tris(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def quads_convert_to_tris(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "quads_convert_to_tris", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.quads_convert_to_tris` to an `Impeller.Transaction`.
  """
  @spec tx_quads_convert_to_tris(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_quads_convert_to_tris(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "quads_convert_to_tris", kwargs, opts)
  end

  @doc """
  Select boundary edges around the selected faces
  """
  @spec region_to_loop(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def region_to_loop(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "region_to_loop", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.region_to_loop` to an `Impeller.Transaction`.
  """
  @spec tx_region_to_loop(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_region_to_loop(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "region_to_loop", kwargs, opts)
  end

  @doc """
  Merge vertices based on their proximity

  ## Options

  - `:threshold` (`FLOAT`) — Maximum distance between elements to merge
  - `:use_centroid` (`BOOLEAN`) — Move vertices to the centroid of the duplicate cluster, otherwise the vertex closest to the centroid is used.
  - `:use_unselected` (`BOOLEAN`) — Merge selected to other unselected vertices
  - `:use_sharp_edge_from_normals` (`BOOLEAN`) — Calculate sharp edges using custom normal data (when available)
  """
  @spec remove_doubles(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def remove_doubles(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "remove_doubles", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.remove_doubles` to an `Impeller.Transaction`.
  """
  @spec tx_remove_doubles(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_remove_doubles(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "remove_doubles", kwargs, opts)
  end

  @doc """
  Reorder mesh faces and vertices based on their spatial position for better BVH building and sculpting performance.
  """
  @spec reorder_vertices_spatial(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def reorder_vertices_spatial(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "reorder_vertices_spatial", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.reorder_vertices_spatial` to an `Impeller.Transaction`.
  """
  @spec tx_reorder_vertices_spatial(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_reorder_vertices_spatial(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "reorder_vertices_spatial", kwargs, opts)
  end

  @doc """
  Reveal all hidden vertices, edges and faces

  ## Options

  - `:select` (`BOOLEAN`)
  """
  @spec reveal(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def reveal(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "reveal", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.reveal` to an `Impeller.Transaction`.
  """
  @spec tx_reveal(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_reveal(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "reveal", kwargs, opts)
  end

  @doc """
  Disconnect vertices or edges from connected geometry

  ## Options

  - `:mirror` (`BOOLEAN`)
  - `:use_proportional_edit` (`BOOLEAN`)
  - `:proportional_edit_falloff` (`ENUM`) — Falloff type for proportional editing mode (values: `"SMOOTH"`, `"SPHERE"`, `"ROOT"`, `"INVERSE_SQUARE"`, `"SHARP"`, `"LINEAR"`, `"CONSTANT"`, `"RANDOM"`)
  - `:proportional_size` (`FLOAT`)
  - `:use_proportional_connected` (`BOOLEAN`)
  - `:use_proportional_projected` (`BOOLEAN`)
  - `:release_confirm` (`BOOLEAN`) — Always confirm operation when releasing button
  - `:use_accurate` (`BOOLEAN`) — Use accurate transformation
  - `:use_fill` (`BOOLEAN`) — Fill the ripped region
  """
  @spec rip(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def rip(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "rip", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.rip` to an `Impeller.Transaction`.
  """
  @spec tx_rip(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_rip(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "rip", kwargs, opts)
  end

  @doc """
  Extend vertices along the edge closest to the cursor

  ## Options

  - `:location` (`FLOAT`) — World-space ray origin for extending vertices
  - `:direction` (`FLOAT`) — World-space direction vector for extending vertices
  """
  @spec rip_edge(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def rip_edge(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "rip_edge", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.rip_edge` to an `Impeller.Transaction`.
  """
  @spec tx_rip_edge(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_rip_edge(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "rip_edge", kwargs, opts)
  end

  @doc """
  Extend vertices and move the result

  ## Options

  - `:MESH_OT_rip_edge` (`POINTER`) — Extend vertices along the edge closest to the cursor
  - `:TRANSFORM_OT_translate` (`POINTER`) — Move selected items
  """
  @spec rip_edge_move(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def rip_edge_move(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "rip_edge_move", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.rip_edge_move` to an `Impeller.Transaction`.
  """
  @spec tx_rip_edge_move(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_rip_edge_move(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "rip_edge_move", kwargs, opts)
  end

  @doc """
  Rip polygons and move the result

  ## Options

  - `:MESH_OT_rip` (`POINTER`) — Disconnect vertices or edges from connected geometry
  - `:TRANSFORM_OT_translate` (`POINTER`) — Move selected items
  """
  @spec rip_move(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def rip_move(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "rip_move", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.rip_move` to an `Impeller.Transaction`.
  """
  @spec tx_rip_move(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_rip_move(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "rip_move", kwargs, opts)
  end

  @doc """
  Extrude selected vertices in screw-shaped rotation around the cursor in indicated viewport

  ## Options

  - `:steps` (`INT`) — Steps
  - `:turns` (`INT`) — Turns
  - `:center` (`FLOAT`) — Center in global view space
  - `:axis` (`FLOAT`) — Axis in global view space
  """
  @spec screw(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def screw(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "screw", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.screw` to an `Impeller.Transaction`.
  """
  @spec tx_screw(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_screw(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "screw", kwargs, opts)
  end

  @doc """
  (De)select all vertices, edges or faces

  ## Options

  - `:action` (`ENUM`) — Selection action to execute (values: `"TOGGLE"`, `"SELECT"`, `"DESELECT"`, `"INVERT"`)
  """
  @spec select_all(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_all(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "select_all", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.select_all` to an `Impeller.Transaction`.
  """
  @spec tx_select_all(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_all(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "select_all", kwargs, opts)
  end

  @doc """
  Select all data in the mesh on a single axis

  ## Options

  - `:orientation` (`ENUM`) — Axis orientation (values: `"GLOBAL"`, `"LOCAL"`, `"NORMAL"`, `"GIMBAL"`, `"VIEW"`, `"CURSOR"`, `"PARENT"`)
  - `:sign` (`ENUM`) — Side to select (values: `"POS"`, `"NEG"`, `"ALIGN"`)
  - `:axis` (`ENUM`) — Select the axis to compare each vertex on (values: `"X"`, `"Y"`, `"Z"`)
  - `:threshold` (`FLOAT`)
  """
  @spec select_axis(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_axis(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "select_axis", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.select_axis` to an `Impeller.Transaction`.
  """
  @spec tx_select_axis(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_axis(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "select_axis", kwargs, opts)
  end

  @doc """
  Select entire boundary loop of each selected boundary edge

  ## Options

  - `:extend` (`BOOLEAN`) — Extend the selection
  - `:delimit_edge_loop` (`ENUM`) — Delimit edge loop selection (values: `"SEAM"`, `"SHARP"`, `"NGONS"`, `"INNER_CORNERS"`, `"OUTER_CORNERS"`)
  """
  @spec select_boundary_loop_multi(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_boundary_loop_multi(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "select_boundary_loop_multi", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.select_boundary_loop_multi` to an `Impeller.Transaction`.
  """
  @spec tx_select_boundary_loop_multi(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_select_boundary_loop_multi(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "select_boundary_loop_multi", kwargs, opts)
  end

  @doc """
  Select elements based on the active boolean attribute
  """
  @spec select_by_attribute(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_by_attribute(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "select_by_attribute", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.select_by_attribute` to an `Impeller.Transaction`.
  """
  @spec tx_select_by_attribute(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_by_attribute(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "select_by_attribute", kwargs, opts)
  end

  @doc """
  Select vertices at poles by the number of connected edges. In edge and face mode the geometry connected to the vertices is selected

  ## Options

  - `:pole_count` (`INT`)
  - `:type` (`ENUM`) — Type of comparison to make (values: `"LESS"`, `"EQUAL"`, `"GREATER"`, `"NOTEQUAL"`)
  - `:extend` (`BOOLEAN`) — Extend the selection
  - `:exclude_nonmanifold` (`BOOLEAN`) — Exclude non-manifold poles
  """
  @spec select_by_pole_count(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_by_pole_count(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "select_by_pole_count", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.select_by_pole_count` to an `Impeller.Transaction`.
  """
  @spec tx_select_by_pole_count(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_by_pole_count(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "select_by_pole_count", kwargs, opts)
  end

  @doc """
  Select loops of connected edges from each selected edge

  ## Options

  - `:delimit_edge_loop` (`ENUM`) — Delimit edge loop selection (values: `"SEAM"`, `"SHARP"`, `"NGONS"`, `"INNER_CORNERS"`, `"OUTER_CORNERS"`)
  """
  @spec select_edge_loop_multi(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_edge_loop_multi(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "select_edge_loop_multi", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.select_edge_loop_multi` to an `Impeller.Transaction`.
  """
  @spec tx_select_edge_loop_multi(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_select_edge_loop_multi(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "select_edge_loop_multi", kwargs, opts)
  end

  @doc """
  Select rings of connected edges from each selected edge

  ## Options

  - `:delimit_edge_ring` (`ENUM`) — Delimit edge ring selection (values: `"SEAM"`, `"SHARP"`, `"MATERIAL"`, `"NGONS"`)
  """
  @spec select_edge_ring_multi(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_edge_ring_multi(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "select_edge_ring_multi", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.select_edge_ring_multi` to an `Impeller.Transaction`.
  """
  @spec tx_select_edge_ring_multi(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_select_edge_ring_multi(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "select_edge_ring_multi", kwargs, opts)
  end

  @doc """
  Select vertices or faces by the number of face sides

  ## Options

  - `:number` (`INT`)
  - `:type` (`ENUM`) — Type of comparison to make (values: `"LESS"`, `"EQUAL"`, `"GREATER"`, `"NOTEQUAL"`)
  - `:extend` (`BOOLEAN`) — Extend the selection
  """
  @spec select_face_by_sides(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_face_by_sides(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "select_face_by_sides", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.select_face_by_sides` to an `Impeller.Transaction`.
  """
  @spec tx_select_face_by_sides(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_face_by_sides(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "select_face_by_sides", kwargs, opts)
  end

  @doc """
  Select faces where all edges have more than 2 face users
  """
  @spec select_interior_faces(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_interior_faces(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "select_interior_faces", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.select_interior_faces` to an `Impeller.Transaction`.
  """
  @spec tx_select_interior_faces(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_interior_faces(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "select_interior_faces", kwargs, opts)
  end

  @doc """
  Deselect vertices, edges or faces at the boundary of each selection region

  ## Options

  - `:use_face_step` (`BOOLEAN`) — Connected faces (instead of edges)
  """
  @spec select_less(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_less(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "select_less", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.select_less` to an `Impeller.Transaction`.
  """
  @spec tx_select_less(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_less(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "select_less", kwargs, opts)
  end

  @doc """
  Select all vertices connected to the current selection

  ## Options

  - `:delimit` (`ENUM`) — Delimit selected region (values: `"NORMAL"`, `"MATERIAL"`, `"SEAM"`, `"SHARP"`, `"UV"`)
  """
  @spec select_linked(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_linked(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "select_linked", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.select_linked` to an `Impeller.Transaction`.
  """
  @spec tx_select_linked(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_linked(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "select_linked", kwargs, opts)
  end

  @doc """
  (De)select all vertices linked to the edge under the mouse cursor

  ## Options

  - `:deselect` (`BOOLEAN`)
  - `:delimit` (`ENUM`) — Delimit selected region (values: `"NORMAL"`, `"MATERIAL"`, `"SEAM"`, `"SHARP"`, `"UV"`)
  - `:object_index` (`INT`)
  - `:index` (`INT`)
  """
  @spec select_linked_pick(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_linked_pick(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "select_linked_pick", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.select_linked_pick` to an `Impeller.Transaction`.
  """
  @spec tx_select_linked_pick(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_linked_pick(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "select_linked_pick", kwargs, opts)
  end

  @doc """
  Select loose geometry based on the selection mode

  ## Options

  - `:extend` (`BOOLEAN`) — Extend the selection
  """
  @spec select_loose(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_loose(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "select_loose", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.select_loose` to an `Impeller.Transaction`.
  """
  @spec tx_select_loose(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_loose(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "select_loose", kwargs, opts)
  end

  @doc """
  Select mesh items at mirrored locations

  ## Options

  - `:axis` (`ENUM`) (values: `"X"`, `"Y"`, `"Z"`)
  - `:extend` (`BOOLEAN`) — Extend the existing selection
  """
  @spec select_mirror(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_mirror(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "select_mirror", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.select_mirror` to an `Impeller.Transaction`.
  """
  @spec tx_select_mirror(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_mirror(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "select_mirror", kwargs, opts)
  end

  @doc """
  Change selection mode

  ## Options

  - `:use_extend` (`BOOLEAN`)
  - `:use_expand` (`BOOLEAN`)
  - `:type` (`ENUM`) (values: `"VERT"`, `"EDGE"`, `"FACE"`)
  - `:action` (`ENUM`) — Selection action to execute (values: `"DISABLE"`, `"ENABLE"`, `"TOGGLE"`)
  """
  @spec select_mode(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_mode(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "select_mode", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.select_mode` to an `Impeller.Transaction`.
  """
  @spec tx_select_mode(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_mode(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "select_mode", kwargs, opts)
  end

  @doc """
  Select more vertices, edges or faces connected to initial selection

  ## Options

  - `:use_face_step` (`BOOLEAN`) — Connected faces (instead of edges)
  """
  @spec select_more(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_more(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "select_more", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.select_more` to an `Impeller.Transaction`.
  """
  @spec tx_select_more(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_more(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "select_more", kwargs, opts)
  end

  @doc """
  Select the next element (using selection order)
  """
  @spec select_next_item(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_next_item(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "select_next_item", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.select_next_item` to an `Impeller.Transaction`.
  """
  @spec tx_select_next_item(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_next_item(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "select_next_item", kwargs, opts)
  end

  @doc """
  Select all non-manifold vertices or edges

  ## Options

  - `:extend` (`BOOLEAN`) — Extend the selection
  - `:use_wire` (`BOOLEAN`) — Wire edges
  - `:use_boundary` (`BOOLEAN`) — Boundary edges
  - `:use_multi_face` (`BOOLEAN`) — Edges shared by more than two faces
  - `:use_non_contiguous` (`BOOLEAN`) — Edges between faces pointing in alternate directions
  - `:use_verts` (`BOOLEAN`) — Vertices connecting multiple face regions
  """
  @spec select_non_manifold(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_non_manifold(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "select_non_manifold", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.select_non_manifold` to an `Impeller.Transaction`.
  """
  @spec tx_select_non_manifold(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_non_manifold(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "select_non_manifold", kwargs, opts)
  end

  @doc """
  Deselect every Nth element starting from the active vertex, edge or face

  ## Options

  - `:skip` (`INT`) — Number of deselected elements in the repetitive sequence
  - `:nth` (`INT`) — Number of selected elements in the repetitive sequence
  - `:offset` (`INT`) — Offset from the starting point
  """
  @spec select_nth(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_nth(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "select_nth", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.select_nth` to an `Impeller.Transaction`.
  """
  @spec tx_select_nth(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_nth(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "select_nth", kwargs, opts)
  end

  @doc """
  Select the previous element (using selection order)
  """
  @spec select_prev_item(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_prev_item(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "select_prev_item", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.select_prev_item` to an `Impeller.Transaction`.
  """
  @spec tx_select_prev_item(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_prev_item(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "select_prev_item", kwargs, opts)
  end

  @doc """
  Randomly select vertices

  ## Options

  - `:ratio` (`FLOAT`) — Portion of items to select randomly
  - `:seed` (`INT`) — Seed for the random number generator
  - `:action` (`ENUM`) — Selection action to execute (values: `"SELECT"`, `"DESELECT"`)
  """
  @spec select_random(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_random(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "select_random", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.select_random` to an `Impeller.Transaction`.
  """
  @spec tx_select_random(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_random(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "select_random", kwargs, opts)
  end

  @doc """
  Select similar vertices, edges or faces by property types

  ## Options

  - `:type` (`ENUM`) (values: `"VERT_NORMAL"`, `"VERT_FACES"`, `"VERT_GROUPS"`, `"VERT_EDGES"`, `"VERT_CREASE"`, `"EDGE_LENGTH"`, `"EDGE_DIR"`, `"EDGE_FACES"`)
  - `:compare` (`ENUM`) (values: `"EQUAL"`, `"GREATER"`, `"LESS"`)
  - `:threshold` (`FLOAT`)
  """
  @spec select_similar(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_similar(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "select_similar", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.select_similar` to an `Impeller.Transaction`.
  """
  @spec tx_select_similar(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_similar(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "select_similar", kwargs, opts)
  end

  @doc """
  Select similar face regions to the current selection
  """
  @spec select_similar_region(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_similar_region(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "select_similar_region", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.select_similar_region` to an `Impeller.Transaction`.
  """
  @spec tx_select_similar_region(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_similar_region(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "select_similar_region", kwargs, opts)
  end

  @doc """
  Select vertices without a group

  ## Options

  - `:extend` (`BOOLEAN`) — Extend the selection
  """
  @spec select_ungrouped(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def select_ungrouped(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "select_ungrouped", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.select_ungrouped` to an `Impeller.Transaction`.
  """
  @spec tx_select_ungrouped(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_select_ungrouped(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "select_ungrouped", kwargs, opts)
  end

  @doc """
  Separate selected geometry into a new mesh

  ## Options

  - `:type` (`ENUM`) (values: `"SELECTED"`, `"MATERIAL"`, `"LOOSE"`)
  """
  @spec separate(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def separate(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "separate", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.separate` to an `Impeller.Transaction`.
  """
  @spec tx_separate(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_separate(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "separate", kwargs, opts)
  end

  @doc """
  Set the custom normals from the selected faces ones

  ## Options

  - `:keep_sharp` (`BOOLEAN`) — Do not set sharp edges to face
  """
  @spec set_normals_from_faces(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def set_normals_from_faces(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "set_normals_from_faces", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.set_normals_from_faces` to an `Impeller.Transaction`.
  """
  @spec tx_set_normals_from_faces(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_set_normals_from_faces(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "set_normals_from_faces", kwargs, opts)
  end

  @doc """
  Set edge sharpness based on the angle between neighboring faces

  ## Options

  - `:angle` (`FLOAT`)
  - `:extend` (`BOOLEAN`) — Add new sharp edges without clearing existing sharp edges
  """
  @spec set_sharpness_by_angle(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def set_sharpness_by_angle(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "set_sharpness_by_angle", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.set_sharpness_by_angle` to an `Impeller.Transaction`.
  """
  @spec tx_set_sharpness_by_angle(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_set_sharpness_by_angle(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "set_sharpness_by_angle", kwargs, opts)
  end

  @doc """
  Apply selected vertex locations to all other shape keys
  """
  @spec shape_propagate_to_all(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def shape_propagate_to_all(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "shape_propagate_to_all", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.shape_propagate_to_all` to an `Impeller.Transaction`.
  """
  @spec tx_shape_propagate_to_all(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_shape_propagate_to_all(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "shape_propagate_to_all", kwargs, opts)
  end

  @doc """
  Select shortest path between two selections

  ## Options

  - `:edge_mode` (`ENUM`) — The edge flag to tag when selecting the shortest path (values: `"SELECT"`, `"SEAM"`, `"SHARP"`, `"CREASE"`, `"BEVEL"`, `"FREESTYLE"`)
  - `:use_face_step` (`BOOLEAN`) — Traverse connected faces (includes diagonals and edge-rings)
  - `:use_topology_distance` (`BOOLEAN`) — Find the minimum number of steps, ignoring spatial distance
  - `:use_fill` (`BOOLEAN`) — Select all paths between the source/destination elements
  - `:skip` (`INT`) — Number of deselected elements in the repetitive sequence
  - `:nth` (`INT`) — Number of selected elements in the repetitive sequence
  - `:offset` (`INT`) — Offset from the starting point
  - `:index` (`INT`)
  """
  @spec shortest_path_pick(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def shortest_path_pick(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "shortest_path_pick", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.shortest_path_pick` to an `Impeller.Transaction`.
  """
  @spec tx_shortest_path_pick(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_shortest_path_pick(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "shortest_path_pick", kwargs, opts)
  end

  @doc """
  Select shortest path between two vertices/edges/faces

  ## Options

  - `:edge_mode` (`ENUM`) — The edge flag to tag when selecting the shortest path (values: `"SELECT"`, `"SEAM"`, `"SHARP"`, `"CREASE"`, `"BEVEL"`, `"FREESTYLE"`)
  - `:use_face_step` (`BOOLEAN`) — Traverse connected faces (includes diagonals and edge-rings)
  - `:use_topology_distance` (`BOOLEAN`) — Find the minimum number of steps, ignoring spatial distance
  - `:use_fill` (`BOOLEAN`) — Select all paths between the source/destination elements
  - `:skip` (`INT`) — Number of deselected elements in the repetitive sequence
  - `:nth` (`INT`) — Number of selected elements in the repetitive sequence
  - `:offset` (`INT`) — Offset from the starting point
  """
  @spec shortest_path_select(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def shortest_path_select(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "shortest_path_select", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.shortest_path_select` to an `Impeller.Transaction`.
  """
  @spec tx_shortest_path_select(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_shortest_path_select(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "shortest_path_select", kwargs, opts)
  end

  @doc """
  Smooth custom normals based on adjacent vertex normals

  ## Options

  - `:factor` (`FLOAT`) — Specifies weight of smooth vs original normal
  """
  @spec smooth_normals(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def smooth_normals(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "smooth_normals", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.smooth_normals` to an `Impeller.Transaction`.
  """
  @spec tx_smooth_normals(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_smooth_normals(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "smooth_normals", kwargs, opts)
  end

  @doc """
  Create a solid skin by extruding, compensating for sharp angles

  ## Options

  - `:thickness` (`FLOAT`)
  """
  @spec solidify(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def solidify(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "solidify", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.solidify` to an `Impeller.Transaction`.
  """
  @spec tx_solidify(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_solidify(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "solidify", kwargs, opts)
  end

  @doc """
  The order of selected vertices/edges/faces is modified, based on a given method

  ## Options

  - `:type` (`ENUM`) — Type of reordering operation to apply (values: `"VIEW_ZAXIS"`, `"VIEW_XAXIS"`, `"CURSOR_DISTANCE"`, `"MATERIAL"`, `"SELECTED"`, `"RANDOMIZE"`, `"REVERSE"`)
  - `:elements` (`ENUM`) — Which elements to affect (vertices, edges and/or faces) (values: `"VERT"`, `"EDGE"`, `"FACE"`)
  - `:reverse` (`BOOLEAN`) — Reverse the sorting effect
  - `:seed` (`INT`) — Seed for random-based operations
  """
  @spec sort_elements(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def sort_elements(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "sort_elements", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.sort_elements` to an `Impeller.Transaction`.
  """
  @spec tx_sort_elements(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_sort_elements(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "sort_elements", kwargs, opts)
  end

  @doc """
  Space the vertices in a regular distribution on the loop

  ## Options

  - `:factor` (`FLOAT`) — Spacing effect factor
  - `:interpolation` (`ENUM`) — Algorithm used for interpolation (values: `"CUBIC"`, `"LINEAR"`)
  - `:lock` (`BOOLEAN`) — Lock editing of the axis
  """
  @spec space_edge_loops_evenly(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def space_edge_loops_evenly(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "space_edge_loops_evenly", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.space_edge_loops_evenly` to an `Impeller.Transaction`.
  """
  @spec tx_space_edge_loops_evenly(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_space_edge_loops_evenly(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "space_edge_loops_evenly", kwargs, opts)
  end

  @doc """
  Extrude selected vertices in a circle around the cursor in indicated viewport

  ## Options

  - `:steps` (`INT`) — Steps
  - `:dupli` (`BOOLEAN`)
  - `:angle` (`FLOAT`) — Rotation for each step
  - `:use_auto_merge` (`BOOLEAN`) — Merge first/last when the angle is a full revolution
  - `:use_normal_flip` (`BOOLEAN`)
  - `:center` (`FLOAT`) — Center in global view space
  - `:axis` (`FLOAT`) — Axis in global view space
  """
  @spec spin(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def spin(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "spin", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.spin` to an `Impeller.Transaction`.
  """
  @spec tx_spin(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_spin(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "spin", kwargs, opts)
  end

  @doc """
  Split off selected geometry from connected unselected geometry
  """
  @spec split(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def split(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "split", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.split` to an `Impeller.Transaction`.
  """
  @spec tx_split(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_split(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "split", kwargs, opts)
  end

  @doc """
  Split custom normals of selected vertices
  """
  @spec split_normals(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def split_normals(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "split_normals", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.split_normals` to an `Impeller.Transaction`.
  """
  @spec tx_split_normals(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_split_normals(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "split_normals", kwargs, opts)
  end

  @doc """
  Subdivide selected edges

  ## Options

  - `:number_cuts` (`INT`)
  - `:smoothness` (`FLOAT`) — Smoothness factor
  - `:ngon` (`BOOLEAN`) — When disabled, newly created faces are limited to 3 and 4 sided faces
  - `:quadcorner` (`ENUM`) — How to subdivide quad corners (anything other than Straight Cut will prevent n-gons) (values: `"INNERVERT"`, `"PATH"`, `"STRAIGHT_CUT"`, `"FAN"`)
  - `:fractal` (`FLOAT`) — Fractal randomness factor
  - `:fractal_along_normal` (`FLOAT`) — Apply fractal displacement along normal only
  - `:seed` (`INT`) — Seed for the random number generator
  """
  @spec subdivide(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def subdivide(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "subdivide", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.subdivide` to an `Impeller.Transaction`.
  """
  @spec tx_subdivide(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_subdivide(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "subdivide", kwargs, opts)
  end

  @doc """
  Subdivide perpendicular edges to the selected edge-ring

  ## Options

  - `:number_cuts` (`INT`)
  - `:interpolation` (`ENUM`) — Interpolation method (values: `"LINEAR"`, `"PATH"`, `"SURFACE"`)
  - `:smoothness` (`FLOAT`) — Smoothness factor
  - `:profile_shape_factor` (`FLOAT`) — How much intermediary new edges are shrunk/expanded
  - `:profile_shape` (`ENUM`) — Shape of the profile (values: `"SMOOTH"`, `"SPHERE"`, `"ROOT"`, `"INVERSE_SQUARE"`, `"SHARP"`, `"LINEAR"`)
  """
  @spec subdivide_edgering(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def subdivide_edgering(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "subdivide_edgering", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.subdivide_edgering` to an `Impeller.Transaction`.
  """
  @spec tx_subdivide_edgering(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_subdivide_edgering(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "subdivide_edgering", kwargs, opts)
  end

  @doc """
  Enforce symmetry (both form and topological) across an axis

  ## Options

  - `:direction` (`ENUM`) — Which sides to copy from and to (values: `"NEGATIVE_X"`, `"POSITIVE_X"`, `"NEGATIVE_Y"`, `"POSITIVE_Y"`, `"NEGATIVE_Z"`, `"POSITIVE_Z"`)
  - `:threshold` (`FLOAT`) — Limit for snap middle vertices to the axis center
  """
  @spec symmetrize(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def symmetrize(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "symmetrize", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.symmetrize` to an `Impeller.Transaction`.
  """
  @spec tx_symmetrize(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_symmetrize(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "symmetrize", kwargs, opts)
  end

  @doc """
  Snap vertex pairs to their mirrored locations

  ## Options

  - `:direction` (`ENUM`) — Which sides to copy from and to (values: `"NEGATIVE_X"`, `"POSITIVE_X"`, `"NEGATIVE_Y"`, `"POSITIVE_Y"`, `"NEGATIVE_Z"`, `"POSITIVE_Z"`)
  - `:threshold` (`FLOAT`) — Distance within which matching vertices are searched
  - `:factor` (`FLOAT`) — Mix factor of the locations of the vertices
  - `:use_center` (`BOOLEAN`) — Snap middle vertices to the axis center
  - `:use_topology` (`BOOLEAN`) — Use topology to find mirrored vertices instead of spatial proximity
  """
  @spec symmetry_snap(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def symmetry_snap(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "symmetry_snap", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.symmetry_snap` to an `Impeller.Transaction`.
  """
  @spec tx_symmetry_snap(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_symmetry_snap(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "symmetry_snap", kwargs, opts)
  end

  @doc """
  Merge triangles into four sided polygons where possible

  ## Options

  - `:face_threshold` (`FLOAT`) — Face angle limit
  - `:shape_threshold` (`FLOAT`) — Shape angle limit
  - `:topology_influence` (`FLOAT`) — How much to prioritize regular grids of quads as well as quads that touch existing quads
  - `:uvs` (`BOOLEAN`)
  - `:vcols` (`BOOLEAN`)
  - `:seam` (`BOOLEAN`)
  - `:sharp` (`BOOLEAN`)
  - `:materials` (`BOOLEAN`)
  - `:deselect_joined` (`BOOLEAN`) — Only select remaining triangles that were not merged
  """
  @spec tris_convert_to_quads(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def tris_convert_to_quads(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "tris_convert_to_quads", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.tris_convert_to_quads` to an `Impeller.Transaction`.
  """
  @spec tx_tris_convert_to_quads(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_tris_convert_to_quads(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "tris_convert_to_quads", kwargs, opts)
  end

  @doc """
  Un-subdivide selected edges and faces

  ## Options

  - `:iterations` (`INT`) — Number of times to un-subdivide
  """
  @spec unsubdivide(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def unsubdivide(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "unsubdivide", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.unsubdivide` to an `Impeller.Transaction`.
  """
  @spec tx_unsubdivide(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_unsubdivide(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "unsubdivide", kwargs, opts)
  end

  @doc """
  Add UV map
  """
  @spec uv_texture_add(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def uv_texture_add(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "uv_texture_add", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.uv_texture_add` to an `Impeller.Transaction`.
  """
  @spec tx_uv_texture_add(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_uv_texture_add(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "uv_texture_add", kwargs, opts)
  end

  @doc """
  Remove UV map
  """
  @spec uv_texture_remove(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def uv_texture_remove(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "uv_texture_remove", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.uv_texture_remove` to an `Impeller.Transaction`.
  """
  @spec tx_uv_texture_remove(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_uv_texture_remove(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "uv_texture_remove", kwargs, opts)
  end

  @doc """
  Flip direction of UV coordinates inside faces
  """
  @spec uvs_reverse(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def uvs_reverse(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "uvs_reverse", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.uvs_reverse` to an `Impeller.Transaction`.
  """
  @spec tx_uvs_reverse(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_uvs_reverse(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "uvs_reverse", kwargs, opts)
  end

  @doc """
  Rotate UV coordinates inside faces

  ## Options

  - `:use_ccw` (`BOOLEAN`)
  """
  @spec uvs_rotate(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def uvs_rotate(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "uvs_rotate", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.uvs_rotate` to an `Impeller.Transaction`.
  """
  @spec tx_uvs_rotate(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_uvs_rotate(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "uvs_rotate", kwargs, opts)
  end

  @doc """
  Connect selected vertices of faces, splitting the face
  """
  @spec vert_connect(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vert_connect(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "vert_connect", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.vert_connect` to an `Impeller.Transaction`.
  """
  @spec tx_vert_connect(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_vert_connect(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "vert_connect", kwargs, opts)
  end

  @doc """
  Split concave faces by connecting vertices to make them convex
  """
  @spec vert_connect_concave(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vert_connect_concave(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "vert_connect_concave", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.vert_connect_concave` to an `Impeller.Transaction`.
  """
  @spec tx_vert_connect_concave(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_vert_connect_concave(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "vert_connect_concave", kwargs, opts)
  end

  @doc """
  Split non-planar faces that exceed the angle threshold

  ## Options

  - `:angle_limit` (`FLOAT`) — Angle limit
  """
  @spec vert_connect_nonplanar(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vert_connect_nonplanar(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "vert_connect_nonplanar", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.vert_connect_nonplanar` to an `Impeller.Transaction`.
  """
  @spec tx_vert_connect_nonplanar(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_vert_connect_nonplanar(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "vert_connect_nonplanar", kwargs, opts)
  end

  @doc """
  Connect vertices by their selection order, creating edges, splitting faces
  """
  @spec vert_connect_path(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vert_connect_path(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "vert_connect_path", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.vert_connect_path` to an `Impeller.Transaction`.
  """
  @spec tx_vert_connect_path(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_vert_connect_path(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "vert_connect_path", kwargs, opts)
  end

  @doc """
  Flatten angles of selected vertices

  ## Options

  - `:factor` (`FLOAT`) — Smoothing factor
  - `:repeat` (`INT`) — Number of times to smooth the mesh
  - `:xaxis` (`BOOLEAN`) — Smooth along the X axis
  - `:yaxis` (`BOOLEAN`) — Smooth along the Y axis
  - `:zaxis` (`BOOLEAN`) — Smooth along the Z axis
  - `:wait_for_input` (`BOOLEAN`)
  """
  @spec vertices_smooth(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertices_smooth(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "vertices_smooth", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.vertices_smooth` to an `Impeller.Transaction`.
  """
  @spec tx_vertices_smooth(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_vertices_smooth(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "vertices_smooth", kwargs, opts)
  end

  @doc """
  Laplacian smooth of selected vertices

  ## Options

  - `:repeat` (`INT`)
  - `:lambda_factor` (`FLOAT`)
  - `:lambda_border` (`FLOAT`)
  - `:use_x` (`BOOLEAN`) — Smooth object along X axis
  - `:use_y` (`BOOLEAN`) — Smooth object along Y axis
  - `:use_z` (`BOOLEAN`) — Smooth object along Z axis
  - `:preserve_volume` (`BOOLEAN`) — Apply volume preservation after smooth
  """
  @spec vertices_smooth_laplacian(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def vertices_smooth_laplacian(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "vertices_smooth_laplacian", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.vertices_smooth_laplacian` to an `Impeller.Transaction`.
  """
  @spec tx_vertices_smooth_laplacian(Transaction.t(), keyword() | map(), keyword()) ::
          Transaction.t()
  def tx_vertices_smooth_laplacian(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "vertices_smooth_laplacian", kwargs, opts)
  end

  @doc """
  Create a solid wireframe from faces

  ## Options

  - `:use_boundary` (`BOOLEAN`) — Inset face boundaries
  - `:use_even_offset` (`BOOLEAN`) — Scale the offset to give more even thickness
  - `:use_relative_offset` (`BOOLEAN`) — Scale the offset by surrounding geometry
  - `:use_replace` (`BOOLEAN`) — Remove original faces
  - `:thickness` (`FLOAT`)
  - `:offset` (`FLOAT`)
  - `:use_crease` (`BOOLEAN`) — Crease hub edges for an improved subdivision surface
  - `:crease_weight` (`FLOAT`)
  """
  @spec wireframe(GenServer.server(), keyword() | map(), keyword()) ::
          {:ok, MapSet.t()} | {:error, Error.t()}
  def wireframe(session, kwargs \\ [], opts \\ []) do
    Impeller.op(session, "mesh", "wireframe", kwargs, opts)
  end

  @doc """
  Appends `bpy.ops.mesh.wireframe` to an `Impeller.Transaction`.
  """
  @spec tx_wireframe(Transaction.t(), keyword() | map(), keyword()) :: Transaction.t()
  def tx_wireframe(%Transaction{} = tx, kwargs \\ [], opts \\ []) do
    Transaction.op(tx, "mesh", "wireframe", kwargs, opts)
  end
end
