#!/bin/sh
# Spike A: emulates what `bx-module install <slug>` does for an app module, from a LOCAL zip (the real command only reads
# ForgeBox). It reuses the installer's own functions (shell_single_quote, resolve_boxlang_binary, create_module_launcher),
# cut out of /usr/local/bin/bx-module, so the launcher is the real one.
# Usage: install-local.sh <module-dir> <boxlang-home> [<nested-dependency-dir>]
set -eu
MOD="$1"; HOME_DIR="$2"; DEP="${3:-}"
SLUG=$(jq -r .slug "$MOD/box.json"); MODNAME=$(jq -r '.boxlang.moduleName' "$MOD/box.json"); EXE=$(jq -r '.boxlang.executable' "$MOD/box.json")
rm -rf "$HOME_DIR/modules/$SLUG"; mkdir -p "$HOME_DIR/modules" "$HOME_DIR/bin"
python3 -I - "$MOD" "$HOME_DIR/$SLUG.zip" <<'PY'
import sys, zipfile, os
src, out = sys.argv[1:3]
with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as z:
    for r, _, fs in os.walk(src):
        for f in fs:
            p = os.path.join(r, f); z.write(p, os.path.relpath(p, src))
PY
unzip -q -o "$HOME_DIR/$SLUG.zip" -d "$HOME_DIR/modules/$SLUG"; rm "$HOME_DIR/$SLUG.zip"
[ -n "$DEP" ] && { mkdir -p "$HOME_DIR/modules/$SLUG/modules"; cp -r "$DEP" "$HOME_DIR/modules/$SLUG/modules/$(basename "$DEP")"; }
BLUE=; NORMAL=; SCRIPT_DIR=/usr/local/bin
eval "$(sed -n '/^shell_single_quote() {/,/^}/p;/^resolve_boxlang_binary() {/,/^}/p;/^create_module_launcher() {/,/^}/p' /usr/local/bin/bx-module)"
create_module_launcher "$HOME_DIR/bin" "$MODNAME" "$EXE"
