---
title: Guides
order: 5
summary: How each part of the module works, in the order to read them.
---

# Guides

Start with [Getting started](../getting-started.md). Lookup pages (controls, themes, keys, configuration, tools) are in the [reference](../reference/index.md). The guides below go from the core types up to whole apps, then to the tools.

## Core

- [Geometry](geometry.md): `Rect` and `Size`
- [Styling](styling.md): `Color`, `Style` and `Ansi`
- [Text and cells](text-and-cells.md): `Text` and `Cell`
- [Buffer](buffer.md): drawing, clipping, wide characters and output
- [Events and keys](../reference/events-and-keys.md): `Event` and `Key`
- [Engines](engines.md): `Engine` and `MemoryEngine`
- [Layout](layout.md): `Constraint` and `Layout::split`
- [Running an app](running-an-app.md): `tui()` and the run loop

## Controls and views

- [Controls](../reference/controls.md): every core control
- [Themes](../reference/themes.md): named styles for controls
- [Polyfill controls](../reference/polyfill-controls.md): text area, number, masked, slider, data grid, tree, date and time, form, markdown, syntax, image
- [Components](components.md): tags that build a view
- [Views](views.md): template views, layouts, components, the closure API

## Apps

- [Models, store and context](mvc.md): reactive models, the store, context, timers, components
- [Conventions](conventions.md): the app folder and the loader
- [Actions and keys](actions.md): actions, key bindings, chords, the palette
- [Windows](windows.md): modals, toasts, drawers, move and resize
- [Prompts and wizard](prompts.md): inline questions and multi step forms
- [Debugging](debugging.md): `tui.log`, the overlay and hot reload
- [Terminal pane](terminal.md): a child process in a pseudo-terminal, the emulator and the recorder
- [Examples](examples.md): eight apps that run on both runtimes
- [Command line](command-line.md): `bxtui` makes, runs, checks, builds and records an app
- [Native binaries](native-binaries.md): bake an app and build it as one [MatchBox](https://matchbox.boxlang.io) (RUST) binary
- [Packaging an app](packaging.md): the two targets, a native binary and a BoxLang module for ForgeBox
- [Version files](../reference/version-files.md): `version-snapshot.properties` and `version-latest.properties` on the downloads server
- [The replay gallery](replay-gallery.md): how the recordings of the site are declared, played and recorded again

## Moving to bx-tui and tools

- [Migrating from TuiKit](migrating.md): BxOS function by function, and the terminal code of bx-agents
- [The recorder tool](../reference/bxtui-record.md): `bxtui-record` records, replays and describes terminal sessions; the examples are recorded as casts and GIFs

## Engines

- [TamboUI engine](tamboui.md): the real terminal engine of the JVM
- [ratatui engine](ratatui.md): the real terminal engine of [MatchBox](https://matchbox.boxlang.io)

## Working on the module

- [Testing](testing.md): TestBox specs and [MatchBox](https://matchbox.boxlang.io) parity scripts
- [Documenting code](documenting.md): the DocBox rules

## What it has

| Area | Types | Guide |
|---|---|---|
| Core | `Rect`, `Size`, `Color`, `Style`, `Text`, `Cell`, `Buffer`, `Layout` | [Geometry](geometry.md), [Styling](styling.md), [Buffer](buffer.md), [Layout](layout.md) |
| Engines | `MemoryEngine`, `TamboEngine` (JVM), `RatatuiEngine` ([MatchBox](https://matchbox.boxlang.io)), `tui()` | [Engines](engines.md), [Running an app](running-an-app.md) |
| Controls | Core, polyfill and tag controls, themes | [Controls](../reference/controls.md), [Polyfill controls](../reference/polyfill-controls.md), [Views](views.md), [Themes](../reference/themes.md) |
| App framework | Models, store, actions, keymap, windows, prompts, wizard, debug mode | [Models](mvc.md), [Actions](actions.md), [Windows](windows.md), [Prompts](prompts.md), [Debugging](debugging.md) |
| Terminal | `Pty`, `Emulator`, `Input`, `Recorder`, the `terminal` control | [Terminal pane](terminal.md) |
| Examples | Eight apps for both runtimes | [Examples](examples.md) |
| Tools | `bxtui-record`, a TuiKit migration guide | [Recorder](../reference/bxtui-record.md), [Migrating from TuiKit](migrating.md) |
| Reference | Controls, themes, events and keys, the `tui()` function, configuration, the recorder tool | [Reference](../reference/index.md) |

## The rule

BoxLang on the JVM is the reference. When [MatchBox](https://matchbox.boxlang.io) behaves differently, [MatchBox](https://matchbox.boxlang.io) changes to match, unless the feature can only exist on the JVM. Every behavior is proven by a TestBox spec on BoxLang and a small parity script on [MatchBox](https://matchbox.boxlang.io). See [Testing](testing.md).
