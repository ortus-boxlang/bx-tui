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
├── app/              config, models, handlers, views, layouts, components, themes
├── tests/            a TestBox spec and the golden screen it compares
├── run.bxs           starts the app on the JVM
├── run-native.bxs    the entry of the native binary
├── box.json
├── README.md
└── .gitignore
```

The app sits in the `app` folder, so `run.bxs` makes it with `App( "app", ... )` and the same path works on the JVM, on [MatchBox](https://matchbox.boxlang.io) (RUST) and when the app is baked into a binary. A project can also hold the app folders directly (`config/Tui.bx` next to `models/`), as the examples do; every verb accepts both shapes.

`bxtui examples` lists the examples, and `bxtui examples counter --copy=counter-copy` copies one out as it is in the repository. To start from someone else's app, `bxtui new habits --repo=owner/repo` downloads a GitHub repository and `--forgebox=<slug>` a ForgeBox package; the download must hold a bx-tui app.

## The loop

| Step | Command | What it does |
|---|---|---|
| Run | `bxtui run` | Starts the app. `--debug` adds `tui.log`, the `f12` overlay and hot reload of views, components, layouts and themes. `--engine=memory` needs no terminal and prints one frame |
| Check | `bxtui lint` | Compiles every view, and checks that each key of the keymap and each `x-on` target of a tag is an action that a handler has |
| See | `bxtui actions` | Lists each action with its keys, buttons, events and command palette label |
| Test | `bxtui test` | Runs the specs in `tests/specs` on the memory engine and compares the golden screens. `--update-golden` accepts the screens as they are now |
| Ship | `bxtui build` | Bakes the app and makes a native binary with `matchbox --target native` |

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
- `build` makes the native target only.
- There is no `skills` verb and no `completions install`: they would need a registry or an installer that this module does not have.
