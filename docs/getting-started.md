---
title: Getting Started
order: 2
summary: Build the module, draw a first screen, run an example on the JVM and natively, and run the tests.
---

# Getting started

bx-tui is a module for BoxLang. The same code runs on the JVM (`boxlang`) and on native binaries built with [MatchBox](https://matchbox.boxlang.io) (RUST). Nothing is published yet, so you build the module from the repository.

## Requirements

- BoxLang 1.20 or later on the JVM (the declared minimum, the specs also pass on 1.19), with JDK 21 to build
- Optional: a [MatchBox](https://matchbox.boxlang.io) binary, to run the same code natively. The real terminal engine of [MatchBox](https://matchbox.boxlang.io) needs a build with the `tui` feature; the memory engine needs nothing
- Optional: `python3` on Linux or macOS, for the [terminal pane](guides/terminal.md) and the [recorder tool](reference/bxtui-record.md)

## Build the module

```bash
git clone https://github.com/ortus-boxlang/bx-tui
cd bx-tui
./gradlew shadowJar
```

This assembles the module in `build/module`: the BoxLang sources and the jar with the real terminal engine for the JVM.

**On BoxLang** make it resolve as `bxModules.bxtui` with a home folder that links to it:

```bash
mkdir -p /tmp/bxhome/modules
ln -s "$PWD/build/module" /tmp/bxhome/modules/bxtui
export BOXLANG_HOME=/tmp/bxhome
```

**On [MatchBox](https://matchbox.boxlang.io)** pass the folder with `--module`:

```bash
matchbox --module build/module script.bxs
```

## A first screen

`tui()` is the one global function. It starts a session on the right engine: the real terminal when one is attached, otherwise the memory engine, which is what tests use. Save this as `hello.bxs`:

```boxlang
import bxModules.bxtui.core.Style
import bxModules.bxtui.core.Color

app = tui()
result = app.run(
	( frame ) => frame.write( 2, 1, "Hello from bx-tui. Press q.", new Style().bold().foreground( Color::named( "green" ) ) ),
	( event ) => event.type() == "key" && event.keyName() == "q" ? "quit" : ""
)
println( "stopped: " & result.reason )
```

```bash
boxlang hello.bxs
matchbox --module build/module hello.bxs
```

The view function draws into a `Buffer` each frame. The event function sees every key and mouse event and returns `"quit"` to stop. See [Running an app](guides/running-an-app.md) and [Buffer](guides/buffer.md).

## Controls

A screen is usually a tree of controls. Draw one without a terminal and read it back as text:

```boxlang
import bxModules.bxtui.core.Elements
import bxModules.bxtui.core.Interaction
import bxModules.bxtui.core.Buffer

root = Elements::make( "panel", { title : "Hello", border : "rounded" }, [
	Elements::make( "label", { text : "Count: 3", height : 1 } ),
	Elements::make( "button", { label : "Add", height : 1 } )
] )
frame = new Buffer( 24, 5 )
new Interaction( root ).draw( frame )
println( frame.toText( true ) )
```

```text
╭─ Hello ──────────────╮
│Count: 3              │
│[ Add ]               │
│                      │
╰──────────────────────╯
```

Write the same tree as tags in a view and the app folder takes care of models, actions and keys. The guides on [controls](reference/controls.md), [views](guides/views.md), [models and the store](guides/mvc.md), [conventions](guides/conventions.md) and [actions](guides/actions.md) go in that order.

## Run an example

Nine small apps live in `examples/`: a counter, a todo list, a dashboard, a wizard, a terminal pane, a chat, a settings screen, a system monitor (bxtop) and a minesweeper game. Each runs on both runtimes:

```bash
boxlang examples/counter/Launcher.bx
matchbox --module build/module examples/counter/Launcher.bx
```

See [Examples](guides/examples.md) for what each shows. Press `ctrl+c` to leave any app.

## Run the tests

```bash
src/test/install-testbox.sh
src/test/run.sh                       # TestBox specs on BoxLang, parity scripts on both runtimes
MATCHBOX=/path/to/matchbox src/test/run.sh all
```

`run.sh` needs `build/module`. It also runs the `.bxm` templates against golden screens and, with `python3`, a smoke test in a real pseudo-terminal. See [Testing](guides/testing.md).

## Where to go next

- [Guides](guides/index.md): every guide, in reading order
- [Migrating from TuiKit](guides/migrating.md), for BxOS and bx-agents
- [The recorder tool](reference/bxtui-record.md)
- [Design](project/design.md), the plan every milestone follows
- [API reference](api/index.md)
