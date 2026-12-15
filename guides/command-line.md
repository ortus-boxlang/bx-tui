---
title: Command line
order: 24
summary: Make, run, check, build and record an app with bxtui, and how the verbs fit together.
---

# Command line

`bxtui` is the command line of the module. The module installer puts it on your PATH (`boxlang.executable` in `box.json`), and `bxtui doctor` checks that everything it needs is there. Every verb and option is in the [command line reference](../reference/cli.md).

```bash
bxtui doctor
bxtui new habits --template=counter
cd habits
bxtui run
```

## From nothing to a running app

`bxtui new` makes a project in a new folder. The templates are the examples of the module, so each one is an app that is tested in this repository: `counter`, `dashboard`, `todo` and `wizard`, and `blank` for the smallest app. In a terminal it asks for the name and the template; flags and `--yes` skip the questions, and without a terminal it stops and says which flag it needs.

```text
habits/
├── Launcher.bx       the entry: a class with a main( args ) method
├── Application.bx    the settings of the application: its name
├── config/           Tui.bx: settings, theme, keymap, palette labels
├── models/           state
├── handlers/         actions
├── views/            .bxm templates (and layouts/, components/, themes/ when the template has them)
├── tests/            a TestBox spec and the golden screen it compares
├── box.json
├── README.md
└── .gitignore
```

`Launcher.bx` is the file the framework starts. `bxtui run` runs it on the JVM, `boxlang Launcher.bx` does the same, and `bxtui build` compiles it into a native binary with [MatchBox](https://matchbox.boxlang.io) (RUST). It is a class with an instance method `main( args )`, because `boxlang Launcher.bx` and `matchbox Launcher.bx` run that and pass the arguments to it, and a native build takes a class as its entry. A `static function main` is not run. The file is short: it makes the app through `bxModules.bxtui.mvc.Launch` and runs the `main` view.

`Application.bx` sits next to it and both runtimes load it: `this.name` is the name of the application. Mappings and datasources are declared there too, once [MatchBox](https://matchbox.boxlang.io) (RUST) honors them; until then the generated code reaches its classes by relative paths (`new models.Counter()`), which work from any working folder.

A native project also has a `.bvmrc`, a one line file that pins the [MatchBox](https://matchbox.boxlang.io) (RUST) version that builds it (`1.0.0`, `latest` or `snapshot`). `bxtui build` uses the `matchbox` on the PATH when it is that version and downloads it into `~/.bxtui` when it is not, `bxtui doctor` reports it, and [Packaging an app](packaging.md) has the rules.

The app folders are in the root of the project, so there is no dotted path to get right: the Launcher finds `config/Tui.bx` next to itself. Every verb finds the app there.

`--target` says what the project becomes. `native` is the default: `bxtui new habits --target=native` is the same as `bxtui new habits`, and `bxtui build --target=native` makes the binary. `--target=module` makes a BoxLang module that carries the app: the same `Launcher.bx` and app folders, a `ModuleConfig.bx` (whose `main( args )` calls the Launcher) and a `box.json` of type `boxlang-modules` in place of `Application.bx`. `bxtui build --target=module` zips it as `build/<slug>-<version>.zip` for ForgeBox, and `bxtui run` runs it as `boxlang module:<name>`. The name of a module is lower case letters and digits, so `bxtui new My_Habits --target=module` makes the module `myhabits`. [Packaging an app](packaging.md) has the layout and the commands of both targets.

`bxtui examples` lists the examples, and `bxtui examples counter --copy=counter-copy` copies one out as it is in the repository. To start from someone else's app, `bxtui new habits --repo=owner/repo` downloads a GitHub repository and `--forgebox=<slug>` a ForgeBox package; the download must hold a bx-tui app.

## The loop

| Step | Command | What it does |
|---|---|---|
| Run | `bxtui run` | Runs the `Launcher.bx` on the JVM, in the folder of the project. `--debug` adds `tui.log`, the `f12` overlay and hot reload of views, components, layouts and themes. `--engine=memory` needs no terminal and prints one frame |
| Check | `bxtui lint` | Compiles every view, and checks that each key of the keymap and each `x-on` target of a tag is an action that a handler has |
| See | `bxtui actions` | Lists each action with its keys, buttons, events and command palette label |
| Test | `bxtui test` | Runs the specs in `tests/specs` on the memory engine and compares the golden screens. `--update-golden` accepts the screens as they are now |
| Ship | `bxtui build` | Bakes a copy of the app and compiles its `Launcher.bx` into a native binary with `matchbox --target native`, using the [MatchBox](https://matchbox.boxlang.io) version of the `.bvmrc`. `--os` and `--arch` pick another platform or all of them, `--dry-run` shows the plan, `--sign` signs and notarizes the macOS and Windows binaries with an identity from environment variables. `--target=module` zips a module project for ForgeBox |

`lint` and `test` exit with 1 when they find a problem, so they work in CI. A missing program (TestBox for `test`, `matchbox` for `build`) exits with 2.

## Adding to an app

`bxtui add <kind> <name>` writes one file with the conventions of the module and never replaces a file without `--force`:

```bash
bxtui add model habits
bxtui add handler habits
bxtui add view settings
bxtui add layout frame
bxtui add component card
bxtui add theme midnight
```

A model extends `bxModules.bxtui.mvc.Model` and calls `super.init()`. A handler is a `class` whose public methods take the context; each is an action `handler.method`. Views, layouts and components are `.bxm` templates, and a theme is a JSON file that extends `default`. The command prints the line to add to `config/Tui.bx` when the new file needs one. `bxtui themes` lists the built in themes and the theme files of the project.

## Recording

`bxtui record tour.txt --output=demo.cast` plays a tour (the lines of the `tour.txt` files in `examples/`) on the memory engine and writes an asciicast v2 file, the same recording the docs gallery plays. `bxtui replay demo.cast --speed=2` plays it back in a terminal, and `--check` validates it. See [the recorder tool](../reference/bxtui-record.md) for the tour lines.

## For AI coding agents

`bxtui agents sync` writes `AGENTS.md` (and with `--agents=agents,claude,cursor`, `CLAUDE.md` and `.cursorrules`) from the project: its layout, its rules and its handlers and views. The text sits between two markers, and a later sync replaces only that block, so your own notes stay.

## Tab completion

The scripts are in `completions/` and are made from the `meta()` of each verb, so they always match the verbs. `bxtui completions <shell>` prints one. The module installer loads the bash one; for the others, add a line to your shell profile as shown in the [reference](../reference/cli.md).

## Exit codes and JSON

| Code | Meaning |
|---|---|
| `0` | Done |
| `1` | A usage or user error, a lint problem or a failed spec |
| `2` | A problem of the environment, such as a program that is not installed |

`--json` prints the data of `doctor`, `examples`, `test`, `lint`, `actions`, `add`, `themes` and `agents` as JSON, for scripts.

## What the command does not do

- It runs on the BoxLang JVM. Only the apps it makes run on MatchBox.
- `build` makes a native binary for another platform only when the `matchbox` it has carries that platform's runner; otherwise it says so and [Packaging an app](packaging.md) has the CI recipe that builds each platform on its own machine.
- There is no `skills` verb and no `completions install`: they would need a registry or an installer that this module does not have.
