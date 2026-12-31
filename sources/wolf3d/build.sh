#!/bin/sh -e
# Wolfenstein 3D for the HP Jornada 680/690: ./build.sh -> ../../sh3/wolf3d_*.ipk
# Needs the toolchain of https://github.com/aisaiev/jornada6xx-linux in PATH (build/toolchain/bin)
# wolf4sdl-*.tar.xz is https://github.com/KS-Presto/Wolf4SDL without the ports to other systems, the
# project files and the emulator of MAME. The game keeps the numbers of its pictures and sounds in the
# program, so every version of the data has a program of its own; the script wolf3d chooses.
cd "$(dirname "$0")"; HERE=$PWD
W=$(mktemp -d); trap 'rm -rf "$W"' EXIT
tar xf wolf4sdl-*.tar.xz -C "$W" --strip-components=1
patch -s -p1 --binary -d "$W" < jornada.patch
L=$W/p/root/usr/libexec/wolf3d; mkdir -p "$L"
engine() { # NAME DEFINES
	(cd "$W" && sh3-linux-musl-gcc -m3 -O2 -fomit-frame-pointer -flto=auto -std=gnu99 -fcommon -w -Ijornada -I. \
		-DVERSIONALREADYCHOSEN -DCARMACIZED $2 id_*.c signon.c wl_*.c jornada/*.c -o "$L/$1" -Wl,--gc-sections -s -lm)
}
engine wl1 -DUPLOAD & a=$!
engine wl6-1.1 -DAPOGEE_1_1 & b=$!
engine wl6-1.4 -DGOODTIMES & c=$!
engine wl6-1.4a "" & d=$!
wait $a; wait $b; wait $c; wait $d
install -D -m 755 wolf3d "$W/p/root/usr/bin/wolf3d"
install -D -m 644 COPYING "$W/p/root/usr/share/licenses/wolf3d/COPYING"
cp control "$W/p/"
"$HERE/../../tools/mkipk.sh" "$W/p" "$HERE/../../sh3"
