#!/bin/sh
# Assembles the bx-tui module folder (what `./gradlew shadowJar` puts in build/module) WITHOUT Gradle.
# Usage: assemble-module.sh <repo-root> <out-dir> [<prebuilt-module-jar>]
# The Java part is taken from a prebuilt jar because the Java sources did not change (spike shortcut).
set -eu
REPO="$1"; OUT="$2"; JAR="${3:-/home/user/bx-tui/build/libs/bx-tui-1.0.0-snapshot.jar}"
VER="1.0.0-snapshot"
rm -rf "$OUT"; mkdir -p "$OUT/libs"
cp "$JAR" "$OUT/libs/"
( cd "$REPO/src/main/bx" && find . \( -name '*.bx' -o -name '*.bxm' -o -name '*.bxs' -o -path './cli/bundle/*' \) -type f | while read -r f; do
	mkdir -p "$OUT/$(dirname "$f")"; sed -e "s/@build.version@/$VER/g" -e "s/+@build.number@//g" "$f" > "$OUT/$f"; done )
sed -e "s/@build.version@/$VER/g" -e "s/+@build.number@//g" "$REPO/box.json" > "$OUT/box.json"
cp -r "$REPO/completions" "$OUT/completions"
