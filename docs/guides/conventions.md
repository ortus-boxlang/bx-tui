---
title: Conventions
order: 11
summary: The folder layout of an app and how the loader reads it.
---

# Conventions

An app is a folder. `AppLoader::load( "myapp" )` reads it and `new App( "myapp" )` runs it. A project made by `bxtui new` is that folder with two more files in its root: `Launcher.bx`, the entry that starts the app, and `Application.bx`, the settings of the application (see the [command line guide](command-line.md)). The `Launcher.bx` is next to the folders, so it makes the app with an empty root, `new App( "", { directory : ... } )`, and the classes are reached by relative names such as `config.Tui`.

```text
myapp/
  Launcher.bx       the entry: class { function main( args ) }
  Application.bx    the application settings (this.name)
  config/Tui.bx     settings, theme, keymap, environments
  models/           one class per model, registered under its lower case name
  handlers/         one class per handler, its methods are the actions
  views/ components/ layouts/ themes/ extensions/   listed and kept for M6 to M8
```

## config/Tui.bx

```boxlang
class {

	function configure() {
		return {
			settings     : { title : "Demo", step : 1 },
			theme        : "default",
			keymap       : { "i" : "counter.increment", "ctrl+r" : "counter.reset", "q" : "app.quit" },
			labels       : { "counter.increment" : "Count up" },
			environments : { development : ".*dev.*", production : ".*prod.*" }
		}
	}

	// Called when the environment matches. The struct it returns is merged into settings.
	function development( app ) {
		return { step : 5 }
	}

}
```

- `labels` gives actions the text the command palette shows: a string, or `{ label, group }`. Actions it does not know are ignored.
- Shortcuts are written in their canonical form by `Key::format( Key::parse( shortcut ) )`. Note that `Ctrl+R` with a capital R means `ctrl+shift+r`.
- An environment is picked from the option `environment`, then the `ENVIRONMENT` variable, then the host name. The patterns are regular expressions and the first match wins.

## Loading without a folder

A native binary has no app folder to scan. The baker (`bxtui build`, or `bin/bxtui-bake.bxs` for the examples of this repository) writes the names a scan would find into `Baked.bx`, and the `Launcher.bx` gives them to the app, as in `new App( "myapp", { factory : Baked::factory, manifest : Baked::manifest() } )`: `AppLoader` creates the classes the manifest names and scans nothing. See [Native binaries](native-binaries.md).

## Handlers and actions

An action is `handler.method`. `counter.increment` calls `increment( context )` on the `Counter` handler. `app.quit` and `app.redraw` are built in. A missing handler or method throws `UnknownAction` and the message lists what exists.

## Themes

Files in `themes/` are loaded in file name order. A theme can extend only a theme that was loaded before it (or `default`), so name a child after its parent in the alphabet.

## [MatchBox](https://matchbox.boxlang.io) (RUST)

[MatchBox](https://matchbox.boxlang.io) compiles the classes it can see, so `new "#name#"()` cannot reach a class that only exists on disk. Pass a `factory` that names the classes:

```boxlang
function factory( className ) {
	switch ( className ) {
		case "myapp.models.Counter": return new myapp.models.Counter()
		case "myapp.handlers.Counter": return new myapp.handlers.Counter()
		case "myapp.config.Tui": return new myapp.config.Tui()
	}
}
new App( "myapp", { factory : factory } )
```

The factory is optional on the JVM. Calling handler methods by name uses `invoke( instance, name, args )`, which [MatchBox](https://matchbox.boxlang.io) gets from its `develop` branch.
