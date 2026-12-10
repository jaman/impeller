UNAME_S := $(shell uname -s)
PRIV_DIR := $(if $(MIX_APP_PATH),$(MIX_APP_PATH)/priv,priv)
SRC := c_src/impeller_bridge.c

IS_CROSS_WINDOWS := $(if $(or $(filter windows,$(TARGET_OS)),$(findstring -windows,$(CC))),1,)
IS_CROSS_LINUX := $(if $(or $(filter linux,$(TARGET_OS)),$(findstring -linux,$(CC))),1,)

ifeq ($(IS_CROSS_WINDOWS),1)
	TARGET := $(PRIV_DIR)/_impeller_bridge.pyd
else
	TARGET := $(PRIV_DIR)/_impeller_bridge.abi3.so
endif

ifdef ERL_INTERFACE_INCLUDE_DIR
	EI_INC := $(ERL_INTERFACE_INCLUDE_DIR)
else
	EI_DIR := $(shell erl -noshell -eval 'io:format("~s", [code:lib_dir(erl_interface)]), halt().')
	EI_INC := $(EI_DIR)/include
endif

ifdef ERL_INTERFACE_LIB_DIR
	EI_LIB := $(firstword $(wildcard $(ERL_INTERFACE_LIB_DIR)/libei.a $(ERL_INTERFACE_LIB_DIR)/ei_md.lib $(ERL_INTERFACE_LIB_DIR)/ei.lib))
else
	EI_DIR ?= $(shell erl -noshell -eval 'io:format("~s", [code:lib_dir(erl_interface)]), halt().')
	EI_LIB := $(EI_DIR)/lib/libei.a
endif

ifndef IMPELLER_PYTHON_INCLUDE
IMPELLER_PYTHON_INCLUDE := $(shell \
	for py in python3.13 python3.12 python3.11 python3.14 python3; do \
		if command -v $$py >/dev/null 2>&1; then \
			inc=$$($$py -c 'import sysconfig, os; p = sysconfig.get_path("include"); print(p if p and os.path.exists(os.path.join(p, "Python.h")) else "")' 2>/dev/null); \
			if [ -n "$$inc" ]; then echo "$$inc"; break; fi; \
		fi; \
	done)
endif

CFLAGS := -O2 -Wall -Wextra -Werror -std=c11 \
	-DPy_LIMITED_API=0x030B0000 \
	-I"$(IMPELLER_PYTHON_INCLUDE)" \
	-I"$(EI_INC)"

ifeq ($(IS_CROSS_WINDOWS),1)
	EFFECTIVE_CC := $(filter-out -Wl% -dynamic,$(CC))
	CFLAGS += -Wno-unused-command-line-argument -include c_src/win_cross/pyconfig.h
	PY_IMPLIB := $(PRIV_DIR)/libpython3_abi3.a
	LDFLAGS := -shared -lws2_32
else ifeq ($(IS_CROSS_LINUX),1)
	EFFECTIVE_CC := $(CC)
	CFLAGS += -fPIC -Wno-unused-command-line-argument
	LDFLAGS := -shared -lpthread
else ifeq ($(UNAME_S),Darwin)
	EFFECTIVE_CC := $(CC)
	CFLAGS += -fPIC
	LDFLAGS := -bundle -undefined dynamic_lookup -lpthread
else
	EFFECTIVE_CC := $(CC)
	CFLAGS += -fPIC
	LDFLAGS := -shared -lpthread
endif

all: $(TARGET)

$(PRIV_DIR):
	mkdir -p $(PRIV_DIR)

ifeq ($(IS_CROSS_WINDOWS),1)
$(TARGET): $(SRC) c_src/win_cross/pyconfig.h c_src/win_cross/python3_abi3.def c_src/win_cross/msvc_compat.c | $(PRIV_DIR)
	@if [ -z "$(IMPELLER_PYTHON_INCLUDE)" ]; then \
		echo "Error: Could not find Python.h (Python 3.11+ headers required). Set IMPELLER_PYTHON_INCLUDE." >&2; \
		exit 1; \
	fi
	mkdir -p "$(PRIV_DIR)/win_stubs"
	zig ar rcs "$(PRIV_DIR)/win_stubs/libMSVCRT.a"
	zig ar rcs "$(PRIV_DIR)/win_stubs/libOLDNAMES.a"
	zig ar rcs "$(PRIV_DIR)/win_stubs/libuuid.a"
	zig dlltool -m i386:x86-64 -D python3.dll -d c_src/win_cross/python3_abi3.def -l "$(PY_IMPLIB)"
	$(EFFECTIVE_CC) $(CFLAGS) -L"$(PRIV_DIR)/win_stubs" -o $@.tmp $(SRC) c_src/win_cross/msvc_compat.c "$(EI_LIB)" "$(PY_IMPLIB)" $(LDFLAGS)
	mv -f $@.tmp $@
	rm -rf "$(PY_IMPLIB)" "$(PRIV_DIR)/win_stubs"
else
$(TARGET): $(SRC) | $(PRIV_DIR)
	@if [ -z "$(IMPELLER_PYTHON_INCLUDE)" ]; then \
		echo "Error: Could not find Python.h (Python 3.11+ headers required). Set IMPELLER_PYTHON_INCLUDE." >&2; \
		exit 1; \
	fi
	$(EFFECTIVE_CC) $(CFLAGS) -o $@.tmp $(SRC) "$(EI_LIB)" $(LDFLAGS)
	mv -f $@.tmp $@
endif

clean:
	rm -f $(TARGET) $(PRIV_DIR)/*.tmp $(PRIV_DIR)/libpython3_abi3.a priv/_impeller_bridge.abi3.so priv/_impeller_bridge.pyd priv/*.tmp

.PHONY: all clean
