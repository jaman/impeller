UNAME_S := $(shell uname -s)
PRIV_DIR := $(if $(MIX_APP_PATH),$(MIX_APP_PATH)/priv,priv)
TARGET := $(PRIV_DIR)/_impeller_bridge.abi3.so
SRC := c_src/impeller_bridge.c

EI_DIR := $(shell erl -noshell -eval 'io:format("~s", [code:lib_dir(erl_interface)]), halt().')
EI_INC := $(EI_DIR)/include
EI_LIB := $(EI_DIR)/lib/libei.a

ifndef IMPELLER_PYTHON_INCLUDE
IMPELLER_PYTHON_INCLUDE := $(shell \
	for py in python3.13 python3.12 python3.11 python3.14 python3; do \
		if command -v $$py >/dev/null 2>&1; then \
			inc=$$($$py -c 'import sysconfig, os; p = sysconfig.get_path("include"); print(p if p and os.path.exists(os.path.join(p, "Python.h")) else "")' 2>/dev/null); \
			if [ -n "$$inc" ]; then echo "$$inc"; break; fi; \
		fi; \
	done)
endif

CFLAGS := -O2 -Wall -Wextra -Werror -fPIC -std=c11 \
	-DPy_LIMITED_API=0x030B0000 \
	-I"$(IMPELLER_PYTHON_INCLUDE)" \
	-I"$(EI_INC)"

ifeq ($(UNAME_S),Darwin)
	LDFLAGS := -bundle -undefined dynamic_lookup -lpthread
else
	LDFLAGS := -shared -lpthread
endif

all: $(TARGET)

$(PRIV_DIR):
	mkdir -p $(PRIV_DIR)

$(TARGET): $(SRC) | $(PRIV_DIR)
	@if [ -z "$(IMPELLER_PYTHON_INCLUDE)" ]; then \
		echo "Error: Could not find Python.h (Python 3.11+ headers required). Set IMPELLER_PYTHON_INCLUDE." >&2; \
		exit 1; \
	fi
	$(CC) $(CFLAGS) -o $@.tmp $(SRC) "$(EI_LIB)" $(LDFLAGS)
	mv -f $@.tmp $@

clean:
	rm -f $(TARGET) $(PRIV_DIR)/*.tmp priv/_impeller_bridge.abi3.so priv/*.tmp

.PHONY: all clean
