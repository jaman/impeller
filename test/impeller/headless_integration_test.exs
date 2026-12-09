defmodule Impeller.HeadlessIntegrationTest do
  use ExUnit.Case, async: false

  alias Impeller.{Error, Mesh, Ops, Ref, RNA, Scene, Transaction}

  setup_all do
    {:ok, session} =
      DynamicSupervisor.start_child(
        Impeller.SessionSupervisor,
        {Impeller.Session, mode: :headless}
      )

    on_exit(fn ->
      DynamicSupervisor.terminate_child(Impeller.SessionSupervisor, session)
    end)

    %{session: session}
  end

  setup %{session: session} do
    assert {:ok, status} = Scene.reset(session, use_empty: true)
    assert MapSet.member?(status, "FINISHED")
    :ok
  end

  test "ping, stats, and direct Python C-API primitives", %{session: session} do
    assert {:ok, {:pong, gen}} = Impeller.ping(session)
    assert is_integer(gen) and gen >= 1

    assert {:ok, stats} = Impeller.stats(session)
    assert stats.generation == gen
    assert is_binary(stats.python_version)

    assert {:ok, %Ref{generation: 0} = math_mod} = Impeller.import_module(session, "math")
    assert {:ok, pi} = Impeller.getattr(math_mod, :pi)
    assert_in_delta pi, :math.pi(), 1.0e-12

    assert {:ok, root} = Impeller.call_method(math_mod, :sqrt, [144])
    assert_in_delta root, 12.0, 1.0e-12

    assert {:ok, %Ref{} = builtins} = Impeller.import_module(session, "builtins")
    assert {:ok, %Ref{} = py_dict} = Impeller.call_method(builtins, :dict, [], a: 1, b: 2)
    assert {:ok, 1} = Impeller.getitem(py_dict, "a")
    assert {:ok, nil} = Impeller.setitem(py_dict, "c", 3)
    assert {:ok, 3} = Impeller.length(py_dict)
    assert {:ok, %{"a" => 1, "b" => 2, "c" => 3}} = Impeller.to_term(py_dict)
    assert {:ok, nil} = Impeller.delitem(py_dict, "b")
    assert {:ok, 2} = Impeller.length(py_dict)
    assert {:ok, "dict"} = Impeller.type_name(py_dict)
    assert {:ok, repr_str} = Impeller.repr(py_dict)
    assert repr_str =~ "'c': 3"
    assert {:ok, nil} = Impeller.release(py_dict)
  end

  test "propagates structured Python exceptions", %{session: session} do
    assert {:ok, bpy} = Impeller.import_module(session, "bpy")
    assert {:ok, data} = Impeller.getattr(bpy, :data)
    assert {:ok, objects} = Impeller.getattr(data, :objects)

    assert {:error, %Error{kind: :python_error, type: "KeyError"} = err} =
             Impeller.getitem(objects, "DoesNotExist")

    assert err.message =~ "DoesNotExist"
    assert is_binary(err.traceback)
  end

  test "invalidates stale scene handles across Scene.reset/1", %{session: session} do
    assert {:ok, _} = Ops.Mesh.primitive_cube_add(session, size: 2.0)
    assert {:ok, %Ref{generation: gen_before} = cube_ref} = Scene.get_object(session, "Cube")
    assert gen_before >= 1

    assert {:ok, _} = Scene.reset(session, use_empty: true)

    assert {:error, %Error{kind: :stale_handle, details: details}} =
             Impeller.getattr(cube_ref, :name)

    assert details.handle_generation == gen_before
    assert details.expected_generation > gen_before
  end

  test "executes atomic transactions with bindings and generated ops", %{session: session} do
    assert {:ok, final_loc} =
             Impeller.transaction(
               session,
               [undo: "Add pedestal", return: {:to_term, :loc, 2}],
               fn tx ->
                 tx
                 |> Ops.Mesh.tx_primitive_cylinder_add(vertices: 16, radius: 1.5, depth: 0.4)
                 |> Transaction.get_path(:bpy, [:context, :active_object], as: :pedestal)
                 |> Transaction.set_attrs(:pedestal,
                   name: "Pedestal",
                   location: {1.0, 2.5, -0.5}
                 )
                 |> Transaction.getattr(:pedestal, :location, as: :loc)
               end
             )

    assert [x, y, z] = final_loc
    assert_in_delta x, 1.0, 1.0e-5
    assert_in_delta y, 2.5, 1.0e-5
    assert_in_delta z, -0.5, 1.0e-5

    assert {:ok, ["Pedestal"]} = Scene.object_names(session)
    assert {:ok, _} = Scene.set_transform(session, "Pedestal", scale: {2.0, 2.0, 1.0})
    assert {:ok, transform} = Scene.get_transform(session, "Pedestal")
    assert Enum.map(transform.scale, &Float.round(&1, 4)) == [2.0, 2.0, 1.0]
  end

  test "zero-copy get_buffer and set_buffer via PEP 3118 buffer protocol", %{session: session} do
    assert {:ok, array_mod} = Impeller.import_module(session, "array")
    assert {:ok, arr_ref} = Impeller.call_method(array_mod, :array, ["f", [1.0, 2.0, 3.0, 4.0]])

    assert {:ok, %{data: raw, format: "f", itemsize: 4, shape: [4]}} =
             Impeller.get_buffer(arr_ref)

    assert raw ==
             <<1.0::float-native-32, 2.0::float-native-32, 3.0::float-native-32,
               4.0::float-native-32>>

    updated =
      <<10.0::float-native-32, 20.0::float-native-32, 30.0::float-native-32,
        40.0::float-native-32>>

    assert {:ok, nil} = Impeller.set_buffer(arr_ref, updated)
    assert {:ok, %{data: ^updated}} = Impeller.get_buffer(arr_ref)
    assert {:ok, nil} = Impeller.release(arr_ref)
  end

  test "creates mesh, mutates vertices via foreach_get/foreach_set, and round-trips GLB & .blend",
       %{session: session} do
    verts = [
      {0.0, 0.0, 0.0},
      {1.0, 0.0, 0.0},
      {1.0, 1.0, 0.0},
      {0.0, 1.0, 0.0}
    ]

    faces = [[0, 1, 2, 3]]

    assert {:ok, %Ref{}} = Mesh.create(session, "Quad", verts, [], faces)
    assert {:ok, 4} = Mesh.vertex_count(session, "Quad")
    assert {:ok, 1} = Mesh.polygon_count(session, "Quad")

    assert {:ok, read_back} = Mesh.get_vertices(session, "Quad")
    assert read_back == verts

    shifted = Enum.map(verts, fn {x, y, z} -> {x, y, z + 3.5} end)
    assert {:ok, _} = Mesh.set_vertices(session, "Quad", shifted)
    assert {:ok, ^shifted} = Mesh.get_vertices(session, "Quad")

    tmp_dir = Path.join(System.tmp_dir!(), "impeller_test_#{System.unique_integer([:positive])}")
    File.mkdir_p!(tmp_dir)
    on_exit(fn -> File.rm_rf(tmp_dir) end)

    glb_path = Path.join(tmp_dir, "quad.glb")
    blend_path = Path.join(tmp_dir, "quad.blend")

    assert {:ok, exp_status} = Mesh.export_glb(session, glb_path)
    assert MapSet.member?(exp_status, "FINISHED")
    assert File.stat!(glb_path).size > 0

    assert {:ok, save_status} = Scene.save_blend(session, blend_path)
    assert MapSet.member?(save_status, "FINISHED")

    assert {:ok, _} = Scene.reset(session, use_empty: true)
    assert {:ok, []} = Scene.object_names(session)

    assert {:ok, imp_status} = Mesh.import_glb(session, glb_path)
    assert MapSet.member?(imp_status, "FINISHED")
    assert {:ok, ["Quad"]} = Scene.object_names(session)
    assert {:ok, 4} = Mesh.vertex_count(session, "Quad")

    assert {:ok, _} = Scene.open_blend(session, blend_path)
    assert {:ok, ["Quad"]} = Scene.object_names(session)
  end

  test "introspects Blender RNA categories and operator properties", %{session: session} do
    assert {:ok, categories} = RNA.operator_categories(session)
    assert "mesh" in categories
    assert "object" in categories

    assert {:ok, info} = RNA.describe_operator(session, :mesh, :primitive_cube_add)
    assert info.category == "mesh"
    assert info.name == "primitive_cube_add"
    assert Enum.any?(info.properties, &(&1.identifier == "size" and &1.type == "FLOAT"))
  end
end
