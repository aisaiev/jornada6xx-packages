#!/bin/bash -e
# The root certificates of Mozilla: ./build.sh -> ../../sh3/ca-certificates_*.ipk
# cacert.pem is https://curl.se/ca/cacert.pem. One file for each certificate, named after its
# subject: reading all of them at once takes a Jornada 8 seconds.
cd "$(dirname "$0")"; HERE=$PWD
W=$(mktemp -d); trap 'rm -rf "$W"' EXIT
C=$W/p/root/etc/ssl/certs; mkdir -p "$C" "$W/p/root/usr/share/licenses/ca-certificates"
awk -v d="$W" '/BEGIN CERT/ { n++; p = 1 } p { print > sprintf("%s/%03d.pem", d, n) } /END CERT/ { p = 0 }' cacert.pem
for f in "$W"/*.pem; do
	h=$(openssl x509 -subject_hash -noout -in "$f"); i=0
	while [ -e "$C/$h.$i" ]; do i=$((i + 1)); done
	install -m 644 "$f" "$C/$h.$i"
done
[ "$(ls "$C" | wc -l)" = "$(grep -c 'BEGIN CERT' cacert.pem)" ]
cp MPL-2.0.txt "$W/p/root/usr/share/licenses/ca-certificates/COPYING"
cp control "$W/p/"
"$HERE/../../tools/mkipk.sh" "$W/p" "$HERE/../../sh3"
