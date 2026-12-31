#!/bin/bash -e
# tmux for the HP Jornada 680/690: ./build.sh -> ../../sh3/tmux_*.ipk
# Needs jornada6xx-linux built: its toolchain (build/toolchain/bin) in PATH, with ncurses in it
cd "$(dirname "$0")"; HERE=$PWD
T=sh3-linux-musl; Y=$(dirname "$(dirname "$(command -v $T-gcc)")")/$T/usr
DL=${DL:-$HERE/../../dl}; mkdir -p "$DL"
W=$(mktemp -d); trap 'rm -rf "$W"' EXIT
get() { # URL SHA256
	local f=$DL/${1##*/}
	[ -f "$f" ] || curl -fsSL -o "$f" "$1"
	echo "$2  $f" | sha256sum -c --quiet
	tar xf "$f" -C "$W"
}
get https://github.com/libevent/libevent/releases/download/release-2.1.13-stable/libevent-2.1.13-stable.tar.gz f7e9383b8c0baa81b687e5b5eecc01beefaf1b19b64151d95ed61647fe7a315c
get https://github.com/tmux/tmux/releases/download/3.8b/tmux-3.8b.tar.gz 689bbbcd98b9c70fdca7b40227548ee4d55bf158899a29e9002bdbe011e10e88

I=$W/inst; J=-j$(nproc)
export CC=$T-gcc CFLAGS="-Os -m3 -std=gnu17 -ffunction-sections -fdata-sections" PKG_CONFIG=false
run() { "$@" >> "$W/log" 2>&1 || { tail -20 "$W/log"; exit 1; }; }

cd "$W/libevent-2.1.13-stable"
run ./configure --host=$T --prefix="$I" --disable-shared --disable-openssl --disable-samples --disable-libevent-regress --disable-thread-support
run make include/event2/event-config.h
run make $J libevent_core.la
run make $J install-libLTLIBRARIES install-includeHEADERS install-data

cd "$W/tmux-3.8b"; patch -s -p1 < "$HERE/jornada.patch"
run ./configure --host=$T --prefix=/usr --sysconfdir=/etc --disable-utf8proc --disable-systemd \
	CPPFLAGS="-I$I/include -I$Y/include" LDFLAGS="-L$I/lib -L$Y/lib -Wl,-rpath-link,$Y/lib -Wl,--gc-sections" \
	LIBEVENT_CORE_CFLAGS="-I$I/include" LIBEVENT_CORE_LIBS="-levent_core" LIBNCURSES_CFLAGS=" " LIBNCURSES_LIBS="-lncursesw" \
	LIBNCURSESW_CFLAGS=" " LIBNCURSESW_LIBS="-lncursesw" LIBTINFO_CFLAGS=" " LIBTINFO_LIBS="-lncursesw"
run make $J

P=$W/p/root; mkdir -p "$P"/{etc,usr/bin,usr/share/licenses/tmux}
$T-strip -o "$P/usr/bin/tmux" tmux
install -m 644 "$HERE/tmux.conf" "$P/etc/tmux.conf"
{ cat COPYING; printf '\n\n===== libevent =====\n\n'; cat "$W/libevent-2.1.13-stable/LICENSE"; } > "$P/usr/share/licenses/tmux/COPYING"
cp "$HERE/control" "$HERE/conffiles" "$W/p/"
"$HERE/../../tools/mkipk.sh" "$W/p" "$HERE/../../sh3"
