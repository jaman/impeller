# Changelog

All notable changes to this project will be documented in this file.

## 0.1.0 (2026-12-10)

### Added

- CPython Stable ABI (`Py_LIMITED_API=0x030B0000`) + `erl_interface` C extension (`_impeller_bridge.abi3.so`) speaking framed Erlang External Term Format over Unix domain and TCP sockets.
- Direct Python C-API operations from Elixir (`import_module`, `getattr`, `setattr`, `call`, `call_method`, `getitem`, `setitem`, `delitem`, `length`, `dir`, `repr`, `type_name`, `to_term`, `get_buffer`, `set_buffer`, `foreach_get`, `foreach_set`, `release`).
- `Impeller.Session` supporting both supervised headless `blender --background` workers and live Blender GUI connections (`impeller_live.py` addon + `mix impeller.install_addon`).
- `Impeller.Transaction` atomic batch builder with named step bindings and live Blender undo push support (`undo: "Label"`).
- `Impeller.Mesh` and `Impeller.Scene` helpers for zero-copy float32 geometry transfer, transforms, `.blend` save/open, and GLB export/import.
- `Impeller.Pool` supervised headless worker pool with crash recovery.
- `Impeller.Workspace` and `Impeller.Sandbox` for process-isolated multi-user workspaces with immutable C-level sandboxing, dual-layer path jailing, opt-in `:viewer`/`:editor` RBAC collaboration, idle hibernation/autosave, and hard `SIGKILL` timeout recovery.
- `Impeller.RNA`, `Impeller.Codegen`, and `mix impeller.gen.ops` for generating formatted Elixir wrappers from Blender's runtime RNA metadata, plus pre-generated bindings for `mesh`, `object`, `wm`, `export_scene`, and `import_scene`.
