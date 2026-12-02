# SPDX-License-Identifier: GPL-3.0-or-later
LCC ?= lcc
OUT ?= ../../build/orbit-live-cart
ROM := $(OUT)/chromatic-orbit-demo.gbc

.PHONY: all
all: $(ROM)

$(ROM): main.c orbit_link.c orbit_link.h Makefile
	mkdir -p "$(OUT)"
	"$(LCC)" -Wm-yc -Wm-yt0x19 -Wm-yo2 -Wm-ya0 -Wm-ynORBITDEMO -o "$@" main.c orbit_link.c

.PHONY: check
check: $(OUT)/test-link
	"$(OUT)/test-link"

$(OUT)/test-link: orbit_link.c orbit_link.h test_link.c Makefile
	mkdir -p "$(OUT)"
	$(CC) -std=c11 -Wall -Wextra -Werror -DORBIT_TEST_BUS -o "$@" orbit_link.c test_link.c
