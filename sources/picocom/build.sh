#!/bin/sh -e
# picocom for the HP Jornada 680/690: ./build.sh -> ../../sh3/picocom_*.ipk
# Needs the toolchain of https://github.com/aisaiev/jornada6xx-linux in PATH (build/toolchain/bin)
# The source is https://gitlab.com/wsakernel/picocom/-/archive/2024-07/picocom-2024-07.tar.gz
cd "$(dirname "$0")"; HERE=$PWD
W=$(mktemp -d); trap 'rm -rf "$W"' EXIT
tar xf picocom-*.tar.gz -C "$W" --strip-components=1
make -s -C "$W" CC=sh3-linux-musl-gcc CFLAGS="-Os -m3 -ffunction-sections -fdata-sections" LDFLAGS="-s -Wl,--gc-sections" \
	picocom > "$W/log" 2>&1 || { tail "$W/log"; exit 1; }
install -D -m 755 "$W/picocom" "$W/p/root/usr/bin/picocom"
install -D -m 644 "$W/LICENSE.txt" "$W/p/root/usr/share/licenses/picocom/COPYING"
cp control "$W/p/"
"$HERE/../../tools/mkipk.sh" "$W/p" "$HERE/../../sh3"
