# Impeller

Direct Blender automation and interactive control from Elixir via the CPython C API (`bpy`).

Impeller compiles a CPython Stable ABI (`Py_LIMITED_API=0x030B0000` / `abi3`) C extension (`_impeller_bridge.abi3.so`) statically linked with Erlang's `erl_interface` (`libei.a`). Loaded directly inside your installed Blender, it exposes CPython C-API calls (`PyImport_ImportModule`, `PyObject_GetAttrString`, `PyObject_SetAttrString`, `PyObject_Call`, `PyObject_GetBuffer`, `foreach_get`/`foreach_set`) over framed Erlang External Term Format (ETF) sockets — with no Python source generation or `eval`.

The exact same Elixir code runs against:

- **Headless batch workers** (`Impeller.start_headless/1`, `Impeller.Pool`)
- **Live interactive Blender GUI sessions** (`Impeller.connect_live/1` + `impeller_live.py` addon)
- **Isolated multi-user workspaces** with opt-in collaboration (`Impeller.Workspace`)

## Installation

Add `:impeller` to your `mix.exs` dependencies:

```elixir
def deps do
  [
    {:impeller, "~> 0.2"}
  ]
end
```

### System Requirements

- Elixir `~> 1.18` / Erlang/OTP with `erl_interface`
- C11 compiler (`clang` or `gcc`) and `make` on macOS/Linux, or MSVC (`cl` + `nmake` from Visual Studio Build Tools) on Windows
- Python 3.11+ development headers (`Python.h`, auto-detected or overridden with `IMPELLER_PYTHON_INCLUDE`, plus `python3.lib` / `IMPELLER_PYTHON_LIB` on Windows)
- Blender 4.2+ or 5.x (auto-detected on `PATH`, `/Applications/Blender.app`, `C:/Program Files/Blender Foundation/Blender */blender.exe`, or via `IMPELLER_BLENDER_BIN`)

#### Windows Notes

- Run `mix compile` from a **Developer Command Prompt for VS** (so `cl` and `nmake` are on `PATH`); `elixir_make` builds `priv/_impeller_bridge.pyd` via `Makefile.win` linked against `python3.lib`, Erlang `ei_md.lib`, and `ws2_32.lib`.
- Override Python paths if auto-detection does not match your install: set `IMPELLER_PYTHON_INCLUDE` (directory containing `Python.h`) and `IMPELLER_PYTHON_LIB` (path to `python3.lib`).
- Headless sessions automatically use an ephemeral `127.0.0.1` loopback TCP port instead of Unix domain sockets.
- Live GUI sessions default to TCP loopback `127.0.0.1:41337` (or pass `Impeller.connect_live(host: "127.0.0.1", port: 41337)`).

## Quick Start

### Headless Batch Session

```elixir
{:ok, session} = Impeller.start_headless()
{:ok, _} = Impeller.Scene.reset(session, use_empty: true)

{:ok, loc} =
  Impeller.transaction(session, [return: {:to_term, :loc, 2}], fn tx ->
    tx
    |> Impeller.Ops.Mesh.tx_primitive_cylinder_add(vertices: 32, radius: 1.0, depth: 0.25)
    |> Impeller.Transaction.get_path(:bpy, [:context, :active_object], as: :obj)
    |> Impeller.Transaction.set_attrs(:obj, name: "Pedestal", location: {0.0, 0.0, 0.5})
    |> Impeller.Transaction.getattr(:obj, :location, as: :loc)
  end)

{:ok, _} = Impeller.Mesh.export_glb(session, "pedestal.glb")
:ok = Impeller.stop(session)
```

### Zero-Copy Mesh Geometry (`foreach_get` / `foreach_set`)

```elixir
verts = [{0.0, 0.0, 0.0}, {1.0, 0.0, 0.0}, {1.0, 1.0, 0.0}, {0.0, 1.0, 0.0}]
{:ok, _ref} = Impeller.Mesh.create(session, "Quad", verts, [], [[0, 1, 2, 3]])

{:ok, {4, f32_bin}} = Impeller.Mesh.get_vertices_binary(session, "Quad")
```

### Live Interactive Blender GUI

1. Install the addon into Blender:

```bash
mix impeller.install_addon
```

2. In Blender: **Preferences → Add-ons → enable "Impeller Live Bridge"** (adds a **View3D → Sidebar → Impeller** status panel and listens on `~/.impeller/live.sock`).
3. Connect from Elixir / `iex`:

```elixir
{:ok, session} = Impeller.connect_live()

Impeller.transaction(session, [undo: "Add Monkey"], fn tx ->
  Impeller.Ops.Mesh.tx_primitive_monkey_add(tx, size: 2.0, location: {0.0, 0.0, 1.0})
end)
```

Transactions with `undo: "Label"` push a single Blender undo step so **Cmd+Z / Ctrl+Z** reverts the whole Elixir action cleanly.

### Parallel Headless Worker Pool

```elixir
{:ok, pool} = Impeller.Pool.start_link(size: 4)

Impeller.Pool.run(pool, fn session ->
  {:ok, _} = Impeller.Scene.reset(session)
  {:ok, _} = Impeller.Ops.Mesh.primitive_cube_add(session, size: 2.0)
  {:ok, _} = Impeller.Mesh.export_glb(session, "/tmp/cube.glb")
end)
```

### Multi-User Isolated Workspaces & Opt-In Collaboration

For shared servers, `Impeller.Workspace` runs each workspace inside its own sandboxed headless Blender OS process:

- Immutable C-level module allowlist (`bpy`, `bmesh`, `mathutils`, `math` — blocks `os`, `subprocess`, `builtins`, and dunder escapes)
- Dual-layer filesystem jailing (Elixir + C bridge) inside `<root_dir>/<workspace_id>/`, rejecting `..` traversal and symlink escapes
- `--disable-autoexec`, `--factory-startup`, `0600` Unix sockets, per-workspace `TMPDIR`, idle `.blend` hibernation/restore, and hard `SIGKILL` timeout recovery
- Private by default; owners explicitly opt collaborators in with `:viewer` (read-only) or `:editor` (read/write) roles

```elixir
{:ok, _} = Impeller.Workspace.start_link(name: MyApp.Workspaces, root_dir: "/var/lib/impeller")
{:ok, _} = Impeller.Workspace.create(MyApp.Workspaces, "chair_v1", owner: "alice")

:ok = Impeller.Workspace.invite(MyApp.Workspaces, "chair_v1", "alice", "bob", role: :viewer)
{:ok, names} = Impeller.Workspace.object_names(MyApp.Workspaces, "chair_v1", "bob")

:ok = Impeller.Workspace.invite(MyApp.Workspaces, "chair_v1", "alice", "bob", role: :editor)
{:ok, _} = Impeller.Workspace.export_glb(MyApp.Workspaces, "chair_v1", "bob", "exports/chair.glb")

:ok = Impeller.Workspace.revoke(MyApp.Workspaces, "chair_v1", "alice", "bob")
```

### Generating Elixir Bindings from Blender RNA

Impeller ships pre-generated bindings for `mesh`, `object`, `wm`, `export_scene`, and `import_scene`, and can generate formatted bindings for any `bpy.ops` category in your Blender installation:

```bash
mix impeller.gen.ops armature material modifier node render
```

## License

MIT — see [LICENSE](LICENSE).
