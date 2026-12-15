---
title: Packaging an app
order: 19
summary: The two targets of bxtui new and bxtui build: a native binary made by MatchBox (RUST), and a BoxLang module for ForgeBox. The commands, the layout of each and what works where.
---

# Packaging an app

A bx-tui app ships in one of two ways. You choose when you make it, with `--target`, and the app folders (`config/`, `models/`, `handlers/`, `views/`) are the same in both.

| | `--target=native` (the default) | `--target=module` |
|---|---|---|
| What you ship | One executable, `build/<name>` | One zip, `build/<slug>-<version>.zip` |
| Needs on the other machine | Nothing: no BoxLang, no module, no app folder | BoxLang with the `bx-tui` module (installed for you as a dependency) |
| Built with | [MatchBox](https://matchbox.boxlang.io) (RUST) | This module alone, no other program |
| Started by | `build/<name>`, or `bxtui run` from source | `<name>` (a command made by `bx-module install`), or `boxlang module:<name>` |
| The entry is | `Launcher.bx` | `Launcher.bx`, called by `ModuleConfig.main( args )` |
| Runs on | [MatchBox](https://matchbox.boxlang.io) (RUST) and the JVM | The JVM, and [MatchBox](https://matchbox.boxlang.io) (RUST) from source (see below) |

A module is the way Ortus projects ship command line tools today (`bx-sites` and `bx-agents` are modules). A native binary is for people who have no BoxLang at all.

`Launcher.bx` is the one class that holds the entry of the app in both targets. It has an instance method `main( args )` that makes the app, runs the `main` view and, without a terminal, prints one frame of the memory engine.

## The native binary

```bash
bxtui new habits --template=counter     # the same as --target=native
cd habits
bxtui run                               # Launcher.bx on the JVM
bxtui build                             # build/habits, a native binary
```

```text
habits/
├── Application.bx     the settings of the application
├── Launcher.bx        class { function main( args ) }, the entry of the binary
├── .bvmrc             the MatchBox version that builds it
├── config/ models/ handlers/ views/ ...
├── tests/
└── box.json
```

`bxtui build` needs [MatchBox](https://matchbox.boxlang.io) (RUST): the version the `.bvmrc` asks for (see below), or the `matchbox` on the PATH when the project has no `.bvmrc`. [Native binaries](native-binaries.md) explains what is baked into the binary and what is read at run time.

### Which MatchBox: the `.bvmrc`

A native build needs a [MatchBox](https://matchbox.boxlang.io) (RUST) that has the features the build uses, so the project says which one in a one line file in its root, like `.nvmrc` does for Node:

```text
snapshot
```

| The line | Means |
|---|---|
| `1.0.0` | Exactly that release. `1.0.0-snapshot` is the development build of a version |
| `latest` | The newest stable release |
| `snapshot` | The newest development build |

Blank lines and lines that start with `#` are ignored, and a leading `v` on a version is ignored. A file with two lines, or a line that is none of the above, stops `bxtui build` with a sentence that says what to write.

`bxtui new` writes `snapshot` for a native project, because the native build needs a MatchBox that takes a class as its entry and packs resources, and the stable release (0.13) does not have those yet. When MatchBox 1.0.0 is published, pin `1.0.0` instead. A module project has no `.bvmrc`: BoxLang builds it, and the version it needs is the `boxlang.minimumVersion` in its `box.json`.

What `bxtui build` does with it:

1. It turns `latest` and `snapshot` into a version: `snapshot` reads `version-snapshot.properties`, and `latest` reads `version-latest.properties` (MatchBox has not published that file for a stable release yet, so `latest` falls back to `latest/version.json`). Both are on `https://downloads.ortussolutions.com/ortussolutions/matchbox/`. A version you write is used as it is. This is the only network call when the version is already on the machine.
2. If the `matchbox` on the PATH answers `matchbox --version` with that version, it builds with it. For `snapshot` that means the exact build number, so the newest snapshot is fetched when yours is older.
3. Else it uses the copy kept in `~/.bxtui/matchbox/<version>/` (set `BXTUI_HOME` to keep it elsewhere).
4. Else it downloads `matchbox-<os>-<arch>` for this machine from the folder of that version, checks it against the `SHA256SUMS` of the same folder, makes it executable and keeps it there. A download that does not match its checksum is deleted and never run.

A version that MatchBox has not published, or no network, stops the build with exit code 2 and says which address answered what. `bxtui doctor` reports the pin of the folder you run it in, and which `matchbox` is on the PATH.

## The module

```bash
bxtui new habits --template=counter --target=module
cd habits
bxtui run                               # boxlang module:habits, from this folder
bxtui build --target=module             # build/habits-0.1.0.zip
```

```text
habits/                   the module folder: the zip holds its files at the top level
├── ModuleConfig.bx       this.mapping = "habits", this.dependencies = [ "bxtui" ], main( args )
├── Launcher.bx           class { function main( args ) }, the same entry as the native one
├── box.json              type boxlang-modules, slug, version, the command, dependencies
├── config/ models/ handlers/ views/ ...
└── tests/
```

A module project has no `Application.bx`: `ModuleConfig.bx` is what BoxLang reads.

### The name of the module

The name of a module is its mapping: BoxLang makes the module reachable as `bxModules.<name>`, and `boxlang module:<name>` looks it up by that name. So it is made of lower case letters and digits and starts with a letter. `bxtui new` makes it from the name of the app and tells you: `My_Habits` becomes the module `myhabits` (and the slug `my-habits`). A name with no letters, a name that starts with a digit and `bxtui` (the module you depend on) are refused with a sentence that says why.

The classes of the app are reached through the mapping (`bxModules.habits.models.Counter`), so the `Launcher.bx` of a module gives `Launch` the root `bxModules.habits`. That is the only difference from the native `Launcher.bx`, which has no root and reaches its classes by relative names.

### What `box.json` says

| Key | Value |
|---|---|
| `type` | `boxlang-modules` |
| `slug` | The name of the package and of the zip, `habits` |
| `version` | `0.1.0`. Keep it equal to `this.version` in `ModuleConfig.bx`: the build checks it |
| `boxlang.moduleName` | The mapping, the same as `this.mapping` |
| `boxlang.executable` | The command that `bx-module install` makes, `habits` |
| `boxlang.minimumVersion` | `1.20.0`, the version `bx-tui` asks for |
| `dependencies` | `bx-tui`: installed next to the module, as a nested module |

`bxtui build --target=module` checks all of this before it writes anything, and lists every problem it finds.

### Build

`bxtui build --target=module` writes `build/<slug>-<version>.zip`. `--output=dist` writes it in another folder, and `--output=out/habits.zip` names the file. The files of the module are at the top level of the zip, as in every module zip, because the installer unzips it into `modules/<slug>`. The zip holds the module and its app, and leaves out `build/`, `testbox/`, `tests/` (add them with `--tests`), `tui.log` and every hidden file or folder. The same project gives the same zip, byte for byte.

### Run and install

`bxtui run` runs a module project the way a person runs the installed module: `boxlang module:habits`. It makes a temporary folder with a link named `habits` that points at your project, adds it to the module folders of the child process and starts it. Hot reload (`--debug`) sees the files you edit, and nothing is left behind. Where the system refuses a link, the project is copied instead.

Once the zip is published on ForgeBox (`box publish`), anyone installs it with:

```bash
bx-module install habits       # installs bx-tui as well, makes the habits command
habits
boxlang module:habits --version
```

`--version` and `-v` are answered by `ModuleConfig.main()`. Nothing is published yet, so this installation step was tried with the installer's own helper functions on a local zip, not with ForgeBox.

### The module on MatchBox (RUST)

`ModuleConfig.main()` cannot be called on [MatchBox](https://matchbox.boxlang.io) (RUST) today, and there is no `module:<name>` verb. The entry lives in the plain `Launcher` class for that reason: a script calls it. [MatchBox](https://matchbox.boxlang.io) names a module after its folder, so the two folders must be called `bxtui` and the mapping of your module:

```bash
# run.bxs holds one line: new bxModules.habits.Launcher().main( [] )
matchbox --module path/to/bxtui --module path/to/habits run.bxs
```

That runs the app from source. A native binary made from a module does not work yet: the views are compiled when the app starts, and a binary has no compiler. For a native binary use the native target, which bakes the views first.

## What works where

| Verb | native project | module project |
|---|---|---|
| `bxtui run` | `Launcher.bx` in a child BoxLang process | `boxlang module:<name>` with the folder registered as the module |
| `bxtui build` | a native binary | a zip |
| `test`, `lint`, `actions`, `add`, `record` | yes | yes: they read the app folders, which sit in the root in both |
| `bxtui new --repo`, `--forgebox` | yes | the downloaded app is used as it is, `--target` does not change it |

See the [command line guide](command-line.md) for every verb and the [reference](../reference/cli.md) for every option.
