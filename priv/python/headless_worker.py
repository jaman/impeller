import argparse
import os
import sys

import bpy
from bpy.app.handlers import persistent


def parse_args():
    argv = sys.argv
    if "--" in argv:
        argv = argv[argv.index("--") + 1 :]
    else:
        argv = []
    parser = argparse.ArgumentParser(description="Impeller headless Blender worker")
    parser.add_argument("--priv", required=True, help="Path to Impeller priv directory")
    parser.add_argument("--socket", default=None, help="Unix domain socket path")
    parser.add_argument("--host", default="127.0.0.1", help="Loopback TCP host (used with --port)")
    parser.add_argument("--port", type=int, default=None, help="Loopback TCP port")
    parser.add_argument("--no-watch-stdin", action="store_true", help="Disable stdin EOF shutdown watcher")
    parser.add_argument("--sandbox", action="store_true", help="Enable immutable C-level sandbox policy")
    parser.add_argument("--workspace-dir", default=None, help="Jailed workspace directory for sandbox path checks")
    parser.add_argument("--allow-module", action="append", default=None, help="Allowed Python module in sandbox mode")
    args = parser.parse_args(argv)
    if args.socket is None and args.port is None:
        parser.error("either --socket or --port is required")
    if args.socket is not None and args.port is not None:
        parser.error("pass either --socket or --port, not both")
    return args


def main():
    args = parse_args()
    if args.priv not in sys.path:
        sys.path.insert(0, args.priv)

    import _impeller_bridge

    if args.sandbox:
        if args.workspace_dir:
            os.makedirs(args.workspace_dir, exist_ok=True)
        _impeller_bridge.enable_sandbox(args.workspace_dir, args.allow_module)

    @persistent
    def _on_load_post(_dummy):
        _impeller_bridge.bump_generation()

    bpy.app.handlers.load_post.append(_on_load_post)

    try:
        if args.port is not None:
            _impeller_bridge.run_headless_tcp(args.host, args.port, not args.no_watch_stdin)
        else:
            _impeller_bridge.run_headless(args.socket, not args.no_watch_stdin)
    finally:
        if _on_load_post in bpy.app.handlers.load_post:
            bpy.app.handlers.load_post.remove(_on_load_post)


if __name__ == "__main__":
    main()
