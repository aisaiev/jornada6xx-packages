#!/bin/bash -e
# links for the HP Jornada 680/690: ./build.sh -> ../../sh3/links_*.ipk
# Needs jornada6xx-linux built: its toolchain (build/toolchain/bin) in PATH, with zlib and gpm in it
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
get https://ftp.openbsd.org/pub/OpenBSD/LibreSSL/libressl-4.3.5.tar.gz 62d34978f5f78dbc639e3a8ebd9c9caac45f0965e03c6fb32896845c5e67dfb7
get https://download.sourceforge.net/libpng/libpng-1.6.59.tar.xz d80dd2a38a37f803cb9b6ac7b14bd6e74ddc3b654780a8380bdf93523fdb4389
get https://www.ijg.org/files/jpegsrc.v9f.tar.gz 04705c110cb2469caa79fb71fba3d7bf834914706e9641a4589485c1f832565b
tar xf links-2.30.tar.bz2 -C "$W"; patch -s -p1 -d "$W/links-2.30" < jornada.patch

I=$W/inst; J=-j$(nproc); mkdir -p "$I"/{include,lib} "$W/arch"
export CC=$T-gcc CFLAGS="-Os -m3 -std=gnu17 -ffunction-sections -fdata-sections"
run() { "$@" >> "$W/log" 2>&1 || { tail -20 "$W/log"; exit 1; }; }
# static zlib: the system has none for programs
cp "$Y/lib/libz.a" "$I/lib/"

cd "$W/libressl-4.3.5"
cp "$HERE/crypto_arch.h" "$W/arch/crypto_arch.h"; cp "$HERE/crypto_arch.h" "$W/arch/bn_arch.h"
run ./configure --host=$T --prefix=/usr --disable-shared --disable-asm --disable-tests --with-openssldir=/etc/ssl CPPFLAGS="-I$W/arch"
run make $J -C crypto; run make $J -C ssl
cp -r include/openssl "$I/include/"; cp crypto/.libs/libcrypto.a ssl/.libs/libssl.a "$I/lib/"

export CPPFLAGS="-I$I/include -I$Y/include" LDFLAGS="-L$I/lib -L$Y/lib -Wl,-rpath-link,$Y/lib"
cd "$W/libpng-1.6.59"
run ./configure --host=$T --prefix="$I" --disable-shared --disable-tools
run make $J libpng16.la
run make install-libLTLIBRARIES install-pkgincludeHEADERS install-nodist_pkgincludeHEADERS install-header-links install-library-links
cd "$W/jpeg-9f"
run ./configure --host=$T --prefix="$I" --disable-shared
run make $J libjpeg.la
run make install-libLTLIBRARIES install-includeHEADERS install-data-local

cd "$W/links-2.30"
export CFLAGS="$CFLAGS $CPPFLAGS" LDFLAGS="$LDFLAGS -Wl,--gc-sections" LIBS="-lz -lm"
run ./configure --host=$T --prefix=/usr --with-ssl --disable-ssl-pkgconfig --disable-png-pkgconfig --enable-graphics --with-fb \
	--without-{libevent,brotli,zstd,bzip2,lzma,lzip,openmp,x,svgalib,directfb,freetype,libtiff,librsvg,libwebp,libavif}
run make $J
for f in 'SSL support:.*OPENSSL' 'GPM support:.*YES' 'Graphics drivers:.*FB' 'Image formats:.*PNG.*JPEG'; do
	grep -q "$f" "$W/log" || { echo "links was built without: $f"; exit 1; }
done

P=$W/p/root; mkdir -p "$P"/usr/{bin,libexec,share/licenses/links}
$T-strip -o "$P/usr/libexec/links" links
install -m 755 "$HERE/links.sh" "$P/usr/bin/links"
{
	cat COPYING
	for f in libressl-4.3.5/COPYING libpng-1.6.59/LICENSE jpeg-9f/README; do printf '\n\n===== %s =====\n\n' "$f"; cat "$W/$f"; done
	printf '\n\n===== zlib =====\n\n'; sed -n '/Copyright (C)/,/madler@alumni/p' "$Y/include/zlib.h" | head -24
} > "$P/usr/share/licenses/links/COPYING"
cp "$HERE/control" "$W/p/"
"$HERE/../../tools/mkipk.sh" "$W/p" "$HERE/../../sh3"
