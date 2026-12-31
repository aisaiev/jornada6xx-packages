#!/bin/sh -e
# Doom for the HP Jornada 680/690: ./build.sh -> ../../sh3/doom_*.ipk
# Needs the toolchain of https://github.com/aisaiev/jornada6xx-linux in PATH (build/toolchain/bin)
cd "$(dirname "$0")"; HERE=$PWD
W=$(mktemp -d); trap 'rm -rf "$W"' EXIT
tar xf fbDOOM-*.tar.xz -C "$W" --strip-components=1
patch -s -p1 -d "$W" < jornada.patch
make -s -C "$W/fbdoom" -j"$(nproc)" NOSDL=1 CROSS_COMPILE=sh3-linux-musl- LDFLAGS="-Wl,--gc-sections -s" \
	CFLAGS="-m3 -O2 -fomit-frame-pointer -flto -std=gnu11 -fcommon -w -DNORMALUNIX -DLINUX" > "$W/log" 2>&1 || { tail "$W/log"; exit 1; }
install -D -m 755 "$W/fbdoom/fbdoom" "$W/p/root/usr/bin/doom"
install -D -m 644 COPYING "$W/p/root/usr/share/licenses/doom/COPYING"
cp control "$W/p/"
"$HERE/../../tools/mkipk.sh" "$W/p" "$HERE/../../sh3"
