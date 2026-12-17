#!/bin/bash
#
# Records the examples: plays the tour of each one (examples/NAME/tour.txt) into docs/assets/recordings/NAME.cast with
# bin/bxtui-record-examples.bxs, then turns each cast into NAME.gif with bin/cast2gif.py (and the MP4s with ffmpeg).
#
#   bin/record-examples.sh all              every example
#   bin/record-examples.sh counter chat     two examples
#   bin/record-examples.sh gif counter      only the GIF of an existing cast (no BoxLang needed)
#   bin/record-examples.sh mp4 counter      only the MP4 of an existing cast (needs ffmpeg)
#
# Needs: ffmpeg for the MP4s, the module in build/module (see src/test/run.sh), boxlang on the PATH (the casts), python3 with Pillow (the GIFs).
# The casts are deterministic: the same tour gives the same file, so a changed cast in git means a changed example.
# Run it from anywhere; it works in the repository root.

set -u
cd "$( dirname "${BASH_SOURCE[0]}" )/.."
ROOT="$( pwd )"
OUT="$ROOT/docs/assets/recordings"
GIFS=1
MP4S=1
CASTS=1
if [ "${1:-}" = "gif" ]; then
	CASTS=0
	MP4S=0
	shift
elif [ "${1:-}" = "mp4" ]; then
	CASTS=0
	GIFS=0
	shift
fi
NAMES=( "$@" )
if [ "${#NAMES[@]}" -eq 0 ]; then
	echo "usage: bin/record-examples.sh [gif|mp4] all|NAME..." >&2
	exit 2
fi
if [ "${NAMES[0]}" = "all" ]; then
	NAMES=( counter todo dashboard wizard terminal chat settings bxtop minesweeper )
fi
mkdir -p "$OUT"

if [ "$CASTS" = "1" ]; then
	if [ ! -d "$ROOT/build/module" ]; then
		echo "build/module is missing. Build the module first (see src/test/run.sh)." >&2
		exit 2
	fi
	# BoxLang finds the module as bxModules.bxtui through a private home that points at build/module
	HOME_DIR="$( mktemp -d )"
	trap 'rm -rf "$HOME_DIR"' EXIT
	mkdir -p "$HOME_DIR/modules"
	ln -s "$ROOT/build/module" "$HOME_DIR/modules/bxtui"
	BOXLANG_HOME="$HOME_DIR" LC_ALL=C.UTF-8 boxlang bin/bxtui-record-examples.bxs "${NAMES[@]}" --out "$OUT" || exit 1
fi

if [ "$GIFS" = "1" ]; then
	for name in "${NAMES[@]}"; do
		python3 -I bin/cast2gif.py "$OUT/$name.cast" "$OUT/$name.gif" || exit 1
	done
fi

if [ "$MP4S" = "1" ]; then
	for name in "${NAMES[@]}"; do
		python3 -I bin/cast2gif.py "$OUT/$name.cast" "$OUT/$name.mp4" || exit 1
	done
fi
