#!/bin/sh -e
# The signed index of the packages in a folder: ./mkindex.sh DIR SECRET.pem
K=$(realpath "$2"); cd "$1"; rm -f Packages Packages.gz Packages.sig
for p in *.ipk; do
	ar p "$p" control.tar.gz | tar xzO ./control
	echo "Filename: $p"; echo "Size: $(stat -c %s "$p")"; echo "SHA256sum: $(sha256sum "$p" | cut -d' ' -f1)"; echo
done > Packages
gzip -9nk Packages; openssl dgst -sha256 -sign "$K" -out Packages.sig Packages
