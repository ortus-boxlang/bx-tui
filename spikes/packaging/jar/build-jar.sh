#!/bin/sh
# Spike C: repacks the BoxLang core jar, a small launcher class and a `bundle/` folder (the bx-tui module and the app) into one jar.
# Usage: build-jar.sh <boxlang.jar> <module-dir> <app-dir> <out.jar>
set -eu
BX="$1"; MOD="$2"; APP="$3"; OUT="$4"; HERE="$(cd "$(dirname "$0")" && pwd)"
W="$(mktemp -d)"; trap 'rm -rf "$W"' EXIT
mkdir "$W/t"; ( cd "$W/t" && unzip -q "$BX" -x 'META-INF/*.SF' 'META-INF/*.RSA' 'META-INF/*.DSA' )
javac -d "$W/t" -cp "$BX" "$HERE/Main.java"
mkdir -p "$W/t/bundle/home/modules" "$W/t/bundle/app"
cp -r "$MOD" "$W/t/bundle/home/modules/bxtui"
( cd "$APP" && tar --exclude=dist --exclude=tests --exclude=run.bxs --exclude=run-native.bxs --exclude=.bvmrc -cf - . ) | ( cd "$W/t/bundle/app" && tar -xf - )
cp "$HERE/run.bxs" "$W/t/bundle/app/run.bxs"
printf 'Manifest-Version: 1.0\nMain-Class: Main\nMulti-Release: true\n' > "$W/manifest.txt"
rm -f "$OUT"; ( cd "$W/t" && jar --create --file "$OUT" --manifest "$W/manifest.txt" . )
