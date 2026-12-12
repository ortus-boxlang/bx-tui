#!/bin/bash
#
# build-native: build one native binary of a bx-tui app with MatchBox. See docs/guides/native-binaries.md.
#
#   bin/build-native.sh examples.bxtop              writes build/native/bxtop
#   bin/build-native.sh examples.bxtop out/bxtop     writes out/bxtop
#
# The first argument is the dotted path of the app. The app folder needs a run-native.bxs, the entry of the binary (see
# examples/bxtop/run-native.bxs). The script
#   1. copies the module to a folder named bxtui (MatchBox names a module after its folder),
#   2. bakes the app: compiled views, theme files as resources, Baked.bx (bin/bxtui-bake.bxs),
#   3. runs matchbox --target native with the module and the resources of the app.
# Run it from the root of the repository. MATCHBOX=/path/to/matchbox picks the MatchBox binary (default: matchbox on the PATH).
# The binary needs MatchBox with the resource functions and packed templates (matchbox 1.0.0 built from develop after PR #316).
# MATCHBOX_FLAGS adds flags to the build, such as --strip-source.

set -eu
cd "$( dirname "${BASH_SOURCE[0]}" )/.."
ROOT="$( pwd )"
MATCHBOX="${MATCHBOX:-$( command -v matchbox || true )}"
APP="${1:-}"
if [ -z "$APP" ] || [ -z "$MATCHBOX" ]; then
	echo "usage: MATCHBOX=/path/to/matchbox bin/build-native.sh APP [OUTPUT]   (APP is a dotted path such as examples.bxtop)" >&2
	exit 2
fi
FOLDER="${APP//.//}"
OUT="${2:-build/native/$( basename "$FOLDER" )}"
if [ ! -f "$FOLDER/run-native.bxs" ]; then
	echo "$FOLDER/run-native.bxs is missing: it is the entry script of the binary." >&2
	exit 2
fi

STAGE="$( mktemp -d )"
trap 'rm -rf "$STAGE"' EXIT
mkdir -p "$STAGE/bxtui" "$( dirname "$OUT" )"
cp -R src/main/bx/. "$STAGE/bxtui/"

echo "== bake $APP"
"$MATCHBOX" --module "$STAGE/bxtui" bin/bxtui-bake.bxs "$APP"

echo "== build $OUT"
# shellcheck disable=SC2086
"$MATCHBOX" --target native --module "$STAGE/bxtui" --resources "$FOLDER/baked/resources" ${MATCHBOX_FLAGS:-} --output "$OUT" "$FOLDER/run-native.bxs"
echo "built $OUT"
