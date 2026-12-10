#define PY_SSIZE_T_CLEAN
#include <Python.h>

#ifdef _WIN32
#ifndef WIN32_LEAN_AND_MEAN
#define WIN32_LEAN_AND_MEAN
#endif
#ifndef _WIN32_WINNT
#define _WIN32_WINNT 0x0600
#endif
#include <winsock2.h>
#include <ws2tcpip.h>
#include <windows.h>
#include <ctype.h>
#include <process.h>
#endif

#include <ei.h>

#include <errno.h>
#include <limits.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <sys/types.h>

#ifndef _WIN32
#include <arpa/inet.h>
#include <fcntl.h>
#include <netinet/in.h>
#include <poll.h>
#include <pthread.h>
#include <signal.h>
#include <stdatomic.h>
#include <sys/socket.h>
#include <sys/un.h>
#include <unistd.h>
#endif

#ifndef PATH_MAX
#define PATH_MAX 4096
#endif

#ifdef _WIN32
typedef SOCKET impeller_sock_t;
#define IMPELLER_INVALID_SOCK INVALID_SOCKET
#define impeller_sock_valid(s) ((s) != INVALID_SOCKET)
#define impeller_close_sock(s) closesocket(s)
#define impeller_shutdown_sock(s) shutdown((s), SD_BOTH)
#define impeller_sleep_ms(ms) Sleep((DWORD)(ms))

typedef volatile LONG impeller_atomic_int;
static inline int impeller_atomic_load(impeller_atomic_int *v) {
    return (int)InterlockedCompareExchange(v, 0, 0);
}
static inline void impeller_atomic_store(impeller_atomic_int *v, int val) {
    InterlockedExchange(v, (LONG)val);
}

typedef CRITICAL_SECTION impeller_mutex_t;
typedef HANDLE impeller_thread_t;
#define IMPELLER_THREAD_RET unsigned __stdcall
#define IMPELLER_THREAD_RETURN return 0
#define impeller_mutex_lock(m) EnterCriticalSection(m)
#define impeller_mutex_unlock(m) LeaveCriticalSection(m)

static int impeller_thread_create(impeller_thread_t *t, unsigned (__stdcall *fn)(void *), void *arg) {
    uintptr_t h = _beginthreadex(NULL, 0, fn, arg, 0, NULL);
    if (h == 0) {
        return -1;
    }
    *t = (HANDLE)h;
    return 0;
}

static void impeller_thread_join(impeller_thread_t t) {
    if (t != NULL) {
        WaitForSingleObject(t, INFINITE);
        CloseHandle(t);
    }
}

static void impeller_thread_detach(impeller_thread_t t) {
    if (t != NULL) {
        CloseHandle(t);
    }
}

static int impeller_ensure_winsock(void) {
    static int wsa_ready = 0;
    if (!wsa_ready) {
        WSADATA wsa;
        if (WSAStartup(MAKEWORD(2, 2), &wsa) != 0) {
            return -1;
        }
        wsa_ready = 1;
    }
    return 0;
}

static inline void impeller_ignore_sigpipe(void) {}
#else
typedef int impeller_sock_t;
#define IMPELLER_INVALID_SOCK (-1)
#define impeller_sock_valid(s) ((s) >= 0)
#define impeller_close_sock(s) close(s)
#define impeller_shutdown_sock(s) shutdown((s), SHUT_RDWR)
#define impeller_sleep_ms(ms) usleep((unsigned int)(ms) * 1000U)

typedef atomic_int impeller_atomic_int;
#define impeller_atomic_load(v) atomic_load(v)
#define impeller_atomic_store(v, val) atomic_store((v), (val))

typedef pthread_mutex_t impeller_mutex_t;
typedef pthread_t impeller_thread_t;
#define IMPELLER_THREAD_RET void *
#define IMPELLER_THREAD_RETURN return NULL
#define impeller_mutex_lock(m) pthread_mutex_lock(m)
#define impeller_mutex_unlock(m) pthread_mutex_unlock(m)

static int impeller_thread_create(impeller_thread_t *t, void *(*fn)(void *), void *arg) {
    return pthread_create(t, NULL, fn, arg);
}

static void impeller_thread_join(impeller_thread_t t) {
    pthread_join(t, NULL);
}

static void impeller_thread_detach(impeller_thread_t t) {
    pthread_detach(t);
}

static inline int impeller_ensure_winsock(void) { return 0; }
static inline void impeller_ignore_sigpipe(void) { signal(SIGPIPE, SIG_IGN); }
#endif

#define MAX_FRAME_SIZE (256U * 1024U * 1024U)
#define MAX_CLIENTS 32
#define INITIAL_HANDLE_CAP 256
#define DEFAULT_MAX_DEPTH 16

typedef struct {
    PyObject *obj;
    uint64_t generation;
    uint64_t owner_client_id;
    int in_use;
    int pinned;
} HandleSlot;

typedef struct {
    HandleSlot *slots;
    size_t capacity;
    size_t active_count;
    uint64_t generation;
    uint64_t requests_served;
} BridgeState;

typedef struct {
    int enabled;
    char workspace_dir[PATH_MAX];
    char **allowed_modules;
    size_t allowed_module_count;
} SandboxPolicy;

typedef struct PendingReq {
    impeller_sock_t client_fd;
    uint64_t client_id;
    int is_disconnect;
    uint8_t *payload;
    uint32_t payload_len;
    struct PendingReq *next;
} PendingReq;

typedef struct {
    PyObject **items;
    size_t count;
} BatchContext;

static BridgeState g_state = {
    .slots = NULL,
    .capacity = 0,
    .active_count = 0,
    .generation = 1,
    .requests_served = 0
};

static SandboxPolicy g_sandbox = {
    .enabled = 0,
    .workspace_dir = "",
    .allowed_modules = NULL,
    .allowed_module_count = 0
};

static uint64_t g_current_client_id = 0;
static uint64_t g_next_client_id = 1;

#ifdef _WIN32
static impeller_mutex_t g_queue_mu;
static impeller_mutex_t g_write_mu;
static int g_mutexes_initialized = 0;

static void impeller_mutexes_init(void) {
    if (!g_mutexes_initialized) {
        InitializeCriticalSection(&g_queue_mu);
        InitializeCriticalSection(&g_write_mu);
        g_mutexes_initialized = 1;
    }
}
#else
static impeller_mutex_t g_queue_mu = PTHREAD_MUTEX_INITIALIZER;
static impeller_mutex_t g_write_mu = PTHREAD_MUTEX_INITIALIZER;
static inline void impeller_mutexes_init(void) {}
#endif

static PendingReq *g_queue_head = NULL;
static PendingReq *g_queue_tail = NULL;
static impeller_atomic_int g_has_pending = 0;

static impeller_atomic_int g_server_running = 0;
static impeller_atomic_int g_server_stop = 0;
static impeller_atomic_int g_client_count = 0;
#ifdef _WIN32
static impeller_thread_t g_server_thread = NULL;
#else
static impeller_thread_t g_server_thread;
#endif
static impeller_sock_t g_listen_fd = IMPELLER_INVALID_SOCK;
static char g_server_mode[16] = "stopped";
static char g_server_addr[256] = "";
static char g_unix_path[256] = "";

static impeller_atomic_int g_headless_stop = 0;
static impeller_sock_t g_headless_fd = IMPELLER_INVALID_SOCK;

/* ---------- Handle Table ---------- */

static int handle_table_init(void) {
    if (g_state.slots != NULL) {
        return 0;
    }
    g_state.slots = (HandleSlot *)calloc(INITIAL_HANDLE_CAP, sizeof(HandleSlot));
    if (g_state.slots == NULL) {
        return -1;
    }
    g_state.capacity = INITIAL_HANDLE_CAP;
    g_state.active_count = 0;
    g_state.generation = 1;
    return 0;
}

static uint64_t handle_store(PyObject *obj, int pinned) {
    if (handle_table_init() != 0) {
        return 0;
    }
    size_t idx = 0;
    for (size_t i = 1; i < g_state.capacity; i++) {
        if (!g_state.slots[i].in_use) {
            idx = i;
            break;
        }
    }
    if (idx == 0) {
        size_t new_cap = g_state.capacity * 2;
        HandleSlot *grown = (HandleSlot *)realloc(g_state.slots, new_cap * sizeof(HandleSlot));
        if (grown == NULL) {
            return 0;
        }
        memset(grown + g_state.capacity, 0, (new_cap - g_state.capacity) * sizeof(HandleSlot));
        idx = g_state.capacity;
        g_state.slots = grown;
        g_state.capacity = new_cap;
    }
    Py_INCREF(obj);
    g_state.slots[idx].obj = obj;
    g_state.slots[idx].generation = pinned ? 0 : g_state.generation;
    g_state.slots[idx].owner_client_id = g_current_client_id;
    g_state.slots[idx].in_use = 1;
    g_state.slots[idx].pinned = pinned;
    g_state.active_count++;
    return (uint64_t)idx;
}

typedef enum {
    LOOKUP_OK = 0,
    LOOKUP_STALE = 1,
    LOOKUP_INVALID = 2,
    LOOKUP_UNAUTHORIZED = 3
} LookupStatus;

static LookupStatus handle_lookup(uint64_t gen, uint64_t id, PyObject **out_obj, uint64_t *expected_gen) {
    if (g_state.slots == NULL || id == 0 || id >= g_state.capacity) {
        if (expected_gen) *expected_gen = g_state.generation;
        return LOOKUP_INVALID;
    }
    HandleSlot *slot = &g_state.slots[id];
    if (!slot->in_use) {
        if (expected_gen) *expected_gen = g_state.generation;
        if (gen != 0 && gen < g_state.generation) {
            return LOOKUP_STALE;
        }
        return LOOKUP_INVALID;
    }
    if (slot->owner_client_id != g_current_client_id) {
        return LOOKUP_UNAUTHORIZED;
    }
    if (slot->generation != gen) {
        if (expected_gen) *expected_gen = g_state.generation;
        return LOOKUP_STALE;
    }
    *out_obj = slot->obj;
    return LOOKUP_OK;
}

static void handle_release(uint64_t id) {
    if (g_state.slots == NULL || id == 0 || id >= g_state.capacity) {
        return;
    }
    HandleSlot *slot = &g_state.slots[id];
    if (slot->in_use && slot->owner_client_id == g_current_client_id) {
        Py_CLEAR(slot->obj);
        slot->in_use = 0;
        slot->pinned = 0;
        slot->generation = 0;
        slot->owner_client_id = 0;
        if (g_state.active_count > 0) {
            g_state.active_count--;
        }
    }
}

static void handle_release_client(uint64_t client_id) {
    if (g_state.slots == NULL) {
        return;
    }
    for (size_t i = 1; i < g_state.capacity; i++) {
        HandleSlot *slot = &g_state.slots[i];
        if (slot->in_use && slot->owner_client_id == client_id) {
            Py_CLEAR(slot->obj);
            slot->in_use = 0;
            slot->pinned = 0;
            slot->generation = 0;
            slot->owner_client_id = 0;
            if (g_state.active_count > 0) {
                g_state.active_count--;
            }
        }
    }
}

static uint64_t handle_bump_generation(void) {
    g_state.generation++;
    if (g_state.slots != NULL) {
        for (size_t i = 1; i < g_state.capacity; i++) {
            HandleSlot *slot = &g_state.slots[i];
            if (slot->in_use && !slot->pinned) {
                Py_CLEAR(slot->obj);
                slot->in_use = 0;
                slot->generation = 0;
                slot->owner_client_id = 0;
                if (g_state.active_count > 0) {
                    g_state.active_count--;
                }
            }
        }
    }
    return g_state.generation;
}

/* ---------- Sandbox Policy ---------- */

static const char *kBlockedAttrs[] = {
    "__builtins__",
    "__globals__",
    "__subclasses__",
    "__import__",
    "__loader__",
    "__spec__",
    "__code__",
    "__closure__",
    "__dict__",
    "__class__",
    "__bases__",
    "__mro__",
    "__reduce__",
    "__reduce_ex__",
    "__getattribute__",
    "__setattr__",
    "__delattr__",
    "driver_namespace",
    "execfile",
    "load_module",
    "exec_module",
    "system",
    "popen",
    NULL
};

static int sandbox_module_allowed(const char *name) {
    if (!g_sandbox.enabled) {
        return 1;
    }
    for (size_t i = 0; i < g_sandbox.allowed_module_count; i++) {
        if (strcmp(g_sandbox.allowed_modules[i], name) == 0) {
            return 1;
        }
    }
    return 0;
}

static int sandbox_attr_blocked(const char *attr) {
    if (!g_sandbox.enabled || !attr) {
        return 0;
    }
    for (size_t i = 0; kBlockedAttrs[i] != NULL; i++) {
        if (strcmp(kBlockedAttrs[i], attr) == 0) {
            return 1;
        }
    }
    return 0;
}

#ifdef _WIN32
static int impeller_realpath_win(const char *path, char *resolved, size_t resolved_size) {
    DWORD attrs = GetFileAttributesA(path);
    if (attrs == INVALID_FILE_ATTRIBUTES) {
        return -1;
    }
    HANDLE h = CreateFileA(
        path,
        0,
        FILE_SHARE_READ | FILE_SHARE_WRITE | FILE_SHARE_DELETE,
        NULL,
        OPEN_EXISTING,
        FILE_FLAG_BACKUP_SEMANTICS,
        NULL
    );
    if (h != INVALID_HANDLE_VALUE) {
        char tmp[PATH_MAX + 8];
        DWORD len = GetFinalPathNameByHandleA(h, tmp, (DWORD)sizeof(tmp), FILE_NAME_NORMALIZED);
        CloseHandle(h);
        if (len > 0 && len < sizeof(tmp)) {
            const char *src = tmp;
            if (strncmp(src, "\\\\?\\UNC\\", 8) == 0) {
                if (resolved_size < 3) return -1;
                resolved[0] = '\\';
                resolved[1] = '\\';
                strncpy(resolved + 2, src + 8, resolved_size - 3);
                resolved[resolved_size - 1] = '\0';
                return 0;
            }
            if (strncmp(src, "\\\\?\\", 4) == 0) {
                src += 4;
            }
            if (strlen(src) >= resolved_size) {
                return -1;
            }
            strncpy(resolved, src, resolved_size - 1);
            resolved[resolved_size - 1] = '\0';
            return 0;
        }
    }
    if (_fullpath(resolved, path, resolved_size) == NULL) {
        return -1;
    }
    return 0;
}

static int path_within_dir(const char *resolved, const char *root) {
    size_t rlen = strlen(root);
    while (rlen > 1 && (root[rlen - 1] == '\\' || root[rlen - 1] == '/')) {
        if (rlen == 3 && root[1] == ':') break;
        rlen--;
    }
    if (_strnicmp(resolved, root, rlen) != 0) {
        return 0;
    }
    return resolved[rlen] == '\0' || resolved[rlen] == '\\' || resolved[rlen] == '/';
}

static int sandbox_validate_path(const char *input_path, char *err_buf, size_t err_len) {
    if (!g_sandbox.enabled || g_sandbox.workspace_dir[0] == '\0') {
        return 0;
    }
    if (!input_path || input_path[0] == '\0') {
        snprintf(err_buf, err_len, "empty path denied in sandbox");
        return -1;
    }

    int is_abs = (input_path[0] == '/' || input_path[0] == '\\' ||
                  (isalpha((unsigned char)input_path[0]) && input_path[1] == ':'));
    char candidate[PATH_MAX];
    if (is_abs) {
        if (strlen(input_path) >= sizeof(candidate)) {
            snprintf(err_buf, err_len, "path too long");
            return -1;
        }
        strncpy(candidate, input_path, sizeof(candidate) - 1);
        candidate[sizeof(candidate) - 1] = '\0';
    } else {
        int n = snprintf(candidate, sizeof(candidate), "%s\\%s", g_sandbox.workspace_dir, input_path);
        if (n < 0 || (size_t)n >= sizeof(candidate)) {
            snprintf(err_buf, err_len, "path too long");
            return -1;
        }
    }

    for (size_t i = 0; candidate[i] != '\0'; i++) {
        if (candidate[i] == '/') {
            candidate[i] = '\\';
        }
    }

    char probe[PATH_MAX];
    strncpy(probe, candidate, sizeof(probe) - 1);
    probe[sizeof(probe) - 1] = '\0';

    char resolved[PATH_MAX];
    const char *tail = NULL;
    for (;;) {
        if (impeller_realpath_win(probe, resolved, sizeof(resolved)) == 0) {
            size_t plen = strlen(probe);
            tail = candidate + plen;
            break;
        }
        char *slash = strrchr(probe, '\\');
        if (!slash || slash == probe || (slash == probe + 2 && probe[1] == ':')) {
            if (_fullpath(resolved, candidate, sizeof(resolved)) == NULL) {
                snprintf(err_buf, err_len, "cannot canonicalize path");
                return -1;
            }
            tail = candidate;
            break;
        }
        *slash = '\0';
    }

    if (tail && tail[0] != '\0') {
        const char *p = tail;
        while (*p != '\0') {
            while (*p == '\\' || *p == '/') p++;
            const char *seg_start = p;
            while (*p != '\0' && *p != '\\' && *p != '/') p++;
            size_t seg_len = (size_t)(p - seg_start);
            if (seg_len == 2 && seg_start[0] == '.' && seg_start[1] == '.') {
                snprintf(err_buf, err_len, "path traversal denied outside workspace");
                return -1;
            }
        }
    }

    if (!path_within_dir(resolved, g_sandbox.workspace_dir)) {
        snprintf(err_buf, err_len, "path outside workspace jail: %s", input_path);
        return -1;
    }
    return 0;
}
#else
static int path_within_dir(const char *resolved, const char *root) {
    size_t rlen = strlen(root);
    if (strncmp(resolved, root, rlen) != 0) {
        return 0;
    }
    return resolved[rlen] == '\0' || resolved[rlen] == '/';
}

static int sandbox_validate_path(const char *input_path, char *err_buf, size_t err_len) {
    if (!g_sandbox.enabled || g_sandbox.workspace_dir[0] == '\0') {
        return 0;
    }
    if (!input_path || input_path[0] == '\0') {
        snprintf(err_buf, err_len, "empty path denied in sandbox");
        return -1;
    }

    char candidate[PATH_MAX];
    if (input_path[0] == '/') {
        if (strlen(input_path) >= sizeof(candidate)) {
            snprintf(err_buf, err_len, "path too long");
            return -1;
        }
        strncpy(candidate, input_path, sizeof(candidate) - 1);
        candidate[sizeof(candidate) - 1] = '\0';
    } else {
        int n = snprintf(candidate, sizeof(candidate), "%s/%s", g_sandbox.workspace_dir, input_path);
        if (n < 0 || (size_t)n >= sizeof(candidate)) {
            snprintf(err_buf, err_len, "path too long");
            return -1;
        }
    }

    /* Walk upward until we find an existing ancestor to canonicalize via realpath */
    char probe[PATH_MAX];
    strncpy(probe, candidate, sizeof(probe) - 1);
    probe[sizeof(probe) - 1] = '\0';

    char resolved[PATH_MAX];
    const char *tail = NULL;
    for (;;) {
        if (realpath(probe, resolved) != NULL) {
            size_t plen = strlen(probe);
            tail = candidate + plen;
            break;
        }
        char *slash = strrchr(probe, '/');
        if (!slash || slash == probe) {
            if (realpath("/", resolved) == NULL) {
                snprintf(err_buf, err_len, "cannot canonicalize path");
                return -1;
            }
            tail = candidate;
            break;
        }
        *slash = '\0';
    }

    if (tail && tail[0] != '\0') {
        const char *p = tail;
        while (*p != '\0') {
            while (*p == '/') p++;
            const char *seg_start = p;
            while (*p != '\0' && *p != '/') p++;
            size_t seg_len = (size_t)(p - seg_start);
            if (seg_len == 2 && seg_start[0] == '.' && seg_start[1] == '.') {
                snprintf(err_buf, err_len, "path traversal denied outside workspace");
                return -1;
            }
        }
    }

    if (!path_within_dir(resolved, g_sandbox.workspace_dir)) {
        snprintf(err_buf, err_len, "path outside workspace jail: %s", input_path);
        return -1;
    }
    return 0;
}
#endif

static int sandbox_validate_kwargs(PyObject *kw_dict, char *err_buf, size_t err_len) {
    if (!g_sandbox.enabled || g_sandbox.workspace_dir[0] == '\0' || kw_dict == NULL) {
        return 0;
    }
    static const char *kPathKeys[] = {"filepath", "directory", "filename", NULL};
    for (size_t i = 0; kPathKeys[i] != NULL; i++) {
        PyObject *val = PyDict_GetItemString(kw_dict, kPathKeys[i]);
        if (val != NULL && PyUnicode_Check(val)) {
            Py_ssize_t len = 0;
            const char *s = PyUnicode_AsUTF8AndSize(val, &len);
            if (s != NULL && sandbox_validate_path(s, err_buf, err_len) != 0) {
                return -1;
            }
        }
    }
    return 0;
}

/* ---------- ETF Encoding Helpers ---------- */

static void encode_ok_header(ei_x_buff *out, uint64_t req_id) {
    ei_x_encode_tuple_header(out, 2);
    ei_x_encode_ulonglong(out, req_id);
    ei_x_encode_tuple_header(out, 2);
    ei_x_encode_atom(out, "ok");
}

static void encode_error_atom(ei_x_buff *out, uint64_t req_id, const char *reason) {
    ei_x_encode_tuple_header(out, 2);
    ei_x_encode_ulonglong(out, req_id);
    ei_x_encode_tuple_header(out, 2);
    ei_x_encode_atom(out, "error");
    ei_x_encode_atom(out, reason);
}

static void encode_error_tuple(ei_x_buff *out, uint64_t req_id, const char *tag, const char *detail) {
    ei_x_encode_tuple_header(out, 2);
    ei_x_encode_ulonglong(out, req_id);
    ei_x_encode_tuple_header(out, 2);
    ei_x_encode_atom(out, "error");
    ei_x_encode_tuple_header(out, 2);
    ei_x_encode_atom(out, tag);
    ei_x_encode_binary(out, detail, (long)strlen(detail));
}

static void encode_stale_handle_error(ei_x_buff *out, uint64_t req_id, uint64_t expected_gen, uint64_t got_gen) {
    ei_x_encode_tuple_header(out, 2);
    ei_x_encode_ulonglong(out, req_id);
    ei_x_encode_tuple_header(out, 2);
    ei_x_encode_atom(out, "error");
    ei_x_encode_tuple_header(out, 3);
    ei_x_encode_atom(out, "stale_handle");
    ei_x_encode_ulonglong(out, expected_gen);
    ei_x_encode_ulonglong(out, got_gen);
}

static void encode_python_exception(ei_x_buff *out, uint64_t req_id) {
    PyObject *ptype = NULL, *pvalue = NULL, *ptraceback = NULL;
    PyErr_Fetch(&ptype, &pvalue, &ptraceback);
    PyErr_NormalizeException(&ptype, &pvalue, &ptraceback);

    const char *type_str = "Exception";
    PyObject *type_name_obj = NULL;
    if (ptype != NULL) {
        type_name_obj = PyObject_GetAttrString(ptype, "__name__");
        if (type_name_obj != NULL && PyUnicode_Check(type_name_obj)) {
            Py_ssize_t tlen = 0;
            const char *s = PyUnicode_AsUTF8AndSize(type_name_obj, &tlen);
            if (s != NULL) type_str = s;
        }
    }

    const char *msg_str = "";
    PyObject *msg_obj = NULL;
    if (pvalue != NULL) {
        msg_obj = PyObject_Str(pvalue);
        if (msg_obj != NULL && PyUnicode_Check(msg_obj)) {
            Py_ssize_t mlen = 0;
            const char *s = PyUnicode_AsUTF8AndSize(msg_obj, &mlen);
            if (s != NULL) msg_str = s;
        }
    }

    const char *tb_str = "";
    PyObject *tb_joined = NULL;
    PyObject *tb_mod = PyImport_ImportModule("traceback");
    if (tb_mod != NULL) {
        PyObject *fmt_fn = PyObject_GetAttrString(tb_mod, "format_exception");
        if (fmt_fn != NULL) {
            PyObject *args = PyTuple_New(3);
            Py_XINCREF(ptype);
            Py_XINCREF(pvalue);
            Py_XINCREF(ptraceback);
            PyTuple_SetItem(args, 0, ptype ? ptype : (Py_INCREF(Py_None), Py_None));
            PyTuple_SetItem(args, 1, pvalue ? pvalue : (Py_INCREF(Py_None), Py_None));
            PyTuple_SetItem(args, 2, ptraceback ? ptraceback : (Py_INCREF(Py_None), Py_None));
            PyObject *lines = PyObject_Call(fmt_fn, args, NULL);
            Py_DECREF(args);
            Py_DECREF(fmt_fn);
            if (lines != NULL) {
                PyObject *empty = PyUnicode_FromString("");
                tb_joined = PyUnicode_Join(empty, lines);
                Py_DECREF(empty);
                Py_DECREF(lines);
                if (tb_joined != NULL && PyUnicode_Check(tb_joined)) {
                    Py_ssize_t tblen = 0;
                    const char *s = PyUnicode_AsUTF8AndSize(tb_joined, &tblen);
                    if (s != NULL) tb_str = s;
                }
            }
        }
        Py_DECREF(tb_mod);
    }
    PyErr_Clear();

    ei_x_encode_tuple_header(out, 2);
    ei_x_encode_ulonglong(out, req_id);
    ei_x_encode_tuple_header(out, 2);
    ei_x_encode_atom(out, "error");
    ei_x_encode_tuple_header(out, 2);
    ei_x_encode_atom(out, "python_error");
    ei_x_encode_map_header(out, 3);
    ei_x_encode_atom(out, "type");
    ei_x_encode_binary(out, type_str, (long)strlen(type_str));
    ei_x_encode_atom(out, "message");
    ei_x_encode_binary(out, msg_str, (long)strlen(msg_str));
    ei_x_encode_atom(out, "traceback");
    ei_x_encode_binary(out, tb_str, (long)strlen(tb_str));

    Py_XDECREF(tb_joined);
    Py_XDECREF(msg_obj);
    Py_XDECREF(type_name_obj);
    Py_XDECREF(ptype);
    Py_XDECREF(pvalue);
    Py_XDECREF(ptraceback);
}

static void encode_handle_ref(ei_x_buff *out, PyObject *obj, int pinned) {
    uint64_t id = handle_store(obj, pinned);
    uint64_t gen = pinned ? 0 : g_state.generation;
    ei_x_encode_tuple_header(out, 3);
    ei_x_encode_atom(out, "impeller_ref");
    ei_x_encode_ulonglong(out, gen);
    ei_x_encode_ulonglong(out, id);
}

static int py_encode_scalar(ei_x_buff *out, PyObject *obj) {
    if (obj == Py_None) {
        ei_x_encode_atom(out, "nil");
        return 1;
    }
    if (PyBool_Check(obj)) {
        ei_x_encode_atom(out, obj == Py_True ? "true" : "false");
        return 1;
    }
    if (PyLong_Check(obj)) {
        int overflow = 0;
        long long val = PyLong_AsLongLongAndOverflow(obj, &overflow);
        if (!overflow && !PyErr_Occurred()) {
            ei_x_encode_longlong(out, val);
            return 1;
        }
        PyErr_Clear();
        double d = PyLong_AsDouble(obj);
        if (!PyErr_Occurred()) {
            ei_x_encode_double(out, d);
            return 1;
        }
        PyErr_Clear();
        return 0;
    }
    if (PyFloat_Check(obj)) {
        ei_x_encode_double(out, PyFloat_AsDouble(obj));
        return 1;
    }
    if (PyUnicode_Check(obj)) {
        Py_ssize_t len = 0;
        const char *utf8 = PyUnicode_AsUTF8AndSize(obj, &len);
        if (utf8 == NULL) {
            PyErr_Clear();
            return 0;
        }
        ei_x_encode_binary(out, utf8, (long)len);
        return 1;
    }
    if (PyBytes_Check(obj)) {
        char *buf = NULL;
        Py_ssize_t len = 0;
        if (PyBytes_AsStringAndSize(obj, &buf, &len) == 0) {
            ei_x_encode_tuple_header(out, 2);
            ei_x_encode_atom(out, "bytes");
            ei_x_encode_binary(out, buf, (long)len);
            return 1;
        }
        PyErr_Clear();
        return 0;
    }
    return 0;
}

static void py_encode_term(ei_x_buff *out, PyObject *obj, int depth);

static void py_encode_set(ei_x_buff *out, PyObject *obj, int depth) {
    Py_ssize_t n = PySet_Size(obj);
    ei_x_encode_tuple_header(out, 2);
    ei_x_encode_atom(out, "set");
    if (n <= 0) {
        ei_x_encode_empty_list(out);
        return;
    }
    PyObject *iter = PyObject_GetIter(obj);
    if (iter == NULL) {
        PyErr_Clear();
        ei_x_encode_empty_list(out);
        return;
    }
    ei_x_encode_list_header(out, (int)n);
    PyObject *item = NULL;
    while ((item = PyIter_Next(iter)) != NULL) {
        py_encode_term(out, item, depth - 1);
        Py_DECREF(item);
    }
    PyErr_Clear();
    Py_DECREF(iter);
    ei_x_encode_empty_list(out);
}

static void py_encode_term(ei_x_buff *out, PyObject *obj, int depth) {
    if (py_encode_scalar(out, obj)) {
        return;
    }
    if (PySet_Check(obj) || PyFrozenSet_Check(obj)) {
        if (depth <= 0) {
            encode_handle_ref(out, obj, 0);
            return;
        }
        py_encode_set(out, obj, depth);
        return;
    }
    if (depth <= 0) {
        encode_handle_ref(out, obj, 0);
        return;
    }
    if (PyTuple_Check(obj)) {
        Py_ssize_t n = PyTuple_Size(obj);
        ei_x_encode_tuple_header(out, (int)n);
        for (Py_ssize_t i = 0; i < n; i++) {
            py_encode_term(out, PyTuple_GetItem(obj, i), depth - 1);
        }
        return;
    }
    if (PyList_Check(obj)) {
        Py_ssize_t n = PyList_Size(obj);
        if (n == 0) {
            ei_x_encode_empty_list(out);
            return;
        }
        ei_x_encode_list_header(out, (int)n);
        for (Py_ssize_t i = 0; i < n; i++) {
            py_encode_term(out, PyList_GetItem(obj, i), depth - 1);
        }
        ei_x_encode_empty_list(out);
        return;
    }
    if (PyDict_Check(obj)) {
        Py_ssize_t n = PyDict_Size(obj);
        ei_x_encode_map_header(out, (int)n);
        PyObject *key = NULL, *val = NULL;
        Py_ssize_t pos = 0;
        while (PyDict_Next(obj, &pos, &key, &val)) {
            py_encode_term(out, key, depth - 1);
            py_encode_term(out, val, depth - 1);
        }
        return;
    }
    if (PySequence_Check(obj)) {
        Py_ssize_t n = PySequence_Size(obj);
        if (n >= 0 && !PyErr_Occurred()) {
            if (n == 0) {
                ei_x_encode_empty_list(out);
                return;
            }
            ei_x_encode_list_header(out, (int)n);
            for (Py_ssize_t i = 0; i < n; i++) {
                PyObject *item = PySequence_GetItem(obj, i);
                if (item != NULL) {
                    py_encode_term(out, item, depth - 1);
                    Py_DECREF(item);
                } else {
                    PyErr_Clear();
                    ei_x_encode_atom(out, "nil");
                }
            }
            ei_x_encode_empty_list(out);
            return;
        }
        PyErr_Clear();
    }
    encode_handle_ref(out, obj, 0);
}

static void py_encode_result(ei_x_buff *out, PyObject *obj, int pinned) {
    if (py_encode_scalar(out, obj)) {
        return;
    }
    if (PySet_Check(obj) || PyFrozenSet_Check(obj)) {
        py_encode_set(out, obj, 4);
        return;
    }
    encode_handle_ref(out, obj, pinned);
}

/* ---------- ETF Decoding Helpers ---------- */

typedef struct {
    int ok;
    int stale;
    int unauthorized;
    uint64_t expected_gen;
    uint64_t got_gen;
    uint64_t handle_id;
    char error_msg[256];
} DecodeErr;

static int decode_string_like(const char *buf, int *index, char **out_str, size_t *out_len) {
    int type = 0, size = 0;
    if (ei_get_type(buf, index, &type, &size) != 0) {
        return -1;
    }
    if (type == ERL_BINARY_EXT) {
        char *s = (char *)malloc((size_t)size + 1);
        if (!s) return -1;
        long len = 0;
        if (ei_decode_binary(buf, index, s, &len) != 0) {
            free(s);
            return -1;
        }
        s[len] = '\0';
        *out_str = s;
        if (out_len) *out_len = (size_t)len;
        return 0;
    }
    if (type == ERL_ATOM_EXT || type == ERL_SMALL_ATOM_EXT ||
        type == ERL_ATOM_UTF8_EXT || type == ERL_SMALL_ATOM_UTF8_EXT) {
        char *s = (char *)malloc((size_t)size + 1);
        if (!s) return -1;
        if (ei_decode_atom(buf, index, s) != 0) {
            free(s);
            return -1;
        }
        *out_str = s;
        if (out_len) *out_len = strlen(s);
        return 0;
    }
    return -1;
}

static PyObject *etf_to_py(const char *buf, int *index, BatchContext *batch, DecodeErr *err);

static PyObject *decode_list_to_py_list(const char *buf, int *index, BatchContext *batch, DecodeErr *err) {
    int type = 0, size = 0;
    if (ei_get_type(buf, index, &type, &size) != 0) {
        snprintf(err->error_msg, sizeof(err->error_msg), "invalid list term");
        return NULL;
    }
    if (type == ERL_NIL_EXT) {
        int arity = 0;
        ei_decode_list_header(buf, index, &arity);
        return PyList_New(0);
    }
    if (type == ERL_STRING_EXT) {
        unsigned char *bytes = (unsigned char *)malloc((size_t)size + 1);
        if (!bytes) {
            snprintf(err->error_msg, sizeof(err->error_msg), "out of memory");
            return NULL;
        }
        if (ei_decode_string(buf, index, (char *)bytes) != 0) {
            free(bytes);
            snprintf(err->error_msg, sizeof(err->error_msg), "failed to decode byte list");
            return NULL;
        }
        PyObject *list = PyList_New(size);
        for (int i = 0; i < size; i++) {
            PyList_SetItem(list, i, PyLong_FromLong(bytes[i]));
        }
        free(bytes);
        return list;
    }
    if (type == ERL_LIST_EXT) {
        int arity = 0;
        if (ei_decode_list_header(buf, index, &arity) != 0) {
            snprintf(err->error_msg, sizeof(err->error_msg), "failed to decode list header");
            return NULL;
        }
        PyObject *list = PyList_New(arity);
        for (int i = 0; i < arity; i++) {
            PyObject *item = etf_to_py(buf, index, batch, err);
            if (!item) {
                Py_DECREF(list);
                return NULL;
            }
            PyList_SetItem(list, i, item);
        }
        int tail = 0;
        ei_decode_list_header(buf, index, &tail);
        return list;
    }
    snprintf(err->error_msg, sizeof(err->error_msg), "expected list");
    return NULL;
}

static PyObject *etf_to_py(const char *buf, int *index, BatchContext *batch, DecodeErr *err) {
    int type = 0, size = 0;
    if (ei_get_type(buf, index, &type, &size) != 0) {
        snprintf(err->error_msg, sizeof(err->error_msg), "failed to inspect ETF type");
        return NULL;
    }

    switch (type) {
        case ERL_SMALL_INTEGER_EXT:
        case ERL_INTEGER_EXT:
        case ERL_SMALL_BIG_EXT: {
            long long v = 0;
            if (ei_decode_longlong(buf, index, &v) != 0) {
                snprintf(err->error_msg, sizeof(err->error_msg), "failed to decode integer");
                return NULL;
            }
            return PyLong_FromLongLong(v);
        }
        case ERL_FLOAT_EXT:
        case NEW_FLOAT_EXT: {
            double d = 0.0;
            if (ei_decode_double(buf, index, &d) != 0) {
                snprintf(err->error_msg, sizeof(err->error_msg), "failed to decode float");
                return NULL;
            }
            return PyFloat_FromDouble(d);
        }
        case ERL_ATOM_EXT:
        case ERL_SMALL_ATOM_EXT:
        case ERL_ATOM_UTF8_EXT:
        case ERL_SMALL_ATOM_UTF8_EXT: {
            char atom[MAXATOMLEN_UTF8 + 1];
            if (ei_decode_atom(buf, index, atom) != 0) {
                snprintf(err->error_msg, sizeof(err->error_msg), "failed to decode atom");
                return NULL;
            }
            if (strcmp(atom, "nil") == 0) {
                Py_INCREF(Py_None);
                return Py_None;
            }
            if (strcmp(atom, "true") == 0) {
                Py_INCREF(Py_True);
                return Py_True;
            }
            if (strcmp(atom, "false") == 0) {
                Py_INCREF(Py_False);
                return Py_False;
            }
            return PyUnicode_FromString(atom);
        }
        case ERL_BINARY_EXT: {
            char *tmp = (char *)malloc((size_t)size + 1);
            if (!tmp) {
                snprintf(err->error_msg, sizeof(err->error_msg), "out of memory");
                return NULL;
            }
            long len = 0;
            if (ei_decode_binary(buf, index, tmp, &len) != 0) {
                free(tmp);
                snprintf(err->error_msg, sizeof(err->error_msg), "failed to decode binary");
                return NULL;
            }
            PyObject *s = PyUnicode_FromStringAndSize(tmp, (Py_ssize_t)len);
            free(tmp);
            if (!s) {
                PyErr_Clear();
                snprintf(err->error_msg, sizeof(err->error_msg), "invalid UTF-8 string (use {:bytes, bin} for raw bytes)");
                return NULL;
            }
            return s;
        }
        case ERL_NIL_EXT:
        case ERL_STRING_EXT:
        case ERL_LIST_EXT:
            return decode_list_to_py_list(buf, index, batch, err);

        case ERL_MAP_EXT: {
            int arity = 0;
            if (ei_decode_map_header(buf, index, &arity) != 0) {
                snprintf(err->error_msg, sizeof(err->error_msg), "failed to decode map header");
                return NULL;
            }
            PyObject *dict = PyDict_New();
            for (int i = 0; i < arity; i++) {
                PyObject *k = etf_to_py(buf, index, batch, err);
                if (!k) {
                    Py_DECREF(dict);
                    return NULL;
                }
                PyObject *v = etf_to_py(buf, index, batch, err);
                if (!v) {
                    Py_DECREF(k);
                    Py_DECREF(dict);
                    return NULL;
                }
                int rc = PyDict_SetItem(dict, k, v);
                Py_DECREF(k);
                Py_DECREF(v);
                if (rc != 0) {
                    Py_DECREF(dict);
                    PyErr_Clear();
                    snprintf(err->error_msg, sizeof(err->error_msg), "failed to set dict item");
                    return NULL;
                }
            }
            return dict;
        }
        case ERL_SMALL_TUPLE_EXT:
        case ERL_LARGE_TUPLE_EXT: {
            int arity = 0;
            if (ei_decode_tuple_header(buf, index, &arity) != 0) {
                snprintf(err->error_msg, sizeof(err->error_msg), "failed to decode tuple header");
                return NULL;
            }
            if (arity == 0) {
                return PyTuple_New(0);
            }
            int first_idx = *index;
            int first_type = 0, first_size = 0;
            if (ei_get_type(buf, &first_idx, &first_type, &first_size) == 0 &&
                (first_type == ERL_ATOM_EXT || first_type == ERL_SMALL_ATOM_EXT ||
                 first_type == ERL_ATOM_UTF8_EXT || first_type == ERL_SMALL_ATOM_UTF8_EXT)) {
                char tag[MAXATOMLEN_UTF8 + 1];
                int tag_idx = *index;
                if (ei_decode_atom(buf, &tag_idx, tag) == 0) {
                    if (arity == 2 && strcmp(tag, "bytes") == 0) {
                        *index = tag_idx;
                        int btype = 0, bsize = 0;
                        if (ei_get_type(buf, index, &btype, &bsize) != 0 || btype != ERL_BINARY_EXT) {
                            snprintf(err->error_msg, sizeof(err->error_msg), "expected binary inside {:bytes, bin}");
                            return NULL;
                        }
                        char *raw = (char *)malloc((size_t)bsize + 1);
                        if (!raw) {
                            snprintf(err->error_msg, sizeof(err->error_msg), "out of memory");
                            return NULL;
                        }
                        long blen = 0;
                        if (ei_decode_binary(buf, index, raw, &blen) != 0) {
                            free(raw);
                            snprintf(err->error_msg, sizeof(err->error_msg), "failed to decode raw bytes");
                            return NULL;
                        }
                        PyObject *pyb = PyBytes_FromStringAndSize(raw, (Py_ssize_t)blen);
                        free(raw);
                        return pyb;
                    }
                    if (arity == 2 && strcmp(tag, "tuple") == 0) {
                        *index = tag_idx;
                        PyObject *lst = decode_list_to_py_list(buf, index, batch, err);
                        if (!lst) return NULL;
                        PyObject *tup = PyList_AsTuple(lst);
                        Py_DECREF(lst);
                        return tup;
                    }
                    if (arity == 2 && strcmp(tag, "set") == 0) {
                        *index = tag_idx;
                        PyObject *lst = decode_list_to_py_list(buf, index, batch, err);
                        if (!lst) return NULL;
                        PyObject *s = PySet_New(lst);
                        Py_DECREF(lst);
                        if (!s) {
                            PyErr_Clear();
                            snprintf(err->error_msg, sizeof(err->error_msg), "failed to construct Python set");
                        }
                        return s;
                    }
                    if (arity == 3 && strcmp(tag, "impeller_ref") == 0) {
                        *index = tag_idx;
                        unsigned long long gen = 0, id = 0;
                        if (ei_decode_ulonglong(buf, index, &gen) != 0 ||
                            ei_decode_ulonglong(buf, index, &id) != 0) {
                            snprintf(err->error_msg, sizeof(err->error_msg), "invalid impeller_ref");
                            return NULL;
                        }
                        PyObject *found = NULL;
                        uint64_t expected_gen = 0;
                        LookupStatus st = handle_lookup(gen, id, &found, &expected_gen);
                        if (st == LOOKUP_STALE) {
                            err->stale = 1;
                            err->expected_gen = expected_gen;
                            err->got_gen = gen;
                            return NULL;
                        }
                        if (st == LOOKUP_UNAUTHORIZED) {
                            err->unauthorized = 1;
                            err->handle_id = id;
                            return NULL;
                        }
                        if (st != LOOKUP_OK) {
                            snprintf(err->error_msg, sizeof(err->error_msg), "unknown handle id %llu", id);
                            return NULL;
                        }
                        Py_INCREF(found);
                        return found;
                    }
                    if (arity == 2 && strcmp(tag, "step") == 0) {
                        *index = tag_idx;
                        long long step_idx = -1;
                        if (ei_decode_longlong(buf, index, &step_idx) != 0) {
                            snprintf(err->error_msg, sizeof(err->error_msg), "invalid step index");
                            return NULL;
                        }
                        if (!batch || step_idx < 0 || (size_t)step_idx >= batch->count || !batch->items[step_idx]) {
                            snprintf(err->error_msg, sizeof(err->error_msg), "step index %lld out of range", step_idx);
                            return NULL;
                        }
                        PyObject *ref = batch->items[step_idx];
                        Py_INCREF(ref);
                        return ref;
                    }
                }
            }
            PyObject *tup = PyTuple_New(arity);
            for (int i = 0; i < arity; i++) {
                PyObject *el = etf_to_py(buf, index, batch, err);
                if (!el) {
                    Py_DECREF(tup);
                    return NULL;
                }
                PyTuple_SetItem(tup, i, el);
            }
            return tup;
        }
        default:
            snprintf(err->error_msg, sizeof(err->error_msg), "unsupported ETF type %d", type);
            return NULL;
    }
}

/* ---------- Buffer / foreach helpers ---------- */

static size_t format_itemsize(const char *fmt) {
    if (!fmt || fmt[0] == '\0' || fmt[1] != '\0') return 0;
    switch (fmt[0]) {
        case 'b': case 'B': return 1;
        case 'h': case 'H': return 2;
        case 'i': case 'I': case 'f': return 4;
        case 'q': case 'Q': case 'd': return 8;
        default: return 0;
    }
}

static PyObject *make_array_from_bytes(const char *fmt, const char *data, size_t len) {
    PyObject *array_mod = PyImport_ImportModule("array");
    if (!array_mod) return NULL;
    PyObject *array_cls = PyObject_GetAttrString(array_mod, "array");
    Py_DECREF(array_mod);
    if (!array_cls) return NULL;

    PyObject *fmt_obj = PyUnicode_FromString(fmt);
    PyObject *args = PyTuple_Pack(1, fmt_obj);
    Py_DECREF(fmt_obj);
    PyObject *arr = PyObject_Call(array_cls, args, NULL);
    Py_DECREF(args);
    Py_DECREF(array_cls);
    if (!arr) return NULL;

    PyObject *bytes_obj = PyBytes_FromStringAndSize(data, (Py_ssize_t)len);
    if (!bytes_obj) {
        Py_DECREF(arr);
        return NULL;
    }
    PyObject *frombytes = PyObject_GetAttrString(arr, "frombytes");
    if (!frombytes) {
        Py_DECREF(bytes_obj);
        Py_DECREF(arr);
        return NULL;
    }
    PyObject *fb_args = PyTuple_Pack(1, bytes_obj);
    Py_DECREF(bytes_obj);
    PyObject *res = PyObject_Call(frombytes, fb_args, NULL);
    Py_DECREF(fb_args);
    Py_DECREF(frombytes);
    if (!res) {
        Py_DECREF(arr);
        return NULL;
    }
    Py_DECREF(res);
    return arr;
}

/* ---------- Core Command Execution (holds GIL) ---------- */

typedef struct {
    PyObject *result;
    int pinned;
    int custom_encoded;
    int shutdown_requested;
    int has_decode_err;
    DecodeErr derr;
    char security_err[256];
    char simple_err[256];
} OpOutcome;

static void execute_single_op(
    const char *buf,
    int *index,
    BatchContext *batch,
    ei_x_buff *direct_out,
    uint64_t req_id,
    OpOutcome *out
) {
    memset(out, 0, sizeof(*out));
    int type = 0, size = 0;
    if (ei_get_type(buf, index, &type, &size) != 0) {
        snprintf(out->simple_err, sizeof(out->simple_err), "invalid command term");
        return;
    }

    if (type == ERL_ATOM_EXT || type == ERL_SMALL_ATOM_EXT ||
        type == ERL_ATOM_UTF8_EXT || type == ERL_SMALL_ATOM_UTF8_EXT) {
        char atom[MAXATOMLEN_UTF8 + 1];
        if (ei_decode_atom(buf, index, atom) != 0) {
            snprintf(out->simple_err, sizeof(out->simple_err), "failed to decode command atom");
            return;
        }
        if (strcmp(atom, "ping") == 0) {
            if (direct_out) {
                encode_ok_header(direct_out, req_id);
                ei_x_encode_tuple_header(direct_out, 2);
                ei_x_encode_atom(direct_out, "pong");
                ei_x_encode_ulonglong(direct_out, g_state.generation);
                out->custom_encoded = 1;
            } else {
                out->result = PyLong_FromUnsignedLongLong(g_state.generation);
            }
            return;
        }
        if (strcmp(atom, "stats") == 0) {
            if (direct_out) {
                const char *pyver = Py_GetVersion();
                encode_ok_header(direct_out, req_id);
                ei_x_encode_map_header(direct_out, 4);
                ei_x_encode_atom(direct_out, "generation");
                ei_x_encode_ulonglong(direct_out, g_state.generation);
                ei_x_encode_atom(direct_out, "active_handles");
                ei_x_encode_ulonglong(direct_out, (unsigned long long)g_state.active_count);
                ei_x_encode_atom(direct_out, "requests_served");
                ei_x_encode_ulonglong(direct_out, g_state.requests_served);
                ei_x_encode_atom(direct_out, "python_version");
                ei_x_encode_binary(direct_out, pyver, (long)strlen(pyver));
                out->custom_encoded = 1;
            } else {
                Py_INCREF(Py_None);
                out->result = Py_None;
            }
            return;
        }
        if (strcmp(atom, "bump_generation") == 0) {
            uint64_t new_gen = handle_bump_generation();
            if (direct_out) {
                encode_ok_header(direct_out, req_id);
                ei_x_encode_ulonglong(direct_out, new_gen);
                out->custom_encoded = 1;
            } else {
                out->result = PyLong_FromUnsignedLongLong(new_gen);
            }
            return;
        }
        if (strcmp(atom, "shutdown") == 0) {
            out->shutdown_requested = 1;
            if (direct_out) {
                encode_ok_header(direct_out, req_id);
                ei_x_encode_atom(direct_out, "ok");
                out->custom_encoded = 1;
            } else {
                Py_INCREF(Py_None);
                out->result = Py_None;
            }
            return;
        }
        snprintf(out->simple_err, sizeof(out->simple_err), "unknown command atom: %s", atom);
        return;
    }

    if (type != ERL_SMALL_TUPLE_EXT && type != ERL_LARGE_TUPLE_EXT) {
        snprintf(out->simple_err, sizeof(out->simple_err), "command must be atom or tuple");
        return;
    }

    int arity = 0;
    if (ei_decode_tuple_header(buf, index, &arity) != 0 || arity < 1) {
        snprintf(out->simple_err, sizeof(out->simple_err), "invalid command tuple");
        return;
    }
    char op[MAXATOMLEN_UTF8 + 1];
    if (ei_decode_atom(buf, index, op) != 0) {
        snprintf(out->simple_err, sizeof(out->simple_err), "command tuple must start with atom");
        return;
    }

    if (strcmp(op, "import") == 0 && arity == 2) {
        char *mod_name = NULL;
        if (decode_string_like(buf, index, &mod_name, NULL) != 0) {
            snprintf(out->simple_err, sizeof(out->simple_err), "import expects module name string");
            return;
        }
        if (!sandbox_module_allowed(mod_name)) {
            snprintf(out->security_err, sizeof(out->security_err), "module import denied in sandbox: %s", mod_name);
            free(mod_name);
            return;
        }
        PyObject *mod = PyImport_ImportModule(mod_name);
        free(mod_name);
        if (!mod) return;
        out->result = mod;
        out->pinned = 1;
        return;
    }

    if (strcmp(op, "getattr") == 0 && arity == 3) {
        PyObject *target = etf_to_py(buf, index, batch, &out->derr);
        if (!target) { out->has_decode_err = 1; return; }
        char *attr = NULL;
        if (decode_string_like(buf, index, &attr, NULL) != 0) {
            Py_DECREF(target);
            snprintf(out->simple_err, sizeof(out->simple_err), "getattr expects attribute name");
            return;
        }
        if (sandbox_attr_blocked(attr)) {
            snprintf(out->security_err, sizeof(out->security_err), "attribute access denied in sandbox: %s", attr);
            free(attr);
            Py_DECREF(target);
            return;
        }
        PyObject *val = PyObject_GetAttrString(target, attr);
        free(attr);
        Py_DECREF(target);
        out->result = val;
        return;
    }

    if (strcmp(op, "setattr") == 0 && arity == 4) {
        PyObject *target = etf_to_py(buf, index, batch, &out->derr);
        if (!target) { out->has_decode_err = 1; return; }
        char *attr = NULL;
        if (decode_string_like(buf, index, &attr, NULL) != 0) {
            Py_DECREF(target);
            snprintf(out->simple_err, sizeof(out->simple_err), "setattr expects attribute name");
            return;
        }
        PyObject *val = etf_to_py(buf, index, batch, &out->derr);
        if (!val) {
            free(attr);
            Py_DECREF(target);
            out->has_decode_err = 1;
            return;
        }
        if (sandbox_attr_blocked(attr)) {
            snprintf(out->security_err, sizeof(out->security_err), "attribute write denied in sandbox: %s", attr);
            free(attr);
            Py_DECREF(val);
            Py_DECREF(target);
            return;
        }
        int rc = PyObject_SetAttrString(target, attr, val);
        free(attr);
        Py_DECREF(val);
        Py_DECREF(target);
        if (rc != 0) return;
        Py_INCREF(Py_None);
        out->result = Py_None;
        return;
    }

    if (strcmp(op, "call") == 0 && arity == 4) {
        PyObject *callable = etf_to_py(buf, index, batch, &out->derr);
        if (!callable) { out->has_decode_err = 1; return; }
        PyObject *args_list = decode_list_to_py_list(buf, index, batch, &out->derr);
        if (!args_list) { Py_DECREF(callable); out->has_decode_err = 1; return; }
        PyObject *kwargs = etf_to_py(buf, index, batch, &out->derr);
        if (!kwargs) { Py_DECREF(args_list); Py_DECREF(callable); out->has_decode_err = 1; return; }

        PyObject *args_tuple = PyList_AsTuple(args_list);
        Py_DECREF(args_list);
        PyObject *kw_dict = (kwargs == Py_None) ? NULL : kwargs;
        if (kw_dict != NULL && !PyDict_Check(kw_dict)) {
            Py_DECREF(args_tuple);
            Py_DECREF(kwargs);
            Py_DECREF(callable);
            snprintf(out->simple_err, sizeof(out->simple_err), "call kwargs must be a map or nil");
            return;
        }
        if (sandbox_validate_kwargs(kw_dict, out->security_err, sizeof(out->security_err)) != 0) {
            Py_DECREF(args_tuple);
            Py_DECREF(kwargs);
            Py_DECREF(callable);
            return;
        }
        PyObject *res = PyObject_Call(callable, args_tuple, kw_dict);
        Py_DECREF(args_tuple);
        Py_DECREF(kwargs);
        Py_DECREF(callable);
        out->result = res;
        return;
    }

    if (strcmp(op, "call_method") == 0 && arity == 5) {
        PyObject *target = etf_to_py(buf, index, batch, &out->derr);
        if (!target) { out->has_decode_err = 1; return; }
        char *method_name = NULL;
        if (decode_string_like(buf, index, &method_name, NULL) != 0) {
            Py_DECREF(target);
            snprintf(out->simple_err, sizeof(out->simple_err), "call_method expects method name");
            return;
        }
        PyObject *args_list = decode_list_to_py_list(buf, index, batch, &out->derr);
        if (!args_list) { free(method_name); Py_DECREF(target); out->has_decode_err = 1; return; }
        PyObject *kwargs = etf_to_py(buf, index, batch, &out->derr);
        if (!kwargs) { free(method_name); Py_DECREF(args_list); Py_DECREF(target); out->has_decode_err = 1; return; }

        if (sandbox_attr_blocked(method_name)) {
            snprintf(out->security_err, sizeof(out->security_err), "method call denied in sandbox: %s", method_name);
            free(method_name);
            Py_DECREF(args_list);
            Py_DECREF(kwargs);
            Py_DECREF(target);
            return;
        }

        PyObject *method = PyObject_GetAttrString(target, method_name);
        free(method_name);
        Py_DECREF(target);
        if (!method) {
            Py_DECREF(args_list);
            Py_DECREF(kwargs);
            return;
        }
        PyObject *args_tuple = PyList_AsTuple(args_list);
        Py_DECREF(args_list);
        PyObject *kw_dict = (kwargs == Py_None) ? NULL : kwargs;
        if (kw_dict != NULL && !PyDict_Check(kw_dict)) {
            Py_DECREF(args_tuple);
            Py_DECREF(kwargs);
            Py_DECREF(method);
            snprintf(out->simple_err, sizeof(out->simple_err), "call_method kwargs must be a map or nil");
            return;
        }
        if (sandbox_validate_kwargs(kw_dict, out->security_err, sizeof(out->security_err)) != 0) {
            Py_DECREF(args_tuple);
            Py_DECREF(kwargs);
            Py_DECREF(method);
            return;
        }
        PyObject *res = PyObject_Call(method, args_tuple, kw_dict);
        Py_DECREF(args_tuple);
        Py_DECREF(kwargs);
        Py_DECREF(method);
        out->result = res;
        return;
    }

    if (strcmp(op, "getitem") == 0 && arity == 3) {
        PyObject *target = etf_to_py(buf, index, batch, &out->derr);
        if (!target) { out->has_decode_err = 1; return; }
        PyObject *key = etf_to_py(buf, index, batch, &out->derr);
        if (!key) { Py_DECREF(target); out->has_decode_err = 1; return; }
        PyObject *res = PyObject_GetItem(target, key);
        Py_DECREF(key);
        Py_DECREF(target);
        out->result = res;
        return;
    }

    if (strcmp(op, "setitem") == 0 && arity == 4) {
        PyObject *target = etf_to_py(buf, index, batch, &out->derr);
        if (!target) { out->has_decode_err = 1; return; }
        PyObject *key = etf_to_py(buf, index, batch, &out->derr);
        if (!key) { Py_DECREF(target); out->has_decode_err = 1; return; }
        PyObject *val = etf_to_py(buf, index, batch, &out->derr);
        if (!val) { Py_DECREF(key); Py_DECREF(target); out->has_decode_err = 1; return; }
        int rc = PyObject_SetItem(target, key, val);
        Py_DECREF(val);
        Py_DECREF(key);
        Py_DECREF(target);
        if (rc != 0) return;
        Py_INCREF(Py_None);
        out->result = Py_None;
        return;
    }

    if (strcmp(op, "delitem") == 0 && arity == 3) {
        PyObject *target = etf_to_py(buf, index, batch, &out->derr);
        if (!target) { out->has_decode_err = 1; return; }
        PyObject *key = etf_to_py(buf, index, batch, &out->derr);
        if (!key) { Py_DECREF(target); out->has_decode_err = 1; return; }
        int rc = PyObject_DelItem(target, key);
        Py_DECREF(key);
        Py_DECREF(target);
        if (rc != 0) return;
        Py_INCREF(Py_None);
        out->result = Py_None;
        return;
    }

    if (strcmp(op, "len") == 0 && arity == 2) {
        PyObject *target = etf_to_py(buf, index, batch, &out->derr);
        if (!target) { out->has_decode_err = 1; return; }
        Py_ssize_t n = PyObject_Length(target);
        Py_DECREF(target);
        if (n < 0 && PyErr_Occurred()) return;
        out->result = PyLong_FromSsize_t(n);
        return;
    }

    if (strcmp(op, "dir") == 0 && arity == 2) {
        PyObject *target = etf_to_py(buf, index, batch, &out->derr);
        if (!target) { out->has_decode_err = 1; return; }
        PyObject *d = PyObject_Dir(target);
        Py_DECREF(target);
        if (!d) return;
        if (direct_out) {
            encode_ok_header(direct_out, req_id);
            py_encode_term(direct_out, d, 2);
            Py_DECREF(d);
            out->custom_encoded = 1;
        } else {
            out->result = d;
        }
        return;
    }

    if (strcmp(op, "repr") == 0 && arity == 2) {
        PyObject *target = etf_to_py(buf, index, batch, &out->derr);
        if (!target) { out->has_decode_err = 1; return; }
        PyObject *r = PyObject_Repr(target);
        Py_DECREF(target);
        out->result = r;
        return;
    }

    if (strcmp(op, "type_name") == 0 && arity == 2) {
        PyObject *target = etf_to_py(buf, index, batch, &out->derr);
        if (!target) { out->has_decode_err = 1; return; }
        PyObject *t = PyObject_Type(target);
        Py_DECREF(target);
        if (!t) return;
        PyObject *name = PyObject_GetAttrString(t, "__name__");
        Py_DECREF(t);
        out->result = name;
        return;
    }

    if (strcmp(op, "to_term") == 0 && arity == 3) {
        PyObject *target = etf_to_py(buf, index, batch, &out->derr);
        if (!target) { out->has_decode_err = 1; return; }
        long long depth = DEFAULT_MAX_DEPTH;
        if (ei_decode_longlong(buf, index, &depth) != 0) {
            Py_DECREF(target);
            snprintf(out->simple_err, sizeof(out->simple_err), "to_term expects integer max_depth");
            return;
        }
        if (direct_out) {
            encode_ok_header(direct_out, req_id);
            py_encode_term(direct_out, target, (int)depth);
            Py_DECREF(target);
            out->custom_encoded = 1;
        } else {
            out->result = target;
        }
        return;
    }

    if (strcmp(op, "get_buffer") == 0 && arity == 2) {
        PyObject *target = etf_to_py(buf, index, batch, &out->derr);
        if (!target) { out->has_decode_err = 1; return; }
        Py_buffer view;
        if (PyObject_GetBuffer(target, &view, PyBUF_FORMAT | PyBUF_STRIDES) != 0) {
            PyErr_Clear();
            if (PyObject_GetBuffer(target, &view, PyBUF_SIMPLE) != 0) {
                Py_DECREF(target);
                return;
            }
        }
        if (direct_out) {
            encode_ok_header(direct_out, req_id);
            ei_x_encode_map_header(direct_out, 4);
            ei_x_encode_atom(direct_out, "data");
            ei_x_encode_tuple_header(direct_out, 2);
            ei_x_encode_atom(direct_out, "bytes");
            ei_x_encode_binary(direct_out, view.buf, (long)view.len);
            ei_x_encode_atom(direct_out, "format");
            const char *fmt = view.format ? view.format : "B";
            ei_x_encode_binary(direct_out, fmt, (long)strlen(fmt));
            ei_x_encode_atom(direct_out, "itemsize");
            ei_x_encode_longlong(direct_out, (long long)view.itemsize);
            ei_x_encode_atom(direct_out, "shape");
            if (view.ndim > 0 && view.shape != NULL) {
                ei_x_encode_list_header(direct_out, view.ndim);
                for (int i = 0; i < view.ndim; i++) {
                    ei_x_encode_longlong(direct_out, (long long)view.shape[i]);
                }
                ei_x_encode_empty_list(direct_out);
            } else {
                ei_x_encode_list_header(direct_out, 1);
                ei_x_encode_longlong(direct_out, (long long)(view.itemsize > 0 ? view.len / view.itemsize : view.len));
                ei_x_encode_empty_list(direct_out);
            }
            out->custom_encoded = 1;
        } else {
            out->result = PyBytes_FromStringAndSize((const char *)view.buf, view.len);
        }
        PyBuffer_Release(&view);
        Py_DECREF(target);
        return;
    }

    if (strcmp(op, "set_buffer") == 0 && arity == 3) {
        PyObject *target = etf_to_py(buf, index, batch, &out->derr);
        if (!target) { out->has_decode_err = 1; return; }
        PyObject *data_obj = etf_to_py(buf, index, batch, &out->derr);
        if (!data_obj) { Py_DECREF(target); out->has_decode_err = 1; return; }
        if (!PyBytes_Check(data_obj)) {
            Py_DECREF(data_obj);
            Py_DECREF(target);
            snprintf(out->simple_err, sizeof(out->simple_err), "set_buffer expects {:bytes, binary}");
            return;
        }
        char *src = NULL;
        Py_ssize_t src_len = 0;
        PyBytes_AsStringAndSize(data_obj, &src, &src_len);
        Py_buffer view;
        if (PyObject_GetBuffer(target, &view, PyBUF_WRITABLE) != 0) {
            Py_DECREF(data_obj);
            Py_DECREF(target);
            return;
        }
        if (view.len != src_len) {
            Py_ssize_t expected_len = view.len;
            PyBuffer_Release(&view);
            Py_DECREF(data_obj);
            Py_DECREF(target);
            snprintf(out->simple_err, sizeof(out->simple_err),
                     "buffer size mismatch: target=%zd bytes, input=%zd bytes",
                     expected_len, src_len);
            return;
        }
        memcpy(view.buf, src, (size_t)src_len);
        PyBuffer_Release(&view);
        Py_DECREF(data_obj);
        Py_DECREF(target);
        Py_INCREF(Py_None);
        out->result = Py_None;
        return;
    }

    if (strcmp(op, "foreach_get") == 0 && arity == 5) {
        PyObject *target = etf_to_py(buf, index, batch, &out->derr);
        if (!target) { out->has_decode_err = 1; return; }
        char *attr = NULL;
        if (decode_string_like(buf, index, &attr, NULL) != 0) {
            Py_DECREF(target);
            snprintf(out->simple_err, sizeof(out->simple_err), "foreach_get expects attribute string");
            return;
        }
        char *fmt = NULL;
        if (decode_string_like(buf, index, &fmt, NULL) != 0) {
            free(attr);
            Py_DECREF(target);
            snprintf(out->simple_err, sizeof(out->simple_err), "foreach_get expects format char");
            return;
        }
        long long count = 0;
        if (ei_decode_longlong(buf, index, &count) != 0 || count < 0) {
            free(attr);
            free(fmt);
            Py_DECREF(target);
            snprintf(out->simple_err, sizeof(out->simple_err), "foreach_get expects non-negative count");
            return;
        }
        size_t itemsize = format_itemsize(fmt);
        if (itemsize == 0) {
            free(attr);
            free(fmt);
            Py_DECREF(target);
            snprintf(out->simple_err, sizeof(out->simple_err), "unsupported array format char");
            return;
        }
        size_t total_bytes = (size_t)count * itemsize;
        char *zeros = (char *)calloc(total_bytes > 0 ? total_bytes : 1, 1);
        if (!zeros) {
            free(attr);
            free(fmt);
            Py_DECREF(target);
            snprintf(out->simple_err, sizeof(out->simple_err), "out of memory");
            return;
        }
        PyObject *arr = make_array_from_bytes(fmt, zeros, total_bytes);
        free(zeros);
        free(fmt);
        if (!arr) {
            free(attr);
            Py_DECREF(target);
            return;
        }
        PyObject *fn = PyObject_GetAttrString(target, "foreach_get");
        Py_DECREF(target);
        if (!fn) {
            free(attr);
            Py_DECREF(arr);
            return;
        }
        PyObject *attr_obj = PyUnicode_FromString(attr);
        free(attr);
        PyObject *args = PyTuple_Pack(2, attr_obj, arr);
        Py_DECREF(attr_obj);
        PyObject *call_res = PyObject_Call(fn, args, NULL);
        Py_DECREF(args);
        Py_DECREF(fn);
        if (!call_res) {
            Py_DECREF(arr);
            return;
        }
        Py_DECREF(call_res);

        Py_buffer view;
        if (PyObject_GetBuffer(arr, &view, PyBUF_SIMPLE) != 0) {
            Py_DECREF(arr);
            return;
        }
        if (direct_out) {
            encode_ok_header(direct_out, req_id);
            ei_x_encode_tuple_header(direct_out, 2);
            ei_x_encode_atom(direct_out, "bytes");
            ei_x_encode_binary(direct_out, view.buf, (long)view.len);
            out->custom_encoded = 1;
        } else {
            out->result = PyBytes_FromStringAndSize((const char *)view.buf, view.len);
        }
        PyBuffer_Release(&view);
        Py_DECREF(arr);
        return;
    }

    if (strcmp(op, "foreach_set") == 0 && arity == 5) {
        PyObject *target = etf_to_py(buf, index, batch, &out->derr);
        if (!target) { out->has_decode_err = 1; return; }
        char *attr = NULL;
        if (decode_string_like(buf, index, &attr, NULL) != 0) {
            Py_DECREF(target);
            snprintf(out->simple_err, sizeof(out->simple_err), "foreach_set expects attribute string");
            return;
        }
        char *fmt = NULL;
        if (decode_string_like(buf, index, &fmt, NULL) != 0) {
            free(attr);
            Py_DECREF(target);
            snprintf(out->simple_err, sizeof(out->simple_err), "foreach_set expects format char");
            return;
        }
        PyObject *data_obj = etf_to_py(buf, index, batch, &out->derr);
        if (!data_obj) {
            free(attr);
            free(fmt);
            Py_DECREF(target);
            out->has_decode_err = 1;
            return;
        }
        if (!PyBytes_Check(data_obj)) {
            free(attr);
            free(fmt);
            Py_DECREF(data_obj);
            Py_DECREF(target);
            snprintf(out->simple_err, sizeof(out->simple_err), "foreach_set expects {:bytes, binary}");
            return;
        }
        char *raw = NULL;
        Py_ssize_t raw_len = 0;
        PyBytes_AsStringAndSize(data_obj, &raw, &raw_len);
        PyObject *arr = make_array_from_bytes(fmt, raw, (size_t)raw_len);
        free(fmt);
        Py_DECREF(data_obj);
        if (!arr) {
            free(attr);
            Py_DECREF(target);
            return;
        }
        PyObject *fn = PyObject_GetAttrString(target, "foreach_set");
        Py_DECREF(target);
        if (!fn) {
            free(attr);
            Py_DECREF(arr);
            return;
        }
        PyObject *attr_obj = PyUnicode_FromString(attr);
        free(attr);
        PyObject *args = PyTuple_Pack(2, attr_obj, arr);
        Py_DECREF(attr_obj);
        PyObject *call_res = PyObject_Call(fn, args, NULL);
        Py_DECREF(args);
        Py_DECREF(fn);
        Py_DECREF(arr);
        if (!call_res) return;
        Py_DECREF(call_res);
        Py_INCREF(Py_None);
        out->result = Py_None;
        return;
    }

    if (strcmp(op, "release") == 0 && arity == 2) {
        int ltype = 0, lsize = 0;
        if (ei_get_type(buf, index, &ltype, &lsize) != 0) {
            snprintf(out->simple_err, sizeof(out->simple_err), "release expects list of ids");
            return;
        }
        if (ltype == ERL_NIL_EXT) {
            int a = 0;
            ei_decode_list_header(buf, index, &a);
        } else if (ltype == ERL_STRING_EXT) {
            unsigned char *ids = (unsigned char *)malloc((size_t)lsize + 1);
            if (ids && ei_decode_string(buf, index, (char *)ids) == 0) {
                for (int i = 0; i < lsize; i++) {
                    handle_release((uint64_t)ids[i]);
                }
            }
            free(ids);
        } else if (ltype == ERL_LIST_EXT) {
            int count = 0;
            ei_decode_list_header(buf, index, &count);
            for (int i = 0; i < count; i++) {
                unsigned long long id = 0;
                if (ei_decode_ulonglong(buf, index, &id) == 0) {
                    handle_release(id);
                }
            }
            int tail = 0;
            ei_decode_list_header(buf, index, &tail);
        } else {
            snprintf(out->simple_err, sizeof(out->simple_err), "release expects list of handle ids");
            return;
        }
        Py_INCREF(Py_None);
        out->result = Py_None;
        return;
    }

    snprintf(out->simple_err, sizeof(out->simple_err), "unknown command %s/%d", op, arity);
}

static void maybe_push_blender_undo(const char *label) {
    if (!label || label[0] == '\0') return;
    PyObject *bpy = PyImport_ImportModule("bpy");
    if (!bpy) {
        PyErr_Clear();
        return;
    }
    PyObject *ops = PyObject_GetAttrString(bpy, "ops");
    Py_DECREF(bpy);
    if (!ops) { PyErr_Clear(); return; }
    PyObject *ed = PyObject_GetAttrString(ops, "ed");
    Py_DECREF(ops);
    if (!ed) { PyErr_Clear(); return; }
    PyObject *undo_push = PyObject_GetAttrString(ed, "undo_push");
    Py_DECREF(ed);
    if (!undo_push) { PyErr_Clear(); return; }

    PyObject *args = PyTuple_New(0);
    PyObject *kwargs = PyDict_New();
    PyObject *msg = PyUnicode_FromString(label);
    PyDict_SetItemString(kwargs, "message", msg);
    Py_DECREF(msg);
    PyObject *res = PyObject_Call(undo_push, args, kwargs);
    Py_XDECREF(res);
    Py_DECREF(kwargs);
    Py_DECREF(args);
    Py_DECREF(undo_push);
    PyErr_Clear();
}

static void execute_batch(const char *buf, int *index, uint64_t req_id, ei_x_buff *out) {
    int ltype = 0, lsize = 0;
    if (ei_get_type(buf, index, &ltype, &lsize) != 0) {
        encode_error_tuple(out, req_id, "protocol_error", "batch expects list of ops");
        return;
    }

    int op_count = 0;
    if (ltype == ERL_NIL_EXT) {
        ei_decode_list_header(buf, index, &op_count);
    } else if (ltype == ERL_LIST_EXT) {
        if (ei_decode_list_header(buf, index, &op_count) != 0) {
            encode_error_tuple(out, req_id, "protocol_error", "invalid batch op list");
            return;
        }
    } else {
        encode_error_tuple(out, req_id, "protocol_error", "batch expects list of ops");
        return;
    }

    BatchContext batch = {0};
    if (op_count > 0) {
        batch.items = (PyObject **)calloc((size_t)op_count, sizeof(PyObject *));
        if (!batch.items) {
            encode_error_atom(out, req_id, "out_of_memory");
            return;
        }
    }

    int failed = 0;
    int last_pinned = 0;
    for (int i = 0; i < op_count; i++) {
        OpOutcome step_out;
        execute_single_op(buf, index, &batch, NULL, req_id, &step_out);
        if (step_out.has_decode_err) {
            if (step_out.derr.stale) {
                encode_stale_handle_error(out, req_id, step_out.derr.expected_gen, step_out.derr.got_gen);
            } else if (step_out.derr.unauthorized) {
                encode_error_tuple(out, req_id, "unauthorized_handle", "handle belongs to another client");
            } else {
                encode_error_tuple(out, req_id, "decode_error", step_out.derr.error_msg);
            }
            failed = 1;
            break;
        }
        if (step_out.security_err[0] != '\0') {
            encode_error_tuple(out, req_id, "security_violation", step_out.security_err);
            failed = 1;
            break;
        }
        if (step_out.simple_err[0] != '\0') {
            encode_error_tuple(out, req_id, "protocol_error", step_out.simple_err);
            failed = 1;
            break;
        }
        if (step_out.result == NULL) {
            if (PyErr_Occurred()) {
                encode_python_exception(out, req_id);
            } else {
                encode_error_tuple(out, req_id, "internal_error", "batch step produced null result");
            }
            failed = 1;
            break;
        }
        batch.items[i] = step_out.result;
        batch.count = (size_t)(i + 1);
        last_pinned = step_out.pinned;
    }

    if (!failed) {
        if (ltype == ERL_LIST_EXT) {
            int tail = 0;
            ei_decode_list_header(buf, index, &tail);
        }

        /* Parse batch opts map: %{return: :last | :all | {:step, idx} | {:to_term, idx, depth}, undo: binary | nil} */
        int return_mode = 0; /* 0=last, 1=all, 2=step, 3=to_term */
        long long return_idx = (op_count > 0) ? (op_count - 1) : -1;
        long long term_depth = DEFAULT_MAX_DEPTH;
        char *undo_label = NULL;

        int otype = 0, osize = 0;
        if (ei_get_type(buf, index, &otype, &osize) == 0 && otype == ERL_MAP_EXT) {
            int map_arity = 0;
            ei_decode_map_header(buf, index, &map_arity);
            for (int i = 0; i < map_arity; i++) {
                char key[MAXATOMLEN_UTF8 + 1];
                if (ei_decode_atom(buf, index, key) != 0) {
                    ei_skip_term(buf, index);
                    ei_skip_term(buf, index);
                    continue;
                }
                if (strcmp(key, "undo") == 0) {
                    int utype = 0, usize = 0;
                    if (ei_get_type(buf, index, &utype, &usize) == 0 && utype == ERL_BINARY_EXT) {
                        decode_string_like(buf, index, &undo_label, NULL);
                    } else {
                        ei_skip_term(buf, index);
                    }
                } else if (strcmp(key, "return") == 0) {
                    int rtype = 0, rsize = 0;
                    if (ei_get_type(buf, index, &rtype, &rsize) == 0) {
                        if (rtype == ERL_ATOM_EXT || rtype == ERL_SMALL_ATOM_EXT ||
                            rtype == ERL_ATOM_UTF8_EXT || rtype == ERL_SMALL_ATOM_UTF8_EXT) {
                            char ratom[MAXATOMLEN_UTF8 + 1];
                            ei_decode_atom(buf, index, ratom);
                            if (strcmp(ratom, "all") == 0) {
                                return_mode = 1;
                            } else {
                                return_mode = 0;
                            }
                        } else if (rtype == ERL_SMALL_TUPLE_EXT || rtype == ERL_LARGE_TUPLE_EXT) {
                            int tarity = 0;
                            ei_decode_tuple_header(buf, index, &tarity);
                            char rtag[MAXATOMLEN_UTF8 + 1];
                            ei_decode_atom(buf, index, rtag);
                            if (tarity == 2 && strcmp(rtag, "step") == 0) {
                                ei_decode_longlong(buf, index, &return_idx);
                                return_mode = 2;
                            } else if (tarity == 3 && strcmp(rtag, "to_term") == 0) {
                                ei_decode_longlong(buf, index, &return_idx);
                                ei_decode_longlong(buf, index, &term_depth);
                                return_mode = 3;
                            } else {
                                for (int j = 1; j < tarity; j++) ei_skip_term(buf, index);
                            }
                        } else {
                            ei_skip_term(buf, index);
                        }
                    }
                } else {
                    ei_skip_term(buf, index);
                }
            }
        }

        if (undo_label != NULL) {
            maybe_push_blender_undo(undo_label);
            free(undo_label);
        }

        encode_ok_header(out, req_id);
        if (op_count == 0) {
            ei_x_encode_atom(out, "nil");
        } else if (return_mode == 1) {
            ei_x_encode_list_header(out, op_count);
            for (int i = 0; i < op_count; i++) {
                py_encode_result(out, batch.items[i], 0);
            }
            ei_x_encode_empty_list(out);
        } else if (return_mode == 3) {
            if (return_idx < 0 || return_idx >= op_count) return_idx = op_count - 1;
            py_encode_term(out, batch.items[return_idx], (int)term_depth);
        } else {
            if (return_idx < 0 || return_idx >= op_count) return_idx = op_count - 1;
            py_encode_result(out, batch.items[return_idx], (return_idx == op_count - 1) ? last_pinned : 0);
        }
    }

    for (size_t i = 0; i < batch.count; i++) {
        Py_XDECREF(batch.items[i]);
    }
    free(batch.items);
}

static int dispatch_request(const uint8_t *payload, uint32_t payload_len, ei_x_buff *out) {
    (void)payload_len;
    const char *buf = (const char *)payload;
    int index = 0;
    int version = 0;
    int shutdown_req = 0;

    ei_x_new_with_version(out);

    if (ei_decode_version(buf, &index, &version) != 0) {
        encode_error_tuple(out, 0, "protocol_error", "invalid ETF version header");
        return 0;
    }

    int arity = 0;
    if (ei_decode_tuple_header(buf, &index, &arity) != 0 || arity != 2) {
        encode_error_tuple(out, 0, "protocol_error", "request must be {req_id, command}");
        return 0;
    }

    unsigned long long req_id = 0;
    if (ei_decode_ulonglong(buf, &index, &req_id) != 0) {
        encode_error_tuple(out, 0, "protocol_error", "req_id must be unsigned integer");
        return 0;
    }

    g_state.requests_served++;

    /* Peek for {:batch, ops, opts} */
    int peek_idx = index;
    int type = 0, size = 0;
    if (ei_get_type(buf, &peek_idx, &type, &size) == 0 &&
        (type == ERL_SMALL_TUPLE_EXT || type == ERL_LARGE_TUPLE_EXT)) {
        int tarity = 0;
        if (ei_decode_tuple_header(buf, &peek_idx, &tarity) == 0 && tarity == 3) {
            char tag[MAXATOMLEN_UTF8 + 1];
            if (ei_decode_atom(buf, &peek_idx, tag) == 0 && strcmp(tag, "batch") == 0) {
                index = peek_idx;
                execute_batch(buf, &index, req_id, out);
                return 0;
            }
        }
    }

    OpOutcome res;
    execute_single_op(buf, &index, NULL, out, req_id, &res);
    shutdown_req = res.shutdown_requested;

    if (res.custom_encoded) {
        return shutdown_req;
    }
    if (res.has_decode_err) {
        if (res.derr.stale) {
            encode_stale_handle_error(out, req_id, res.derr.expected_gen, res.derr.got_gen);
        } else if (res.derr.unauthorized) {
            encode_error_tuple(out, req_id, "unauthorized_handle", "handle belongs to another client");
        } else {
            encode_error_tuple(out, req_id, "decode_error", res.derr.error_msg);
        }
        return shutdown_req;
    }
    if (res.security_err[0] != '\0') {
        encode_error_tuple(out, req_id, "security_violation", res.security_err);
        return shutdown_req;
    }
    if (res.simple_err[0] != '\0') {
        encode_error_tuple(out, req_id, "protocol_error", res.simple_err);
        return shutdown_req;
    }
    if (res.result == NULL) {
        if (PyErr_Occurred()) {
            encode_python_exception(out, req_id);
        } else {
            encode_error_tuple(out, req_id, "internal_error", "null result without exception");
        }
        return shutdown_req;
    }

    encode_ok_header(out, req_id);
    py_encode_result(out, res.result, res.pinned);
    Py_DECREF(res.result);
    return shutdown_req;
}

/* ---------- Framed Socket I/O ---------- */

static int read_exact(impeller_sock_t fd, void *dst, size_t len) {
    uint8_t *p = (uint8_t *)dst;
    size_t got = 0;
    while (got < len) {
#ifdef _WIN32
        int chunk = (len - got > (size_t)INT_MAX) ? INT_MAX : (int)(len - got);
        int n = recv(fd, (char *)(p + got), chunk, 0);
        if (n == SOCKET_ERROR) {
            if (WSAGetLastError() == WSAEINTR) continue;
            return -1;
        }
        if (n == 0) {
            return -1;
        }
        got += (size_t)n;
#else
        ssize_t n = read(fd, p + got, len - got);
        if (n < 0) {
            if (errno == EINTR) continue;
            return -1;
        }
        if (n == 0) {
            return -1;
        }
        got += (size_t)n;
#endif
    }
    return 0;
}

static int write_exact(impeller_sock_t fd, const void *src, size_t len) {
    const uint8_t *p = (const uint8_t *)src;
    size_t sent = 0;
    while (sent < len) {
#ifdef _WIN32
        int chunk = (len - sent > (size_t)INT_MAX) ? INT_MAX : (int)(len - sent);
        int n = send(fd, (const char *)(p + sent), chunk, 0);
        if (n == SOCKET_ERROR) {
            if (WSAGetLastError() == WSAEINTR) continue;
            return -1;
        }
        if (n == 0) {
            return -1;
        }
        sent += (size_t)n;
#else
        ssize_t n = write(fd, p + sent, len - sent);
        if (n < 0) {
            if (errno == EINTR) continue;
            return -1;
        }
        if (n == 0) {
            return -1;
        }
        sent += (size_t)n;
#endif
    }
    return 0;
}

static int read_frame(impeller_sock_t fd, uint8_t **out_buf, uint32_t *out_len) {
    uint32_t net_len = 0;
    if (read_exact(fd, &net_len, sizeof(net_len)) != 0) {
        return -1;
    }
    uint32_t len = ntohl(net_len);
    if (len == 0 || len > MAX_FRAME_SIZE) {
        return -1;
    }
    uint8_t *buf = (uint8_t *)malloc(len);
    if (!buf) {
        return -1;
    }
    if (read_exact(fd, buf, len) != 0) {
        free(buf);
        return -1;
    }
    *out_buf = buf;
    *out_len = len;
    return 0;
}

static int write_frame(impeller_sock_t fd, const void *data, uint32_t len) {
    uint32_t net_len = htonl(len);
    impeller_mutex_lock(&g_write_mu);
    int rc = write_exact(fd, &net_len, sizeof(net_len));
    if (rc == 0) {
        rc = write_exact(fd, data, len);
    }
    impeller_mutex_unlock(&g_write_mu);
    return rc;
}

static void set_socket_os_error(const char *op) {
#ifdef _WIN32
    PyErr_Format(PyExc_OSError, "%s failed (WSA error %d)", op, WSAGetLastError());
#else
    (void)op;
    PyErr_SetFromErrno(PyExc_OSError);
#endif
}

static void set_connect_error(const char *host, int port) {
#ifdef _WIN32
    PyErr_Format(PyExc_ConnectionRefusedError, "failed to connect to %s:%d (WSA error %d)", host, port, WSAGetLastError());
#else
    (void)host;
    (void)port;
    PyErr_SetFromErrno(PyExc_ConnectionRefusedError);
#endif
}

/* ---------- Live Server Background I/O Thread ---------- */

static void enqueue_item(impeller_sock_t client_fd, uint64_t client_id, int is_disconnect, uint8_t *payload, uint32_t payload_len) {
    PendingReq *node = (PendingReq *)malloc(sizeof(PendingReq));
    if (!node) {
        free(payload);
        return;
    }
    node->client_fd = client_fd;
    node->client_id = client_id;
    node->is_disconnect = is_disconnect;
    node->payload = payload;
    node->payload_len = payload_len;
    node->next = NULL;

    impeller_mutex_lock(&g_queue_mu);
    if (g_queue_tail) {
        g_queue_tail->next = node;
    } else {
        g_queue_head = node;
    }
    g_queue_tail = node;
    impeller_atomic_store(&g_has_pending, 1);
    impeller_mutex_unlock(&g_queue_mu);
}

static IMPELLER_THREAD_RET server_thread_fn(void *arg) {
    (void)arg;
#ifdef _WIN32
    WSAPOLLFD pfds[MAX_CLIENTS + 1];
#else
    struct pollfd pfds[MAX_CLIENTS + 1];
#endif
    uint64_t client_ids[MAX_CLIENTS + 1];
    int nfds = 1;
    pfds[0].fd = g_listen_fd;
#ifdef _WIN32
    pfds[0].events = POLLRDNORM;
#else
    pfds[0].events = POLLIN;
#endif
    pfds[0].revents = 0;
    client_ids[0] = 0;

    while (!impeller_atomic_load(&g_server_stop)) {
#ifdef _WIN32
        int rc = WSAPoll(pfds, (ULONG)nfds, 50);
        if (rc == SOCKET_ERROR) {
            if (WSAGetLastError() == WSAEINTR) continue;
            break;
        }
#else
        int rc = poll(pfds, (nfds_t)nfds, 50);
        if (rc < 0) {
            if (errno == EINTR) continue;
            break;
        }
#endif
        if (rc == 0) {
            continue;
        }

#ifdef _WIN32
        if (pfds[0].revents & (POLLIN | POLLRDNORM)) {
#else
        if (pfds[0].revents & POLLIN) {
#endif
            impeller_sock_t cfd = accept(g_listen_fd, NULL, NULL);
            if (impeller_sock_valid(cfd)) {
                if (nfds < MAX_CLIENTS + 1) {
                    pfds[nfds].fd = cfd;
#ifdef _WIN32
                    pfds[nfds].events = POLLRDNORM;
#else
                    pfds[nfds].events = POLLIN;
#endif
                    pfds[nfds].revents = 0;
                    client_ids[nfds] = g_next_client_id++;
                    nfds++;
                    impeller_atomic_store(&g_client_count, nfds - 1);
                } else {
                    impeller_close_sock(cfd);
                }
            }
        }

        for (int i = 1; i < nfds; ) {
#ifdef _WIN32
            if (pfds[i].revents & (POLLIN | POLLRDNORM | POLLERR | POLLHUP)) {
#else
            if (pfds[i].revents & (POLLIN | POLLERR | POLLHUP)) {
#endif
                uint8_t *payload = NULL;
                uint32_t payload_len = 0;
                if (read_frame(pfds[i].fd, &payload, &payload_len) == 0) {
                    enqueue_item(pfds[i].fd, client_ids[i], 0, payload, payload_len);
                    i++;
                } else {
                    uint64_t dead_id = client_ids[i];
                    impeller_close_sock(pfds[i].fd);
                    pfds[i] = pfds[nfds - 1];
                    client_ids[i] = client_ids[nfds - 1];
                    nfds--;
                    impeller_atomic_store(&g_client_count, nfds - 1);
                    enqueue_item(IMPELLER_INVALID_SOCK, dead_id, 1, NULL, 0);
                }
            } else {
                i++;
            }
        }
    }

    for (int i = 1; i < nfds; i++) {
        impeller_close_sock(pfds[i].fd);
    }
    impeller_atomic_store(&g_client_count, 0);
    IMPELLER_THREAD_RETURN;
}

/* ---------- Headless Stdin EOF Watcher Thread ---------- */

static IMPELLER_THREAD_RET stdin_watcher_fn(void *arg) {
    (void)arg;
    char buf[64];
#ifdef _WIN32
    HANDLE h_stdin = GetStdHandle(STD_INPUT_HANDLE);
    if (h_stdin == INVALID_HANDLE_VALUE || h_stdin == NULL) {
        IMPELLER_THREAD_RETURN;
    }
    for (;;) {
        DWORD n = 0;
        BOOL ok = ReadFile(h_stdin, buf, (DWORD)sizeof(buf), &n, NULL);
        if (!ok || n == 0) {
            impeller_atomic_store(&g_headless_stop, 1);
            if (impeller_sock_valid(g_headless_fd)) {
                impeller_shutdown_sock(g_headless_fd);
            }
            break;
        }
    }
#else
    for (;;) {
        ssize_t n = read(STDIN_FILENO, buf, sizeof(buf));
        if (n <= 0) {
            if (n < 0 && errno == EINTR) continue;
            impeller_atomic_store(&g_headless_stop, 1);
            if (impeller_sock_valid(g_headless_fd)) {
                impeller_shutdown_sock(g_headless_fd);
            }
            break;
        }
    }
#endif
    IMPELLER_THREAD_RETURN;
}

static PyObject *run_headless_loop(impeller_sock_t fd, int watch_stdin) {
    impeller_atomic_store(&g_headless_stop, 0);
    g_headless_fd = fd;

    impeller_thread_t watcher;
    int watcher_started = 0;
    if (watch_stdin) {
        if (impeller_thread_create(&watcher, stdin_watcher_fn, NULL) == 0) {
            watcher_started = 1;
            impeller_thread_detach(watcher);
        }
    }

    while (!impeller_atomic_load(&g_headless_stop)) {
        uint8_t *payload = NULL;
        uint32_t payload_len = 0;
        int read_rc = -1;

        Py_BEGIN_ALLOW_THREADS
        read_rc = read_frame(fd, &payload, &payload_len);
        Py_END_ALLOW_THREADS

        if (read_rc != 0) {
            break;
        }

        ei_x_buff reply;
        int shutdown_req = dispatch_request(payload, payload_len, &reply);
        free(payload);

        int write_rc = -1;
        Py_BEGIN_ALLOW_THREADS
        write_rc = write_frame(fd, reply.buff, (uint32_t)reply.index);
        Py_END_ALLOW_THREADS

        ei_x_free(&reply);

        if (write_rc != 0 || shutdown_req) {
            break;
        }
    }

    g_headless_fd = IMPELLER_INVALID_SOCK;
    impeller_close_sock(fd);
    (void)watcher_started;
    Py_RETURN_NONE;
}

/* ---------- Python Module Functions ---------- */

static PyObject *py_run_headless(PyObject *self, PyObject *args) {
    (void)self;
#ifdef _WIN32
    (void)args;
    PyErr_SetString(PyExc_NotImplementedError, "Unix domain sockets are not supported on Windows; use run_headless_tcp");
    return NULL;
#else
    const char *socket_path = NULL;
    int watch_stdin = 1;
    if (!PyArg_ParseTuple(args, "s|p", &socket_path, &watch_stdin)) {
        return NULL;
    }

    impeller_ignore_sigpipe();
    handle_table_init();

    int fd = socket(AF_UNIX, SOCK_STREAM, 0);
    if (fd < 0) {
        PyErr_SetFromErrno(PyExc_OSError);
        return NULL;
    }

    struct sockaddr_un addr;
    memset(&addr, 0, sizeof(addr));
    addr.sun_family = AF_UNIX;
    if (strlen(socket_path) >= sizeof(addr.sun_path)) {
        close(fd);
        PyErr_SetString(PyExc_ValueError, "unix socket path too long");
        return NULL;
    }
    strncpy(addr.sun_path, socket_path, sizeof(addr.sun_path) - 1);

    int connected = 0;
    Py_BEGIN_ALLOW_THREADS
    for (int attempt = 0; attempt < 50; attempt++) {
        if (connect(fd, (struct sockaddr *)&addr, sizeof(addr)) == 0) {
            connected = 1;
            break;
        }
        impeller_sleep_ms(20);
    }
    Py_END_ALLOW_THREADS

    if (!connected) {
        close(fd);
        PyErr_SetFromErrno(PyExc_ConnectionRefusedError);
        return NULL;
    }

    return run_headless_loop(fd, watch_stdin);
#endif
}

static PyObject *py_run_headless_tcp(PyObject *self, PyObject *args) {
    (void)self;
    const char *host = NULL;
    int port = 0;
    int watch_stdin = 1;
    if (!PyArg_ParseTuple(args, "si|p", &host, &port, &watch_stdin)) {
        return NULL;
    }
    if (port <= 0 || port > 65535) {
        PyErr_SetString(PyExc_ValueError, "TCP port must be in 1..65535");
        return NULL;
    }
    if (impeller_ensure_winsock() != 0) {
        PyErr_SetString(PyExc_OSError, "WSAStartup failed");
        return NULL;
    }

    impeller_ignore_sigpipe();
    handle_table_init();

    impeller_sock_t fd = socket(AF_INET, SOCK_STREAM, 0);
    if (!impeller_sock_valid(fd)) {
        set_socket_os_error("socket");
        return NULL;
    }

    struct sockaddr_in addr;
    memset(&addr, 0, sizeof(addr));
    addr.sin_family = AF_INET;
    addr.sin_port = htons((uint16_t)port);
    if (inet_pton(AF_INET, host, &addr.sin_addr) != 1) {
        impeller_close_sock(fd);
        PyErr_SetString(PyExc_ValueError, "invalid IPv4 host address");
        return NULL;
    }

    int connected = 0;
    Py_BEGIN_ALLOW_THREADS
    for (int attempt = 0; attempt < 50; attempt++) {
        if (connect(fd, (struct sockaddr *)&addr, sizeof(addr)) == 0) {
            connected = 1;
            break;
        }
        impeller_sleep_ms(20);
    }
    Py_END_ALLOW_THREADS

    if (!connected) {
        impeller_close_sock(fd);
        set_connect_error(host, port);
        return NULL;
    }

    return run_headless_loop(fd, watch_stdin);
}

static PyObject *py_start_server_unix(PyObject *self, PyObject *args) {
    (void)self;
#ifdef _WIN32
    (void)args;
    PyErr_SetString(PyExc_NotImplementedError, "Unix domain sockets are not supported on Windows; use start_server_tcp");
    return NULL;
#else
    const char *socket_path = NULL;
    if (!PyArg_ParseTuple(args, "s", &socket_path)) {
        return NULL;
    }
    if (impeller_atomic_load(&g_server_running)) {
        PyErr_SetString(PyExc_RuntimeError, "Impeller server is already running");
        return NULL;
    }

    impeller_ignore_sigpipe();
    handle_table_init();

    int fd = socket(AF_UNIX, SOCK_STREAM, 0);
    if (fd < 0) {
        PyErr_SetFromErrno(PyExc_OSError);
        return NULL;
    }

    struct sockaddr_un addr;
    memset(&addr, 0, sizeof(addr));
    addr.sun_family = AF_UNIX;
    if (strlen(socket_path) >= sizeof(addr.sun_path)) {
        close(fd);
        PyErr_SetString(PyExc_ValueError, "unix socket path too long");
        return NULL;
    }
    strncpy(addr.sun_path, socket_path, sizeof(addr.sun_path) - 1);
    unlink(socket_path);

    if (bind(fd, (struct sockaddr *)&addr, sizeof(addr)) != 0) {
        close(fd);
        PyErr_SetFromErrno(PyExc_OSError);
        return NULL;
    }
    chmod(socket_path, 0600);
    if (listen(fd, 16) != 0) {
        close(fd);
        unlink(socket_path);
        PyErr_SetFromErrno(PyExc_OSError);
        return NULL;
    }

    g_listen_fd = fd;
    strncpy(g_server_mode, "unix", sizeof(g_server_mode) - 1);
    strncpy(g_server_addr, socket_path, sizeof(g_server_addr) - 1);
    strncpy(g_unix_path, socket_path, sizeof(g_unix_path) - 1);
    impeller_atomic_store(&g_server_stop, 0);
    impeller_atomic_store(&g_server_running, 1);

    if (impeller_thread_create(&g_server_thread, server_thread_fn, NULL) != 0) {
        close(fd);
        unlink(socket_path);
        g_listen_fd = IMPELLER_INVALID_SOCK;
        impeller_atomic_store(&g_server_running, 0);
        PyErr_SetString(PyExc_RuntimeError, "failed to spawn server thread");
        return NULL;
    }

    Py_RETURN_NONE;
#endif
}

static PyObject *py_start_server_tcp(PyObject *self, PyObject *args) {
    (void)self;
    const char *host = "127.0.0.1";
    int port = 0;
    if (!PyArg_ParseTuple(args, "|si", &host, &port)) {
        return NULL;
    }
    if (impeller_atomic_load(&g_server_running)) {
        PyErr_SetString(PyExc_RuntimeError, "Impeller server is already running");
        return NULL;
    }
    if (impeller_ensure_winsock() != 0) {
        PyErr_SetString(PyExc_OSError, "WSAStartup failed");
        return NULL;
    }

    impeller_ignore_sigpipe();
    handle_table_init();

    impeller_sock_t fd = socket(AF_INET, SOCK_STREAM, 0);
    if (!impeller_sock_valid(fd)) {
        set_socket_os_error("socket");
        return NULL;
    }
    int opt = 1;
#ifdef _WIN32
    setsockopt(fd, SOL_SOCKET, SO_REUSEADDR, (const char *)&opt, sizeof(opt));
#else
    setsockopt(fd, SOL_SOCKET, SO_REUSEADDR, &opt, sizeof(opt));
#endif

    struct sockaddr_in addr;
    memset(&addr, 0, sizeof(addr));
    addr.sin_family = AF_INET;
    addr.sin_port = htons((uint16_t)port);
    if (inet_pton(AF_INET, host, &addr.sin_addr) != 1) {
        impeller_close_sock(fd);
        PyErr_SetString(PyExc_ValueError, "invalid IPv4 host address");
        return NULL;
    }

    if (bind(fd, (struct sockaddr *)&addr, sizeof(addr)) != 0) {
        impeller_close_sock(fd);
        set_socket_os_error("bind");
        return NULL;
    }
    if (listen(fd, 16) != 0) {
        impeller_close_sock(fd);
        set_socket_os_error("listen");
        return NULL;
    }

    struct sockaddr_in bound;
    socklen_t blen = sizeof(bound);
    int actual_port = port;
    if (getsockname(fd, (struct sockaddr *)&bound, &blen) == 0) {
        actual_port = ntohs(bound.sin_port);
    }

    g_listen_fd = fd;
    strncpy(g_server_mode, "tcp", sizeof(g_server_mode) - 1);
    snprintf(g_server_addr, sizeof(g_server_addr), "%s:%d", host, actual_port);
    g_unix_path[0] = '\0';
    impeller_atomic_store(&g_server_stop, 0);
    impeller_atomic_store(&g_server_running, 1);

    if (impeller_thread_create(&g_server_thread, server_thread_fn, NULL) != 0) {
        impeller_close_sock(fd);
        g_listen_fd = IMPELLER_INVALID_SOCK;
        impeller_atomic_store(&g_server_running, 0);
        PyErr_SetString(PyExc_RuntimeError, "failed to spawn server thread");
        return NULL;
    }

    return PyLong_FromLong(actual_port);
}

static PyObject *py_stop_server(PyObject *self, PyObject *args) {
    (void)self;
    (void)args;
    if (!impeller_atomic_load(&g_server_running)) {
        Py_RETURN_NONE;
    }
    impeller_atomic_store(&g_server_stop, 1);
    Py_BEGIN_ALLOW_THREADS
    impeller_thread_join(g_server_thread);
    Py_END_ALLOW_THREADS
#ifdef _WIN32
    g_server_thread = NULL;
#endif

    if (impeller_sock_valid(g_listen_fd)) {
        impeller_close_sock(g_listen_fd);
        g_listen_fd = IMPELLER_INVALID_SOCK;
    }
#ifndef _WIN32
    if (g_unix_path[0] != '\0') {
        unlink(g_unix_path);
        g_unix_path[0] = '\0';
    }
#else
    g_unix_path[0] = '\0';
#endif
    strncpy(g_server_mode, "stopped", sizeof(g_server_mode) - 1);
    g_server_addr[0] = '\0';
    impeller_atomic_store(&g_server_running, 0);

    impeller_mutex_lock(&g_queue_mu);
    PendingReq *cur = g_queue_head;
    while (cur != NULL) {
        PendingReq *next = cur->next;
        free(cur->payload);
        free(cur);
        cur = next;
    }
    g_queue_head = NULL;
    g_queue_tail = NULL;
    impeller_atomic_store(&g_has_pending, 0);
    impeller_mutex_unlock(&g_queue_mu);

    Py_RETURN_NONE;
}

static PyObject *py_poll(PyObject *self, PyObject *args) {
    (void)self;
    int max_requests = 64;
    if (!PyArg_ParseTuple(args, "|i", &max_requests)) {
        return NULL;
    }
    if (!impeller_atomic_load(&g_has_pending)) {
        return PyLong_FromLong(0);
    }

    int processed = 0;
    while (processed < max_requests) {
        impeller_mutex_lock(&g_queue_mu);
        PendingReq *req = g_queue_head;
        if (req != NULL) {
            g_queue_head = req->next;
            if (g_queue_head == NULL) {
                g_queue_tail = NULL;
                impeller_atomic_store(&g_has_pending, 0);
            }
        } else {
            impeller_atomic_store(&g_has_pending, 0);
        }
        impeller_mutex_unlock(&g_queue_mu);

        if (req == NULL) {
            break;
        }

        if (req->is_disconnect) {
            handle_release_client(req->client_id);
            free(req);
            continue;
        }

        g_current_client_id = req->client_id;
        ei_x_buff reply;
        int shutdown_req = dispatch_request(req->payload, req->payload_len, &reply);
        g_current_client_id = 0;
        free(req->payload);

        write_frame(req->client_fd, reply.buff, (uint32_t)reply.index);
        ei_x_free(&reply);
        free(req);
        processed++;

        if (shutdown_req) {
            return PyLong_FromLong(-1);
        }
    }

    return PyLong_FromLong(processed);
}

static PyObject *py_bump_generation(PyObject *self, PyObject *args) {
    (void)self;
    (void)args;
    uint64_t new_gen = handle_bump_generation();
    return PyLong_FromUnsignedLongLong(new_gen);
}

static PyObject *py_enable_sandbox(PyObject *self, PyObject *args) {
    (void)self;
    const char *workspace_dir = NULL;
    PyObject *allowed_seq = NULL;
    if (!PyArg_ParseTuple(args, "|zO", &workspace_dir, &allowed_seq)) {
        return NULL;
    }
    if (g_sandbox.enabled) {
        PyErr_SetString(PyExc_RuntimeError, "Impeller sandbox is already enabled and immutable");
        return NULL;
    }

    if (workspace_dir != NULL && workspace_dir[0] != '\0') {
        char resolved[PATH_MAX];
#ifdef _WIN32
        if (impeller_realpath_win(workspace_dir, resolved, sizeof(resolved)) != 0) {
            PyErr_Format(PyExc_OSError, "cannot resolve workspace directory: %s", workspace_dir);
            return NULL;
        }
#else
        if (realpath(workspace_dir, resolved) == NULL) {
            PyErr_SetFromErrnoWithFilename(PyExc_OSError, workspace_dir);
            return NULL;
        }
#endif
        strncpy(g_sandbox.workspace_dir, resolved, sizeof(g_sandbox.workspace_dir) - 1);
        g_sandbox.workspace_dir[sizeof(g_sandbox.workspace_dir) - 1] = '\0';
    } else {
        g_sandbox.workspace_dir[0] = '\0';
    }

    if (allowed_seq != NULL && allowed_seq != Py_None) {
        PyObject *fast = PySequence_List(allowed_seq);
        if (!fast) {
            return NULL;
        }
        Py_ssize_t n = PyList_Size(fast);
        g_sandbox.allowed_modules = (char **)calloc((size_t)(n > 0 ? n : 1), sizeof(char *));
        if (!g_sandbox.allowed_modules) {
            Py_DECREF(fast);
            PyErr_NoMemory();
            return NULL;
        }
        size_t count = 0;
        for (Py_ssize_t i = 0; i < n; i++) {
            PyObject *item = PyList_GetItem(fast, i);
            if (PyUnicode_Check(item)) {
                Py_ssize_t len = 0;
                const char *s = PyUnicode_AsUTF8AndSize(item, &len);
                if (s != NULL) {
                    char *copy = (char *)malloc((size_t)len + 1);
                    if (copy) {
                        memcpy(copy, s, (size_t)len);
                        copy[len] = '\0';
                        g_sandbox.allowed_modules[count++] = copy;
                    }
                }
            }
        }
        g_sandbox.allowed_module_count = count;
        Py_DECREF(fast);
    } else {
        static const char *defaults[] = {"bpy", "bmesh", "mathutils", "math"};
        size_t count = sizeof(defaults) / sizeof(defaults[0]);
        g_sandbox.allowed_modules = (char **)calloc(count, sizeof(char *));
        for (size_t i = 0; i < count; i++) {
            size_t len = strlen(defaults[i]);
            char *copy = (char *)malloc(len + 1);
            memcpy(copy, defaults[i], len + 1);
            g_sandbox.allowed_modules[i] = copy;
        }
        g_sandbox.allowed_module_count = count;
    }

    g_sandbox.enabled = 1;
    Py_RETURN_NONE;
}

static PyObject *py_status(PyObject *self, PyObject *args) {
    (void)self;
    (void)args;
    PyObject *d = PyDict_New();
    if (!d) return NULL;

    PyObject *running = PyBool_FromLong(impeller_atomic_load(&g_server_running));
    PyObject *mode = PyUnicode_FromString(g_server_mode);
    PyObject *addr = PyUnicode_FromString(g_server_addr);
    PyObject *clients = PyLong_FromLong(impeller_atomic_load(&g_client_count));
    PyObject *gen = PyLong_FromUnsignedLongLong(g_state.generation);
    PyObject *handles = PyLong_FromUnsignedLongLong((unsigned long long)g_state.active_count);
    PyObject *served = PyLong_FromUnsignedLongLong(g_state.requests_served);

    PyDict_SetItemString(d, "running", running);
    PyDict_SetItemString(d, "mode", mode);
    PyDict_SetItemString(d, "address", addr);
    PyDict_SetItemString(d, "clients", clients);
    PyDict_SetItemString(d, "generation", gen);
    PyDict_SetItemString(d, "active_handles", handles);
    PyDict_SetItemString(d, "requests_served", served);

    Py_DECREF(running);
    Py_DECREF(mode);
    Py_DECREF(addr);
    Py_DECREF(clients);
    Py_DECREF(gen);
    Py_DECREF(handles);
    Py_DECREF(served);
    return d;
}

static PyMethodDef ImpellerMethods[] = {
    {"run_headless", py_run_headless, METH_VARARGS, "Connect to an Elixir Unix domain socket and serve C-API ETF calls."},
    {"run_headless_tcp", py_run_headless_tcp, METH_VARARGS, "Connect to an Elixir TCP loopback socket and serve C-API ETF calls."},
    {"start_server_unix", py_start_server_unix, METH_VARARGS, "Start a live-mode Unix domain socket server."},
    {"start_server_tcp", py_start_server_tcp, METH_VARARGS, "Start a live-mode TCP server and return the bound port."},
    {"stop_server", py_stop_server, METH_NOARGS, "Stop the live-mode server."},
    {"poll", py_poll, METH_VARARGS, "Process queued live-mode requests on Blender's main thread."},
    {"bump_generation", py_bump_generation, METH_NOARGS, "Invalidate non-pinned handles and increment the scene generation."},
    {"enable_sandbox", py_enable_sandbox, METH_VARARGS, "Irreversibly enable C-level sandbox with optional workspace directory jail and allowed modules."},
    {"status", py_status, METH_NOARGS, "Return bridge status dictionary."},
    {NULL, NULL, 0, NULL}
};

static struct PyModuleDef impeller_module = {
    PyModuleDef_HEAD_INIT,
    "_impeller_bridge",
    "CPython Stable ABI C-API bridge speaking Erlang External Term Format for Impeller.",
    -1,
    ImpellerMethods,
    NULL,
    NULL,
    NULL,
    NULL
};

PyMODINIT_FUNC PyInit__impeller_bridge(void) {
    impeller_mutexes_init();
    impeller_ensure_winsock();
    ei_init();
    handle_table_init();
    return PyModule_Create(&impeller_module);
}
