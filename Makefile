.PHONY: all clean

# PHONY TARGETS:

all: vita-mini-srs.vpk

clean:
	rm -rf build
	rm -r vita-mini-srs.vpk

# ALL THE OTHER REGULAR TARGETS:

build:
	mkdir -p build

build/eboot.bin:
	wget -O build/eboot.bin https://github.com/Rinnegatamante/lpp-vita/releases/download/Nightly/eboot_unsafe.bin

vita-mini-srs.vpk: build build/eboot.bin
	cd build zip -r ../vita-mini-srs.vpk build/*
