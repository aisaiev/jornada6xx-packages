#!/bin/sh -e
# Emulators of the NES and the Game Boy for the HP Jornada 680/690: ./build.sh -> ../../sh3/retrogames_*.ipk
# Needs the toolchain of https://github.com/aisaiev/jornada6xx-linux in PATH (build/toolchain/bin)
# retro-go-*.tar.xz holds the folders nofrendo and gnuboy of retro-core/components in
# https://github.com/ducalex/retro-go, without their documents and test programs
cd "$(dirname "$0")"; HERE=$PWD
W=$(mktemp -d); trap 'rm -rf "$W"' EXIT
tar xf retro-go-*.tar.xz -C "$W" --strip-components=1
patch -s -p1 --binary -d "$W" < jornada.patch
L=$W/p/root/usr/libexec/retrogames; mkdir -p "$L"
engine() { # NAME FOLDER SOURCES
	(cd "$W" && sh3-linux-musl-gcc -m3 -O2 -fomit-frame-pointer -flto=auto -std=gnu11 -fcommon -fno-strict-aliasing -w \
		-Ijornada -I"$2" jornada/jornada.c "jornada/$1.c" $3 -o "$L/$1" -Wl,--gc-sections -s -lm)
}
engine nes nofrendo 'nofrendo/*.c nofrendo/nes/*.c nofrendo/mappers/*.c' & a=$!
engine gb gnuboy 'gnuboy/*.c' & b=$!
# the shelf with the covers; zlib is in the toolchain
Z=$(dirname "$(command -v sh3-linux-musl-gcc)")/../sh3-linux-musl/usr
(cd "$W/jornada" && sh3-linux-musl-gcc -m3 -O2 -fomit-frame-pointer -std=gnu11 -w -I"$Z/include" menu.c cover.c -o "$L/menu" \
	-Wl,--gc-sections -s -L"$Z/lib" -l:libz.a)
wait $a; wait $b
install -D -m 755 retrogames "$W/p/root/usr/bin/retrogames"
install -D -m 644 COPYING "$W/p/root/usr/share/licenses/retrogames/COPYING"
install -m 644 COPYING.fonts "$W/p/root/usr/share/licenses/retrogames/"
cp control "$W/p/"
"$HERE/../../tools/mkipk.sh" "$W/p" "$HERE/../../sh3"
