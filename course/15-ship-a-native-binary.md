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

!!! warning "Needs a recent MatchBox"
    The build needs a [MatchBox](https://matchbox.boxlang.io) (RUST) with the resource functions and packed templates (a `develop` or snapshot build). You do not have to install it by hand: the `.bvmrc` in your project says which one, and `bxtui build` fetches it. The steps below follow the [Native binaries](../guides/native-binaries.md) guide of this module, which is the source of truth if a step fails.

## What you will learn

- What the build bakes in and what stays outside
- Why the entry of the binary is a class, `Launcher.bx`, and how it finds the baked classes
- The command that makes the binary

## What a native binary cannot do

A native binary has no compiler, no module folder and no app folder. So everything that is read as text on the JVM is prepared at build time. Views, layouts and components are compiled. The names that `AppLoader` finds by scanning are written into a class. Theme files become resources inside the binary.

MatchBox also creates only the classes it saw at build time. So the app needs one place that lists them, a factory, and the build writes it for you.

## The entry is a class

`bxtui new` wrote `Launcher.bx` for Habits. It is the file that `bxtui run` starts on the JVM and that `bxtui build` compiles into the binary, so there is only one entry to keep.

```bx
/**
 * The entry of habits. `bxtui run`, `boxlang Launcher.bx` and a native binary made by `bxtui build` all start it.
 */
class {

	/**
	 * Starts the app and runs its main view.
	 *
	 * @args The arguments of the command line. The app takes none.
	 */
	function main( args ) {
		var launch = new bxModules.bxtui.mvc.Launch( getDirectoryFromPath( getCurrentTemplatePath() ), "habits", bakedApp() )
		var app = launch.make()
		app.run( "main" )
		launch.show( app )
	}

	/**
	 * What `bxtui build` baked into the binary: the classes and the compiled views.
	 *
	 * @return A struct { factory, manifest }, or an empty struct.
	 */
	private function bakedApp() {
		try {
			return { factory : baked.Baked::factory, manifest : baked.Baked::manifest() }
		} catch ( any problem ) {
			return {}
		}
	}

}
```

Three things matter here. The entry is the class itself, with an instance method `main( args )`: MatchBox compiles a class as the entry of a native build, and a script that only does `new Launcher().main( [] )` does not build. `baked.Baked` is the class that the build writes next to the Launcher, with the factory of literal `new` calls and the manifest of names. And on the JVM there is no `baked` folder, so `bakedApp()` returns nothing and the app scans its folders as before.

## Which version builds it

`bxtui new` also wrote a `.bvmrc` for Habits: one line, `snapshot`. It says which [MatchBox](https://matchbox.boxlang.io) (RUST) builds the app, the way `.nvmrc` does for Node. The line is a version such as `1.0.0`, or `latest` (the newest stable release), or `snapshot` (the newest development build). `bxtui build` uses the `matchbox` on your PATH when it is that version. When it is not, it downloads the right one into `~/.bxtui`, checks it against the published SHA256SUMS and builds with it. `bxtui doctor` shows what the file pins. A module project has no `.bvmrc`.

## What the build does

`bxtui build` does not touch your project. It copies the project to a temporary folder and, in the copy:

1. bakes the app: the compiled views, layouts and components, the theme files as resources, and `baked/Baked.bx` with the class names
2. copies the module into a folder named `bxtui`, because MatchBox names a module after its folder
3. runs `matchbox --target native` with the module, the baked resources and `Launcher.bx` as the entry

```bash
cd habits
bxtui build
build/habits
```

`--output=<name>` picks another file. If a [MatchBox](https://matchbox.boxlang.io) cannot be found or downloaded the command stops with exit code 2 and says why. `bxtui doctor` checks for it up front.

The binary runs from any folder, with no BoxLang and no project folder, and passes its arguments to `main`. `bxtui build --target=native` is the same command: native is the default target.

## For other computers

A native binary is made for one platform: the one you build it on. `bxtui build --os=windows` and `--os=all --arch=all` name the others, and `--dry-run` prints what would be built without building:

```bash
bxtui build --os=all --arch=all --dry-run
bxtui build --os=all --arch=all --output=dist     # habits-linux-x86_64, habits-macos-aarch64, habits-windows-x86_64.exe ...
```

Whether one computer can build them all depends on the [MatchBox](https://matchbox.boxlang.io) (RUST) it has: it must carry the runner of each platform, and today a Linux build carries some and not others. When a platform is refused, `bxtui` says which and builds the rest. The way that always works is one build job on a computer of each platform, and [Packaging an app](../guides/packaging.md) has the GitHub Actions file for it.

## Signing

A binary that people download is warned about by macOS (Gatekeeper) and Windows (SmartScreen) unless it is signed. `bxtui build --sign` signs the macOS and Windows binaries and notarizes the macOS ones, with your own certificate: you give the identity in environment variables (never as an argument), and `bxtui` runs `codesign` and `notarytool`, or `signtool`, in the right order and hides every secret. A machine that cannot sign a platform stops before it builds and says why. Linux binaries are not signed. [Packaging an app](../guides/packaging.md) lists the variables and the steps, and the CI file that signs each platform on its own machine.

## The other way to ship: a module

A binary is for people with no BoxLang. If your users have BoxLang, ship Habits as a BoxLang module instead, the way `bx-sites` and `bx-agents` ship. Make a project with `bxtui new habits --target=module`: it has the same folders and the same `Launcher.bx` shape, plus a `ModuleConfig.bx` whose `main( args )` calls the Launcher, and a `box.json` of type `boxlang-modules`. Then:

```bash
bxtui run                       # boxlang module:habits, from this folder
bxtui build --target=module     # build/habits-0.1.0.zip, ready for ForgeBox
```

The module needs no MatchBox to build. [Packaging an app](../guides/packaging.md) has the layout, the name rules and what works on MatchBox today.

## Try it

Run `build/habits` from another folder, with the project folder moved away. Then change a theme file and build again, and check that the binary picked it up.

## Check yourself

- Why is the entry of the binary a class?
- What does the build write, and in which folder?
- Which part of the app is read at run time, and which part is not?
- Why can one computer not always build the binary of another platform?

You have built Habits from a first frame to a binary. The [Guides](../guides/index.md) and the [reference](../reference/index.md) go deeper into everything you used.
