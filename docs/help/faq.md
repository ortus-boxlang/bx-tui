---
title: FAQ
order: 2
summary: Short answers about runtimes, colors, tests, tags, windows and native binaries.
---

# FAQ

## What is bx-tui?

A terminal UI module for BoxLang. One design and one API run on the JVM (`boxlang`) and on native binaries built with [MatchBox](https://matchbox.boxlang.io) (RUST). See [Getting started](../getting-started.md).

## Which BoxLang version do I need?

BoxLang 1.20 or later on the JVM is the declared minimum, and the specs also pass on 1.19. Building the module needs JDK 21. A [MatchBox](https://matchbox.boxlang.io) binary is optional. The real terminal engine of [MatchBox](https://matchbox.boxlang.io) needs a build with the `tui` feature, and the memory engine needs nothing.

## Is the module published?

The module is built from the repository (`./gradlew shadowJar`, see [Getting started](../getting-started.md)). The example app `bxtop` is published as a native binary for Linux, macOS and Windows, see [Native binaries](../guides/native-binaries.md#published-binaries).

## Which engine does `tui()` use?

With `engine = "auto"` it picks the real terminal engine of the runtime when the process is attached to a terminal (TamboUI on the JVM, ratatui on [MatchBox](https://matchbox.boxlang.io)), and the memory engine otherwise. Tests use `engine = "memory"`. See [Running an app](../guides/running-an-app.md) and [Engines](../guides/engines.md).

## Can I test an app without a terminal?

Yes. The memory engine keeps the screen in memory, takes keys with `engine.send( "ctrl+k" )` and gives the screen back as text, so the same screens work in specs, golden files and recordings. See [Testing](../guides/testing.md).

## How do I leave an app?

`ctrl+c` always stops the run loop. An app can add its own keys, for example `q`, with an action or the event function. See [Running an app](../guides/running-an-app.md).

## How do I turn colors off?

Set the `NO_COLOR` environment variable, or pass `tui( color = "none" )`. Other values are `truecolor`, `256` and `16`. See [Configuration](../reference/configuration.md).

## Does it work on Windows?

The core, the memory engine, recordings and scripted sessions work. Windows Terminal is detected for truecolor and Unicode. The terminal pane has no live pseudo-terminal on Windows (`Pty::available()` is false), and the legacy console is not a target. The native `bxtop` binary is built for Windows x86_64 but has not been run on Windows yet. See [Windows support](troubleshooting.md#windows-macos-and-linux).

## Why does the terminal pane or the recorder need python3?

Neither runtime opens a pseudo-terminal, so both start a small Python 3 helper. `Pty::available()` is false when `python3` is missing. See [Terminal pane](../guides/terminal.md).

## Do the tags clash with other modules?

Tag names share one namespace with core and other modules. bx-tui tags do not collide with the core components, and they were checked against bx-ui-forms. bx-tui does not ship tags named `input`, `select`, `textarea`, `slider` or `form` for that reason. See the note on tag names in the [design](../project/design.md).

## Why does `@click` or `:rows` not work in a view on BoxLang?

BoxLang 1.19 does not parse `:name` and `@name` attributes in tags. `ViewCompiler` rewrites them before the template runs, so both forms work in views. The portable forms are `x-on:click` and `x-bind:rows`. See [Views](../guides/views.md).

## Can an app run as one native binary?

Yes. The baker writes the compiled templates and theme files into the app, and [MatchBox](https://matchbox.boxlang.io) builds one binary. See [Native binaries](../guides/native-binaries.md).

## How do I record an app for the docs?

Write a tour file and run `bin/record-examples.sh NAME`. See [The replay gallery](../guides/replay-gallery.md) and [bxtui-record](../reference/bxtui-record.md).

## Where are the release notes?

In [Release notes](release-notes.md).

## Where do I ask something that is not here?

See [Getting help](getting-help.md).
