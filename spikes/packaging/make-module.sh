#!/bin/sh
# Spike A: turns a `bxtui new` app folder into an app-as-module folder (what `bxtui new --target=module` would write).
# Usage: make-module.sh <app-dir> <out-dir> <name>
set -eu
APP="$1"; OUT="$2"; NAME="$3"
rm -rf "$OUT"; mkdir -p "$OUT"
cp -r "$APP/app" "$OUT/app"
cat > "$OUT/ModuleConfig.bx" <<BX
/**
 * $NAME as a BoxLang module: \`boxlang module:$NAME\` and the \`$NAME\` command (made by bx-module from box.json) run the app.
 */
class {

	/** The module version. */
	this.version = "0.1.0"

	/** The BoxLang mapping: bxModules.$NAME. It is also the name that \`boxlang module:<name>\` looks for. */
	this.mapping = "$NAME"

	/** bx-tui must be active before this module. */
	this.dependencies = [ "bxtui" ]

	/** Called by the module service when the module is registered. */
	function configure() {
		settings = {}
	}

	/**
	 * The entry point of the \`$NAME\` command. The runtime passes only the words after the module name. It stays thin: the
	 * work is in Launcher.bx, so that [MatchBox](https://matchbox.boxlang.io) (RUST), which has no \`module:<name>\` verb, can run the same class from a script.
	 *
	 * @args What was typed after the command.
	 */
	function main( args = [] ) {
		new bxModules.$NAME.Launcher().run( arguments.args )
	}

}
BX
cat > "$OUT/Launcher.bx" <<BX
/**
 * Starts the $NAME app. Used by ModuleConfig.main() on the JVM and by a [MatchBox](https://matchbox.boxlang.io) (RUST) script (see run-module.bxs).
 */
class {

	/**
	 * @args What was typed after the command.
	 */
	function run( args = [] ) {
		if ( arguments.args.len() && ( arguments.args[ 1 ] == "--version" || arguments.args[ 1 ] == "-v" ) ) {
			println( "$NAME v0.1.0" )
			return
		}
		var engineName = getSystemSetting( "BXTUI_ENGINE", "auto" )
		var tuiApp = new bxModules.bxtui.mvc.App( "bxModules.$NAME.app", { engine : engineName } )
		tuiApp.run( "main" )
		if ( tuiApp.terminal().engine().name() == "memory" ) {
			println( tuiApp.terminal().engine().toText( true ) )
		}
	}

}
BX
cat > "$OUT/box.json" <<JSON
{
	"name": "$NAME",
	"slug": "$NAME",
	"version": "0.1.0",
	"type": "boxlang-modules",
	"shortDescription": "A bx-tui terminal app, packaged as a BoxLang module.",
	"location": "https://example.invalid/$NAME/0.1.0/$NAME-0.1.0.zip",
	"boxlang": {
		"minimumVersion": "1.20.0",
		"moduleName": "$NAME",
		"executable": "$NAME"
	},
	"dependencies": {
		"bx-tui": "*"
	}
}
JSON
