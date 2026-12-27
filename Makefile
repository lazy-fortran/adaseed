# Fetches fortseed at a fixed commit and uses its rules. Until Ad1 exists, GNAT builds Ad2 first.
#   make -j4 test                 ARCH=riscv64 or ARCH=aarch64 for another processor, with qemu-user
FORTSEED_COMMIT := 26e8f61a768097996fe94612adc010698dc2f32d
FORTSEED ?= build/fortseed
STAGE := ad2
SOURCES := ad2.adb
SUFFIX := adb
include $(FORTSEED)/stage.mk

build/fortseed/stage.mk:
	@mkdir -p build/fortseed
	git -C build/fortseed init -q
	git -C build/fortseed fetch -q --depth 1 https://github.com/lazy-fortran/fortseed $(FORTSEED_COMMIT)
	git -C build/fortseed -c advice.detachedHead=false checkout -q FETCH_HEAD

build/host: ad2.adb host.adb host.ads
	@mkdir -p build/objects
	gnatmake -q -O2 -gnat2022 -D build/objects -o $@ ad2.adb
