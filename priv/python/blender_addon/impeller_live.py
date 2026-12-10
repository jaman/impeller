bl_info = {
    "name": "Impeller Live Bridge",
    "author": "Impeller",
    "version": (0, 1, 0),
    "blender": (4, 2, 0),
    "location": "View3D > Sidebar > Impeller",
    "description": "Connect a live Blender session to Elixir via the Impeller CPython C-API bridge.",
    "category": "Development",
}

import os
import sys

import bpy
from bpy.app.handlers import persistent
from bpy.props import BoolProperty, EnumProperty, FloatProperty, IntProperty, StringProperty

DEFAULT_PRIV_DIR = os.environ.get("IMPELLER_PRIV_DIR", "")
DEFAULT_SOCKET_PATH = os.path.expanduser("~/.impeller/live.sock")
DEFAULT_TRANSPORT = "TCP" if sys.platform == "win32" else "UNIX"

_bridge_module = None
_timer_registered = False


def _get_prefs(context=None):
    ctx = context or bpy.context
    addon = ctx.preferences.addons.get(__name__)
    return addon.preferences if addon else None


def _load_bridge(priv_dir):
    global _bridge_module
    if _bridge_module is not None:
        return _bridge_module
    if priv_dir and priv_dir not in sys.path:
        sys.path.insert(0, priv_dir)
    import _impeller_bridge

    _bridge_module = _impeller_bridge
    return _bridge_module


@persistent
def _on_load_post(_dummy):
    global _timer_registered
    if _bridge_module is not None:
        _bridge_module.bump_generation()
        if _bridge_module.status().get("running", False) and not bpy.app.timers.is_registered(_poll_timer):
            prefs = _get_prefs()
            interval = prefs.poll_interval if prefs else 0.01
            bpy.app.timers.register(_poll_timer, first_interval=interval, persistent=True)
            _timer_registered = True


def _poll_timer():
    global _timer_registered
    if _bridge_module is None:
        _timer_registered = False
        return None
    status = _bridge_module.status()
    if not status.get("running", False):
        _timer_registered = False
        return None
    rc = _bridge_module.poll(64)
    if rc < 0:
        _bridge_module.stop_server()
        _timer_registered = False
        return None
    prefs = _get_prefs()
    interval = prefs.poll_interval if prefs else 0.01
    return max(0.002, interval)


def start_bridge_server(context=None):
    global _timer_registered
    prefs = _get_prefs(context)
    priv_dir = prefs.priv_dir if prefs else DEFAULT_PRIV_DIR
    if not priv_dir or not os.path.isdir(priv_dir):
        raise RuntimeError(f"Impeller priv directory not found: {priv_dir!r}")

    bridge = _load_bridge(priv_dir)
    if bridge.status().get("running", False):
        return

    transport = prefs.transport if prefs else DEFAULT_TRANSPORT
    if transport == "UNIX":
        socket_path = os.path.expanduser(prefs.socket_path if prefs else DEFAULT_SOCKET_PATH)
        parent = os.path.dirname(socket_path)
        if parent:
            os.makedirs(parent, exist_ok=True)
        bridge.start_server_unix(socket_path)
    else:
        host = prefs.tcp_host if prefs else "127.0.0.1"
        port = prefs.tcp_port if prefs else 41337
        bridge.start_server_tcp(host, port)

    if not _timer_registered:
        interval = prefs.poll_interval if prefs else 0.01
        bpy.app.timers.register(_poll_timer, first_interval=interval, persistent=True)
        _timer_registered = True


def stop_bridge_server():
    global _timer_registered
    if _bridge_module is not None:
        _bridge_module.stop_server()
    _timer_registered = False


class ImpellerPreferences(bpy.types.AddonPreferences):
    bl_idname = __name__

    priv_dir: StringProperty(
        name="Impeller priv Directory",
        description="Directory containing _impeller_bridge.abi3.so (or _impeller_bridge.pyd on Windows)",
        default=DEFAULT_PRIV_DIR,
        subtype="DIR_PATH",
    )
    transport: EnumProperty(
        name="Transport",
        items=[
            ("UNIX", "Unix Socket", "Local Unix domain socket (macOS/Linux)"),
            ("TCP", "TCP", "Local TCP loopback socket"),
        ],
        default=DEFAULT_TRANSPORT,
    )
    socket_path: StringProperty(
        name="Unix Socket Path",
        default=DEFAULT_SOCKET_PATH,
    )
    tcp_host: StringProperty(name="TCP Host", default="127.0.0.1")
    tcp_port: IntProperty(name="TCP Port", default=41337, min=1024, max=65535)
    poll_interval: FloatProperty(name="Poll Interval (s)", default=0.01, min=0.002, max=0.5)
    auto_start: BoolProperty(name="Auto-Start Server", default=True)

    def draw(self, context):
        layout = self.layout
        layout.prop(self, "priv_dir")
        layout.prop(self, "transport")
        if self.transport == "UNIX":
            layout.prop(self, "socket_path")
        else:
            row = layout.row()
            row.prop(self, "tcp_host")
            row.prop(self, "tcp_port")
        layout.prop(self, "poll_interval")
        layout.prop(self, "auto_start")


class IMPELLER_OT_start_server(bpy.types.Operator):
    bl_idname = "impeller.start_server"
    bl_label = "Start Impeller Server"

    def execute(self, context):
        try:
            start_bridge_server(context)
        except Exception as exc:
            self.report({"ERROR"}, str(exc))
            return {"CANCELLED"}
        return {"FINISHED"}


class IMPELLER_OT_stop_server(bpy.types.Operator):
    bl_idname = "impeller.stop_server"
    bl_label = "Stop Impeller Server"

    def execute(self, context):
        stop_bridge_server()
        return {"FINISHED"}


class VIEW3D_PT_impeller(bpy.types.Panel):
    bl_label = "Impeller"
    bl_idname = "VIEW3D_PT_impeller"
    bl_space_type = "VIEW_3D"
    bl_region_type = "UI"
    bl_category = "Impeller"

    def draw(self, context):
        layout = self.layout
        status = _bridge_module.status() if _bridge_module is not None else {"running": False}
        running = status.get("running", False)

        box = layout.box()
        box.label(text=f"Status: {'Running' if running else 'Stopped'}")
        if running:
            box.label(text=f"Mode: {status.get('mode', '')}")
            box.label(text=f"Address: {status.get('address', '')}")
            box.label(text=f"Clients: {status.get('clients', 0)}")
            box.label(text=f"Generation: {status.get('generation', 0)}")
            box.label(text=f"Handles: {status.get('active_handles', 0)}")
            box.label(text=f"Requests: {status.get('requests_served', 0)}")
            layout.operator("impeller.stop_server", icon="PAUSE")
        else:
            layout.operator("impeller.start_server", icon="PLAY")


CLASSES = (
    ImpellerPreferences,
    IMPELLER_OT_start_server,
    IMPELLER_OT_stop_server,
    VIEW3D_PT_impeller,
)


def _auto_start_once():
    prefs = _get_prefs()
    if prefs and prefs.auto_start and prefs.priv_dir:
        try:
            start_bridge_server()
        except Exception as exc:
            print(f"[Impeller] Auto-start failed: {exc}")
    return None


def register():
    for cls in CLASSES:
        bpy.utils.register_class(cls)
    if _on_load_post not in bpy.app.handlers.load_post:
        bpy.app.handlers.load_post.append(_on_load_post)
    bpy.app.timers.register(_auto_start_once, first_interval=0.2)


def unregister():
    stop_bridge_server()
    if _on_load_post in bpy.app.handlers.load_post:
        bpy.app.handlers.load_post.remove(_on_load_post)
    for cls in reversed(CLASSES):
        bpy.utils.unregister_class(cls)


if __name__ == "__main__":
    register()
