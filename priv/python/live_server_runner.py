import argparse
import os
import sys
import threading
import time

import bpy
from bpy.app.handlers import persistent


def parse_args():
    argv = sys.argv
    if "--" in argv:
        argv = argv[argv.index("--") + 1 :]
    else:
        argv = []
    parser = argparse.ArgumentParser(description="Impeller live server runner")
    parser.add_argument("--priv", required=True, help="Path to Impeller priv directory")
    parser.add_argument("--socket", default=None, help="Unix domain socket path to listen on")
    parser.add_argument("--tcp-host", default="127.0.0.1", help="TCP host")
    parser.add_argument("--tcp-port", type=int, default=None, help="TCP port (0 for ephemeral)")
    parser.add_argument("--poll-interval", type=float, default=0.01, help="Main-thread poll interval in seconds")
    parser.add_argument("--blocking-poll", action="store_true", help="Pump poll() in a foreground loop (for --background testing)")
    return parser.parse_args(argv)


def main():
    args = parse_args()
    if args.priv not in sys.path:
        sys.path.insert(0, args.priv)

    import _impeller_bridge

    @persistent
    def _on_load_post(_dummy):
        _impeller_bridge.bump_generation()

    bpy.app.handlers.load_post.append(_on_load_post)

    if args.socket:
        parent = os.path.dirname(args.socket)
        if parent:
            os.makedirs(parent, exist_ok=True)
        _impeller_bridge.start_server_unix(args.socket)
        print(f"IMPELLER_LIVE_READY unix {args.socket}", flush=True)
    elif args.tcp_port is not None:
        bound_port = _impeller_bridge.start_server_tcp(args.tcp_host, args.tcp_port)
        print(f"IMPELLER_LIVE_READY tcp {args.tcp_host}:{bound_port}", flush=True)
    else:
        raise SystemExit("Either --socket or --tcp-port must be provided")

    if args.blocking_poll:
        stop_event = threading.Event()

        def _watch_stdin():
            try:
                while sys.stdin.buffer.read(64):
                    pass
            except Exception:
                pass
            stop_event.set()

        threading.Thread(target=_watch_stdin, daemon=True).start()

        try:
            while not stop_event.is_set():
                rc = _impeller_bridge.poll(64)
                if rc < 0:
                    break
                if rc == 0:
                    time.sleep(args.poll_interval)
        finally:
            _impeller_bridge.stop_server()
            if _on_load_post in bpy.app.handlers.load_post:
                bpy.app.handlers.load_post.remove(_on_load_post)
    else:
        def _timer_poll():
            rc = _impeller_bridge.poll(64)
            if rc < 0:
                _impeller_bridge.stop_server()
                return None
            return args.poll_interval

        bpy.app.timers.register(_timer_poll, first_interval=args.poll_interval, persistent=True)


if __name__ == "__main__":
    main()
