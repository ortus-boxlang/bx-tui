#!/bin/sh
# Spike B: wraps a PackageApp.bx folder (linux) into a .deb: /opt/<app>/ plus a /usr/bin/<app> symlink.
# Usage: make-deb.sh <folder> <name> <version> <deb-arch: amd64|arm64> <out.deb>
set -eu
DIR="$1"; NAME="$2"; VER="$3"; ARCH="$4"; OUT="$5"
W="$(mktemp -d)"; trap 'rm -rf "$W"' EXIT
mkdir -p "$W/pkg/opt" "$W/pkg/usr/bin" "$W/pkg/DEBIAN"
cp -a "$DIR" "$W/pkg/opt/$NAME"
ln -s "/opt/$NAME/bin/$NAME" "$W/pkg/usr/bin/$NAME"
cat > "$W/pkg/DEBIAN/control" <<CTL
Package: $NAME
Version: $VER
Architecture: $ARCH
Maintainer: nobody <nobody@example.invalid>
Description: $NAME, a bx-tui terminal app with its own JRE
CTL
dpkg-deb -Zgzip --root-owner-group --build "$W/pkg" "$OUT" >/dev/null
