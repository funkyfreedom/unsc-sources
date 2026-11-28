#!/bin/sh
# Unpack the snapshot into the folder the build reads (default: ./sources).
set -e
HERE=$(cd "$(dirname "$0")" && pwd)
DEST=${1:-sources}
mkdir -p "$DEST/cr-unsc"
(cd "$HERE/archives" && sha256sum -c SHA256SUMS)
tar -xJf "$HERE/archives/cr-unsc_2026-08-19.tar.xz" -C "$DEST/cr-unsc"
tar -xJf "$HERE/archives/SCresolutions_8a657d0.tar.xz" -C "$DEST" && mv "$DEST/scresolutions" "$DEST/SCresolutions"
tar -xJf "$HERE/archives/bd-unsc_a7e64be.tar.xz" -C "$DEST"
echo "Sources ready in $DEST"
