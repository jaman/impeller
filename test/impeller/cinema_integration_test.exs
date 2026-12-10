defmodule Impeller.CinemaIntegrationTest do
  use ExUnit.Case, async: false

  alias Impeller.{
    Animation,
    Camera,
    Compositor,
    Light,
    Ops,
    Pool,
    Render,
    Scene,
    Shader,
    World
  }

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
    assert {:ok, _} = Scene.reset(session, use_empty: true)
    :ok
  end

  test "builds cinematic studio scene with shaders, compositor, cameras, drivers, and EEVEE keyframe render",
       %{session: session} do
    assert {:ok, _} = Animation.set_frame_range(session, 1, 60, 60)

    assert {:ok, _} =
             World.setup_studio(session,
               background_color: "#05070c",
               background_strength: 0.35,
               volume_density: 0.02,
               volumetric_samples: 16
             )

    assert {:ok, _} =
             Compositor.setup_cinema(session,
               color_management: [view_transform: "AgX", exposure: 0.2],
               bloom: [type: "Bloom", quality: "Medium", threshold: 0.9, strength: 0.8, size: 0.6],
               dispersion: 0.004,
               film_grain: 0.04
             )

    assert {:ok, _} =
             Light.add_neon_bar(session, "NeonOrange",
               location: {-2.2, 2.5, 2.0},
               height: 4.0,
               color: "#ff7722",
               strength: 22.0,
               fill_energy: 140.0,
               aim_at: {0.0, 0.0, 0.8}
             )

    assert {:ok, _} =
             Light.add_neon_bar(session, "NeonCyan",
               location: {2.2, 2.5, 2.0},
               height: 4.0,
               color: "#22d3ee",
               strength: 22.0,
               fill_energy: 140.0,
               aim_at: {0.0, 0.0, 0.8}
             )

    assert {:ok, _} = Light.keyframe_energy(session, "NeonOrange_Fill", 140.0, 1)
    assert {:ok, _} = Light.keyframe_energy(session, "NeonOrange_Fill", 280.0, 30)

    assert {:ok, _} = Shader.metallic(session, "BrushedChrome", color: "#d8dee9", roughness: 0.14)
    assert {:ok, _} = Shader.heat_emissive(session, "ExhaustHeat", heat: 0.0, max_strength: 12.0)

    assert {:ok, _} =
             Shader.xray_wireframe(session, "XRayBlock",
               wire_color: "#38bdf8",
               xray: 0.0,
               strength: 8.0
             )

    assert {:ok, _} = Shader.translucent(session, "IntakeGlass", alpha: 0.3)

    assert {:ok, _} = Shader.keyframe_input(session, "ExhaustHeat", "HeatDrive", 0, 0.0, 1)
    assert {:ok, _} = Shader.keyframe_input(session, "ExhaustHeat", "HeatDrive", 0, 1.0, 30)
    assert {:ok, _} = Shader.keyframe_input(session, "XRayBlock", "XRayBlend", "Fac", 0.0, 1)
    assert {:ok, _} = Shader.keyframe_input(session, "XRayBlock", "XRayBlend", "Fac", 1.0, 45)

    assert {:ok, _} = Ops.Mesh.primitive_plane_add(session, size: 16.0, location: {0.0, 0.0, 0.0})
    assert {:ok, _} = Shader.metallic(session, "StudioFloor", color: "#151922", roughness: 0.22)
    assert {:ok, _} = Shader.assign(session, "Plane", "StudioFloor")

    assert {:ok, _} = Ops.Mesh.primitive_cube_add(session, size: 1.0, location: {0.0, 0.0, 0.8})
    assert {:ok, _} = Animation.add_modifier(session, "Cube", "bevel", width: 0.06, segments: 3)
    assert {:ok, _} = Shader.assign(session, "Cube", "XRayBlock")

    assert {:ok, _} =
             Animation.add_curve_tube(
               session,
               "ExhaustPipe",
               [{-0.4, 0.0, 0.7}, {-1.0, 0.3, 0.9}, {-1.4, 1.2, 0.6}],
               bevel_depth: 0.08
             )

    assert {:ok, _} = Shader.assign(session, "ExhaustPipe", "ExhaustHeat")

    assert {:ok, _} =
             Ops.Mesh.primitive_cylinder_add(
               session,
               vertices: 24,
               radius: 0.16,
               depth: 0.35,
               location: {0.0, 0.0, 1.2}
             )

    assert {:ok, _} = Shader.assign(session, "Cylinder", "BrushedChrome")

    assert {:ok, _} =
             Animation.add_driver(
               session,
               "Cylinder",
               "location",
               "1.2 + 0.25 * sin(2 * pi * frame / 30.0)",
               index: 2
             )

    assert {:ok, _} =
             Animation.keyframe_bulk(session, [
               {"Cube",
                [
                  %{frame: 1, location: {0.0, 0.0, 2.2}, scale: {0.7, 0.7, 0.7}},
                  %{frame: 20, location: {0.0, 0.0, 0.8}, scale: {1.0, 1.0, 1.0}}
                ]}
             ])

    assert {:ok, _} =
             Camera.add(session, "HeroCam",
               location: {0.0, -4.2, 1.6},
               aim_at: {0.0, 0.0, 0.8},
               lens: 45.0,
               dof: %{use_dof: true, focus_distance: 4.3, aperture_fstop: 2.0}
             )

    assert {:ok, _} =
             Camera.keyframe_orbit(session, "HeroCam", 1, 30,
               center: {0.0, 0.0, 0.8},
               radius: 4.2,
               height: {1.4, 2.0},
               start_angle_deg: -110.0,
               sweep_deg: 55.0,
               steps: 6
             )

    assert {:ok, _} =
             Camera.add(session, "CloseCam",
               location: {2.4, -2.2, 1.4},
               aim_at: {0.0, 0.0, 0.9},
               lens: 65.0,
               active: false
             )

    assert {:ok, _} = Camera.bind_at_frame(session, "HeroCam", 1)
    assert {:ok, _} = Camera.bind_at_frame(session, "CloseCam", 35)

    assert {:ok, _} =
             Render.configure_eevee(session,
               width: 320,
               height: 180,
               samples: 4,
               use_motion_blur: true,
               motion_blur_shutter: 0.45
             )

    tmp_dir =
      Path.join(System.tmp_dir!(), "impeller_cinema_#{System.unique_integer([:positive])}")

    on_exit(fn -> File.rm_rf(tmp_dir) end)

    progress_agent = start_supervised!({Agent, fn -> [] end})

    assert {:ok, rendered} =
             Render.render_frames(session, [1, 30, 45], tmp_dir,
               samples: 4,
               on_frame: fn frame, path, idx, total ->
                 Agent.update(progress_agent, &[{frame, Path.basename(path), idx, total} | &1])
               end
             )

    assert length(rendered) == 3
    bytes = Enum.map(rendered, fn {_f, path} -> File.read!(path) end)
    assert Enum.all?(bytes, &(byte_size(&1) > 1000))
    assert Enum.uniq(bytes) |> length() == 3

    events = Agent.get(progress_agent, &Enum.reverse/1)

    assert [
             {1, "frame_0001.png", 1, 3},
             {30, "frame_0030.png", 2, 3},
             {45, "frame_0045.png", 3, 3}
           ] =
             events

    blend_path = Path.join(tmp_dir, "cinema.blend")
    assert {:ok, _} = Scene.save_blend(session, blend_path)

    pool = start_supervised!({Pool, size: 2})

    par_dir = Path.join(tmp_dir, "parallel")

    assert {:ok, par_frames} =
             Render.render_parallel(pool, blend_path, [1, 15, 30, 45], par_dir,
               chunks: 2,
               samples: 2
             )

    assert Enum.map(par_frames, &elem(&1, 0)) == [1, 15, 30, 45]
    assert Enum.all?(par_frames, fn {_f, p} -> File.stat!(p).size > 1000 end)
  end
end
