---
title: "Ship a native binary"
order: 15
icon: phosphor-duotone:package
summary: Bake the app and build one native executable.
description: Bake the app and build one native executable.
tags: [course, ship]
---

# Ship a native binary

Habits runs on the JVM. In this lesson you build it as one native executable with [MatchBox](https://matchbox.boxlang.io) (RUST), a file you can copy to a machine that has no BoxLang.

!!! warning "Not run on the course machine"
    The steps below follow the [Native binaries](../guides/native-binaries.md) guide of this module. The bake step runs on BoxLang and was run for this lesson. The MatchBox build itself needs a MatchBox binary with resource functions (a `develop` build), and it was not run here. If a step fails, the guide is the source of truth.

## What you will learn

- What the build bakes in and what stays outside
- Why MatchBox needs one class that names every class of the app
- The commands that make the binary

## What a native binary cannot do

A native binary has no compiler, no module folder and no app folder. So everything that is read as text on the JVM is prepared at build time. Views, layouts and components are compiled. The names that `AppLoader` finds by scanning are written into a class. Theme files become resources inside the binary.

MatchBox also creates only the classes it saw at build time. So the app needs one place that lists them, a factory.

## An Example class

Make `Example.bx` in the `app` folder. `factory` is a `switch` of literal `new` calls, so the build sees every class. `make` makes the app and passes the factory in.

```bx
/**
 * Starts the habits app. run.bxs and the specs both go through here. MatchBox only creates classes it saw at compile
 * time, so the factory names every class of the app in one place.
 */
class {

	/**
	 * Makes one of the classes of the app.
	 *
	 * @className The dotted class name.
	 *
	 * @return A new instance.
	 */
	static function factory( required string className ) {
		switch ( arguments.className ) {
			case "app.config.Tui": return new app.config.Tui()
			case "app.models.Habits": return new app.models.Habits()
			case "app.handlers.Habits": return new app.handlers.Habits()
		}
		throw( type = "UnknownClass", message = arguments.className )
	}

	/**
	 * Makes the app.
	 *
	 * @options More options for the App: engine, width, height, factory, manifest.
	 *
	 * @return An App.
	 */
	static function make( struct options = {} ) {
		var all = { factory : Example::factory }
		structAppend( all, arguments.options, true )
		return new bxModules.bxtui.mvc.App( "app", all )
	}

}
```

Use it from `run.bxs`, instead of making the app directly.

```bx
import app.Example

app = Example::make( { engine : "auto" } )
app.run( "main" )
if ( app.terminal().engine().name() == "memory" ) {
	println( app.terminal().engine().toText( true ) )
}
```

It still runs on the JVM, and the specs can use `Example::make` the same way.

## The entry of the native build

`run-native.bxs` is what the binary starts. It uses the baked factory and manifest, which the baker writes.

```bx
import app.Example
import app.baked.Baked

app = Example::make( { factory : Baked::factory, manifest : Baked::manifest() } )
app.run( "main" )
if ( app.terminal().engine().name() == "memory" ) {
	println( app.terminal().engine().toText( true ) )
}
```

## Bake and build

The baker is `bin/bxtui-bake.bxs` in the bx-tui repository. It writes `app/baked`: the compiled views, the theme resources and `Baked.bx`. It runs on BoxLang, so you can try it first.

```bash
boxlang bin/bxtui-bake.bxs app
```

```text
baked app into app/baked
  templates: 3, themes: 2, classes: 2
  build with: --resources app/baked/resources
```

Then build. Copy the `app` folder to the root of a bx-tui checkout and run the recipe of the module:

```bash
MATCHBOX=/path/to/matchbox bin/build-native.sh app
build/native/app
```

`build-native.sh` bakes, builds with the module embedded and the baked resources packed, and writes `build/native/app`. Bake again after every change of a view, layout, component, theme, model or handler.

### The short way with the command line

A project made by `bxtui new` already has a `run-native.bxs` next to its `app` folder, written like the one above, so one command does the bake and the build. It needs `matchbox` on the PATH:

```bash
bxtui build
build/habits
```

`bxtui build` bakes `app`, stages a copy of the module in a folder named `bxtui`, runs `matchbox --target native` in the project folder and writes `build/<project name>`; `--output=<name>` picks another file. Without `matchbox` it stops with exit code 2 and says where to get it. `bxtui doctor` checks for it up front.

## Try it

Run `build/native/app` on a second machine of the same kind, with no BoxLang installed. Then change a theme file, bake and build again, and check that the binary picked it up.

## Check yourself

- Why does the native build need a factory?
- What does the baker write, and where?
- Which part of the app is read at run time, and which part is not?

You have built Habits from a first frame to a binary. The [Guides](../guides/index.md) and the [reference](../reference/index.md) go deeper into everything you used.
