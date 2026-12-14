#!/bin/bash
#
# Runs the bx-tui tests from the repository root.
#
#   src/test/run.sh            TestBox specs on BoxLang, then the parity scripts on MatchBox when it is installed
#   src/test/run.sh specs      only the TestBox specs
#   src/test/run.sh parity     only the parity scripts, on BoxLang and on MatchBox
#   src/test/run.sh tools      only the self test of bin/cast2gif.py (needs python3 with Pillow, skipped without)
#   src/test/run.sh templates  only the .bxm templates, compared with their golden screens
#   src/test/run.sh native    (needs MATCHBOX, a MatchBox with packed templates and resources) builds examples/bxtop as a native binary, moves the build inputs away and runs it from an empty folder in a pseudo-terminal
#   src/test/run.sh pty        (with MATCHBOX and MATCHBOX_TUI=1 also MatchBox with the tui feature) only the pseudo-terminal smoke test of the TamboUI engine (Linux and macOS, needs python3)
#
# Needs:
#   - the module assembled in build/module (./gradlew build -x test, or copy src/main/bx and completions/ there: the command line serves the completion scripts from the module)
#   - TestBox in ./testbox (box install)
#   - boxlang on the PATH, and optionally matchbox
#
# Overrides: MATCHBOX=/path/to/matchbox picks the MatchBox binary.

set -u
cd "$( dirname "${BASH_SOURCE[0]}" )/../.."
ROOT="$( pwd )"
MODE="${1:-all}"
MATCHBOX="${MATCHBOX:-$( command -v matchbox || true )}"
STATUS=0

if [ ! -d "$ROOT/build/module" ]; then
	echo "build/module is missing. Build the module first." >&2
	exit 2
fi

# BoxLang finds the module as bxModules.bxtui through a private home that points at build/module
HOME_DIR="$( mktemp -d )"
mkdir -p "$HOME_DIR/modules"
ln -s "$ROOT/build/module" "$HOME_DIR/modules/bxtui"
trap 'rm -rf "$HOME_DIR"' EXIT

if [ "$MODE" = "all" ] || [ "$MODE" = "specs" ]; then
	if [ ! -d "$ROOT/testbox" ]; then
		echo "testbox is missing. Run: box install" >&2
		exit 2
	fi
	echo "== TestBox specs on BoxLang"
	REPORT_DIR="$HOME_DIR/report"
	mkdir -p "$REPORT_DIR"
	BOXLANG_HOME="$HOME_DIR" boxlang "$ROOT/testbox/system/runners/BoxLangRunner.bx" \
		--directory=src/test/bx/specs --recurse=true --reporter=text --reportpath="$REPORT_DIR" || STATUS=1
	# The TestBox runner always exits with 0, so read the list of failures it writes instead
	FAILED_FILE="$REPORT_DIR/.testbox-failed.json"
	if [ ! -f "$FAILED_FILE" ]; then
		echo "TestBox did not write a result, so the specs did not run." >&2
		STATUS=1
	elif ! grep -q '"bundles":\[\]' "$FAILED_FILE" || ! grep -q '"bundleErrors":\[\]' "$FAILED_FILE"; then
		echo "TestBox reported failing specs: $( cat "$FAILED_FILE" )" >&2
		STATUS=1
	fi
fi

if [ "$MODE" = "all" ] || [ "$MODE" = "parity" ]; then
	for script in "$ROOT"/src/test/bx/parity/*.bxs; do
		echo "== parity $( basename "$script" ) on BoxLang"
		BOXLANG_HOME="$HOME_DIR" boxlang "$script" || STATUS=1
		if [ -n "$MATCHBOX" ]; then
			echo "== parity $( basename "$script" ) on MatchBox"
			"$MATCHBOX" --module "$ROOT/build/module" "$script" || STATUS=1
		fi
	done
fi

if [ "$MODE" = "all" ] || [ "$MODE" = "templates" ]; then
	# Each template prints a screen. The same golden file must match on every runtime.
	for template in "$ROOT"/src/test/bx/templates/*.bxm; do
		name="$( basename "$template" .bxm )"
		golden="$ROOT/src/test/resources/golden/$name.txt"
		echo "== template $name.bxm on BoxLang"
		BOXLANG_HOME="$HOME_DIR" boxlang "$template" 2>/dev/null | awk 'NR==1 && $0=="" {next} {print}' > "$HOME_DIR/$name.boxlang"
		if [ "${UPDATE_GOLDEN:-}" = "1" ]; then cp "$HOME_DIR/$name.boxlang" "$golden"; fi
		diff "$golden" "$HOME_DIR/$name.boxlang" || STATUS=1
		if [ -n "$MATCHBOX" ]; then
			echo "== template $name.bxm on MatchBox"
			"$MATCHBOX" --module "$ROOT/build/module" "$template" 2>/dev/null | awk 'NR==1 && $0=="" {next} {print}' > "$HOME_DIR/$name.matchbox"
			diff "$golden" "$HOME_DIR/$name.matchbox" || STATUS=1
		fi
	done
fi

if [ "$MODE" = "all" ] || [ "$MODE" = "pty" ]; then
	# The one test that opens a real terminal: a real app runs inside a pseudo-terminal
	if command -v python3 >/dev/null 2>&1 && [ "$( uname -s )" != "Windows_NT" ] && ! uname -s | grep -qiE 'mingw|msys|cygwin'; then
		for screen in fullscreen inline; do
			echo "== pty smoke $screen"
			python3 -I "$ROOT/src/test/pty/smoke.py" "$HOME_DIR" "$screen" || STATUS=1
		done
		if [ -n "$MATCHBOX" ] && [ -n "${MATCHBOX_TUI:-}" ]; then
			echo "== pty smoke fullscreen on MatchBox"
			python3 -I "$ROOT/src/test/pty/smoke.py" "$HOME_DIR" fullscreen matchbox || STATUS=1
		fi
	else
		echo "== pty smoke skipped (needs python3 on Linux or macOS)"
	fi
fi

if [ "$MODE" = "native" ]; then
	# One native binary of a baked app must run from an empty folder: build it, move every build input away, run it, move them back
	if [ -z "$MATCHBOX" ] || ! command -v python3 >/dev/null 2>&1; then
		echo "native needs MATCHBOX and python3" >&2
		exit 2
	fi
	echo "== native build of examples/bxtop"
	MATCHBOX="$MATCHBOX" "$ROOT/bin/build-native.sh" examples.bxtop "$HOME_DIR/bxtop" || exit 1
	AWAY="$HOME_DIR/away"
	mkdir -p "$AWAY"
	mv "$ROOT/examples/bxtop" "$AWAY/bxtop"
	mv "$ROOT/build/module" "$AWAY/module"
	echo "== native pty smoke from an empty folder"
	python3 -I "$ROOT/src/test/pty/native.py" "$HOME_DIR/bxtop" || STATUS=1
	mv "$AWAY/bxtop" "$ROOT/examples/bxtop"
	mv "$AWAY/module" "$ROOT/build/module"
fi

if [ "$MODE" = "all" ] || [ "$MODE" = "tools" ]; then
	# The GIF renderer is Python: its self test runs where python3 and Pillow are installed
	if command -v python3 >/dev/null 2>&1 && python3 -I -c "import PIL" >/dev/null 2>&1; then
		echo "== cast2gif self test"
		python3 -I "$ROOT/bin/cast2gif.py" --selftest || STATUS=1
	else
		echo "== cast2gif self test skipped (needs python3 with Pillow)"
	fi
fi

exit $STATUS
