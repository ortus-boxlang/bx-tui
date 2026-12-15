---
title: Command line
order: 8
summary: Every bxtui verb, its options and its exit codes, from the meta of the command itself.
---

# Command line

`bxtui` is the command line of the module. It makes an app, runs it, checks it, builds it and records it. The guide [Command line](../guides/command-line.md) shows how the verbs fit together; this page lists each one.

The command runs on the BoxLang JVM. The apps it makes run on the JVM and, built with `bxtui build`, as native binaries made by [MatchBox](https://matchbox.boxlang.io) (RUST).

```text
bxtui <verb> [options]
bxtui help <verb>
```

The usage and the options of each verb below are written by `tools/generate-cli-reference.bxs` from the `meta()` of the verb, so this page cannot disagree with `bxtui help`. A spec fails when it is out of date. The text around them is written by hand.

## Global options

| Option | What it does |
|---|---|
| `-h`, `--help` | Show the help of the command, or of a verb when it follows one |
| `-v`, `--version` | Show the module version |
| `--verbose` | Print more detail |
| `--no-color` | Print without color |

An option that takes a value is written `--option=value`. The form `--option value` is refused, so a value is never mistaken for a folder.

## Exit codes

| Code | Meaning |
|---|---|
| `0` | Done |
| `1` | A usage or user error: a wrong option, a missing file, a lint problem, a failed spec |
| `2` | A problem of the environment: a program that is not installed, such as [MatchBox](https://matchbox.boxlang.io) or TestBox |

`--json` is accepted by every verb that prints data (`doctor`, `examples`, `test`, `lint`, `actions`, `add`, `themes`, `agents`). The JSON is the same data as the text.

## Get started

### `new`

Makes an app in a new folder. The template is `blank`, `counter`, `dashboard`, `todo` or `wizard`; each of the last four is built from the example of the same name in `examples/`, so what you start from is an app that is tested here. A spec fails when a template and its example drift apart.

A project has `Application.bx` (the settings of the application), `Launcher.bx` (the entry: a class with a `main( args )` method) and the app folders (`config`, `models`, `handlers`, `views` ...) in its root, next to `tests/` and `box.json`. `--target` says what the project becomes: `native` (the default) is a `Launcher.bx` that `bxtui build` compiles with [MatchBox](https://matchbox.boxlang.io) (RUST). `--target=module` makes a BoxLang module instead: a `ModuleConfig.bx` and a `box.json` of type `boxlang-modules` next to the `Launcher.bx`, and no `Application.bx`. The name of a module is lower case letters and digits, made from the name of the app. See [Packaging an app](../guides/packaging.md).

In a terminal `new` asks for the name of the app and the template with plain prompts. Flags and `--yes` skip the questions. Without a terminal and without enough flags it stops with exit code 1 and says which flag to give. It never writes into a folder that has files unless you give `--force`.

`--repo` downloads the archive of a GitHub repository and `--forgebox` a ForgeBox package; both must hold a bx-tui app (a `config/Tui.bx` or a `handlers` or `views` folder).

<!-- cli:new -->
**Usage:** `bxtui new <dir> [options]`

| Option | What it does |
|---|---|
| `--template=<name>` | Start from a built-in template. Default with --yes: blank. |
| `--repo=<owner/repo>` | Start from a GitHub repository (owner/repo, owner/repo@branch or its address). |
| `--forgebox=<slug>` | Start from a ForgeBox package. |
| `--target=<kind>` | What the project becomes: native (a Launcher.bx that is compiled to a binary) or module (a BoxLang module, zipped for ForgeBox). Default: native. |
| `--name=<name>` | The name of the app. Default: the name of the folder. |
| `--yes` | Ask nothing: take the defaults. |
| `--no-tui` | Use plain prompts. They are the only kind there is, so this changes nothing yet. |
| `--force` | Replace files that already exist. |

**Examples:** `bxtui new habits --template=counter`, `bxtui new habits`, `bxtui new habits --template=todo --target=native`, `bxtui new habits --target=module`, `bxtui new habits --repo=owner/repo`, `bxtui new habits --yes`

Built-in templates: `blank`, `counter`, `dashboard`, `todo`, `wizard`. A native project has an Application.bx, a Launcher.bx and the app folders in its root; a module project has a ModuleConfig.bx and a box.json instead of the Application.bx. The apps `new` writes run on the JVM and as native binaries; this command runs on the JVM.

<!-- /cli:new -->

### `examples`

Lists the examples that are templates, shows one, or copies one out with `--copy`. The copy is the example as it is in the repository, with its `Launcher.bx`, `Application.bx` and `tour.txt`.

<!-- cli:examples -->
**Usage:** `bxtui examples [name] [options]`

| Option | What it does |
|---|---|
| `--copy=<dir>` | Copy the example into this folder. |
| `--force` | Copy into a folder that is not empty. |
| `--json` | Print the list as JSON. |

**Examples:** `bxtui examples`, `bxtui examples counter`, `bxtui examples counter --copy=counter-example`

The examples that are templates of `new`: counter, dashboard, todo and wizard.

<!-- /cli:examples -->

### `doctor`

Checks the environment and prints a fix for each problem: BoxLang 1.20 or newer, that the module loads, that `matchbox` is on the PATH, the size of the terminal and whether it has 24 bit color. Exit code 2 when a check fails; a warning does not fail.

<!-- cli:doctor -->
**Usage:** `bxtui doctor [options]`

| Option | What it does |
|---|---|
| `--json` | Print the checks as JSON. |

**Examples:** `bxtui doctor`, `bxtui doctor --json`

Read-only. Exit code 2 when a check fails; warnings do not change it.

<!-- /cli:doctor -->

### `completions`

Prints the tab completion script of a shell. The scripts are made by `tools/generate-completions.bxs` and kept in `completions/`; zsh loads the bash script. The module installer copies the bash script when it installs the module (`boxlang.completions` in `box.json`). For another shell, load the script by hand:

```bash
# bash or zsh: add to ~/.bashrc or ~/.zshrc
source <(bxtui completions bash)
# fish
bxtui completions fish > ~/.config/fish/completions/bxtui.fish
# PowerShell: add to $PROFILE
bxtui completions powershell | Out-String | Invoke-Expression
```

<!-- cli:completions -->
**Usage:** `bxtui completions [bash|zsh|fish|powershell]`

**Examples:** `bxtui completions bash`, `bxtui completions zsh`, `bxtui completions fish`, `bxtui completions powershell`

Without a shell, the shell of $SHELL is used. Redirect the output to the file your shell reads, see the CLI guide. `bxtui` installed with install-bx-module already has bash completion.

<!-- /cli:completions -->

## Build and run

### `run`

Runs the `Launcher.bx` of the current folder in a child BoxLang process that owns the terminal, with the project folder as its working folder and `BXTUI_DEBUG` and `BXTUI_ENGINE` set from the options. A folder without a `Launcher.bx` is not a project: the command says so and names the file. With `--engine=memory` no terminal is needed: one frame is printed.

<!-- cli:run -->
**Usage:** `bxtui run [dir] [options]`

| Option | What it does |
|---|---|
| `--debug` | Debug mode: tui.log, the f12 overlay and hot reload of views. |
| `--engine=<name>` | tambo (the terminal), memory (no terminal, one frame is printed) or auto. Default: auto. |

**Examples:** `bxtui run`, `bxtui run --debug`, `bxtui run examples/counter --engine=memory`

Runs the Launcher.bx of the project (a module project runs as boxlang module:<name>). Press q or ctrl+c to leave the app, unless its keymap says otherwise. The app runs on the JVM here; native binaries are made by `build`.

<!-- /cli:run -->

### `build`

Makes a native binary with `matchbox --target native`. It works on a copy of the project: it bakes the app (compiled views and themes, and `baked/Baked.bx` with the class names), stages a copy of the module in a folder named `bxtui` and runs [MatchBox](https://matchbox.boxlang.io) (RUST) in the copy with `Launcher.bx` as the entry, so nothing generated is left in your project. `--target=module` zips a module project as `<slug>-<version>.zip` and needs no `matchbox`. Without `matchbox` on the PATH the native target stops with exit code 2.

<!-- cli:build -->
**Usage:** `bxtui build [dir] [options]`

| Option | What it does |
|---|---|
| `--target=<kind>` | What to build: native (a binary) or module (a zip for ForgeBox). Default: native. |
| `--output=<name>` | native: the file to write. module: the folder to write the zip in, or a file that ends in .zip. Relative to the project folder. Default: build/<project name> and build/. |
| `--os=<name>` | native only: the operating system to build for: linux, macos, windows or all. Default: this machine. |
| `--arch=<name>` | native only: the processor to build for: x86_64, aarch64 or all. Default: this machine. The pairs MatchBox has a runner for are linux x86_64 and aarch64, macos x86_64 and aarch64, and windows x86_64. |
| `--dry-run` | native only: print what would be built and which MatchBox would be used, and build, download and sign nothing. |
| `--sign` | native only: sign the binaries (macOS: codesign and notarize, Windows: signtool or osslsigncode). The identity comes from environment variables, see the packaging guide. Linux binaries are not signed. |
| `--tests` | module only: put tests/ in the zip. Default: it is left out. |

**Examples:** `bxtui build`, `bxtui build --target=native`, `bxtui build --output=bin/habits`, `bxtui build --os=all --arch=all --output=dist`, `bxtui build --os=macos --arch=aarch64 --sign`, `bxtui build --os=all --arch=all --dry-run`, `bxtui build --target=module`, `bxtui build --target=module --output=dist`, `bxtui build habits --verbose`

native compiles the Launcher.bx of the project with MatchBox: the version the .bvmrc pins (the matchbox on the PATH when it is that version, else one it downloads and checks), or the matchbox on the PATH when there is no .bvmrc; the binary needs no BoxLang, no module folder and no app folder. module zips a project made by `bxtui new --target=module` as <slug>-<version>.zip, and needs nothing else.

<!-- /cli:build -->

### `test`

Runs the TestBox specs in `tests/specs` of the project in this process. TestBox is looked for in `testbox/` and `lib/testbox/` of the project and in the mappings of the runtime; install it with `box install`. `--update-golden` writes the golden screens that the specs compare instead of comparing them.

<!-- cli:test -->
**Usage:** `bxtui test [dir] [options]`

| Option | What it does |
|---|---|
| `--update-golden` | Write the golden screens instead of comparing with them. |
| `--json` | Print the result as JSON. |

**Examples:** `bxtui test`, `bxtui test --update-golden`, `bxtui test habits --json`

Specs are in tests/specs and extend testbox.system.BaseSpec. Install TestBox with `box install`.

<!-- /cli:test -->

### `lint`

Checks an app without drawing it. Every `.bxm` view, layout and component must compile, every view must build, and every key of the keymap and every `x-on` target of a tag must name an action that a handler really has. Each problem is printed as `file:line: message` and the exit code is 1.

<!-- cli:lint -->
**Usage:** `bxtui lint [dir] [options]`

| Option | What it does |
|---|---|
| `--json` | Print the problems as JSON. |

**Examples:** `bxtui lint`, `bxtui lint habits --json`

Exit code 1 when a problem is found.

<!-- /cli:lint -->

### `actions`

Lists every handler action with the keys, buttons and events bound to it and its label in the command palette. It answers "what runs when I press this", and shows actions that nothing is bound to.

<!-- cli:actions -->
**Usage:** `bxtui actions [dir] [options]`

| Option | What it does |
|---|---|
| `--json` | Print the actions as JSON. |

**Examples:** `bxtui actions`, `bxtui actions habits --json`

<!-- /cli:actions -->

## Generate

### `add`

Writes one new file into the app with the conventions of the module: a model extends `bxModules.bxtui.mvc.Model` and calls `super.init()`, a handler is a `class` whose public methods take the context, a view, layout or component is a `.bxm` template, and a theme is a JSON file that extends `default`. It never replaces a file unless you give `--force`.

<!-- cli:add -->
**Usage:** `bxtui add <kind> <name> [options]`

| Option | What it does |
|---|---|
| `--dir=<dir>` | The project folder. Default: the current folder. |
| `--force` | Replace a file that exists. |
| `--json` | Print the file that was written as JSON. |

**Examples:** `bxtui add model habits`, `bxtui add handler habits`, `bxtui add view settings`, `bxtui add theme midnight --force`

Kinds: model, handler, view, layout, component, theme. Run it in a project made by `bxtui new`.

<!-- /cli:add -->

### `themes`

Lists the built in themes and the files of the `themes` folder of the project.

<!-- cli:themes -->
**Usage:** `bxtui themes [dir] [options]`

| Option | What it does |
|---|---|
| `--json` | Print the themes as JSON. |

**Examples:** `bxtui themes`, `bxtui themes habits --json`

<!-- /cli:themes -->

## Record

### `record`

Plays a tour script (the same lines as `tour.txt` of the examples, see the [recorder tool](bxtui-record.md)) on the memory engine and writes the screens as an asciicast v2 file. It uses `Tour`, `TourPlayer` and `Cast`, the code behind `bin/record-examples.sh`, so it needs no terminal and gives the same file on every run.

<!-- cli:record -->
**Usage:** `bxtui record <script> --output=<file.cast> [options]`

| Option | What it does |
|---|---|
| `--output=<file.cast>` | The file to write. Required. |
| `--dir=<dir>` | The project folder with the app. Default: the current folder. |
| `--force` | Replace the file if it exists. |

**Examples:** `bxtui record tour.txt --output=demo.cast`, `bxtui record tours/start.txt --output=docs/start.cast --dir=habits`

The script is a tour: title, size, pace, key, type, wait, press, set, action. See the guide on recording.

<!-- /cli:record -->

### `replay`

Plays an asciicast file in the terminal, at the speed you choose. `--check` only validates the file and prints its size and length.

<!-- cli:replay -->
**Usage:** `bxtui replay <file.cast> [options]`

| Option | What it does |
|---|---|
| `--speed=<n>` | How fast to play: 2 is twice as fast. Default: 1. |
| `--check` | Only check that the file is a valid asciicast and print its size and length. |

**Examples:** `bxtui replay demo.cast`, `bxtui replay demo.cast --speed=2`, `bxtui replay demo.cast --check`

<!-- /cli:replay -->

## Agent files

### `agents`

`agents sync` writes `AGENTS.md`, and with `--agents` also `CLAUDE.md` and `.cursorrules`, with a short guide to the project: its layout, its rules and what it has. The text sits between `<!-- bxtui:agents:start -->` and `<!-- bxtui:agents:end -->`; a later sync replaces only that block and keeps what you wrote around it. A file that exists without the markers is left alone.

There is no `skills` verb. The other Ortus command lines install skills from a registry they own or through an npm tool, and bx-tui has neither, so `agents sync` is the one file an agent reads.

<!-- cli:agents -->
**Usage:** `bxtui agents sync [dir] [options]`

| Action | What it does |
|---|---|
| `sync` | Create or refresh AGENTS.md (and CLAUDE.md, .cursorrules) from the project |

| Option | What it does |
|---|---|
| `--agents=<list>` | Which files: agents (AGENTS.md), claude (CLAUDE.md), cursor (.cursorrules). Default: agents. |
| `--json` | Print the files written as JSON. |

**Examples:** `bxtui agents sync`, `bxtui agents sync habits --agents=agents,claude,cursor`

The text between <!-- bxtui:agents:start --> and <!-- bxtui:agents:end --> is replaced on every sync.

<!-- /cli:agents -->
