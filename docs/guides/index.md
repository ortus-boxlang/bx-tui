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
- [Native binaries](native-binaries.md): bake an app and build it as one MatchBox binary
- [Version files](../reference/version-files.md): `version-snapshot.properties` and `version-latest.properties` on the downloads server
- [The replay gallery](replay-gallery.md): how the recordings of the site are declared, played and recorded again

## Moving to bx-tui and tools

- [Migrating from TuiKit](migrating.md): BxOS function by function, and the terminal code of bx-agents
- [The recorder tool](../reference/bxtui-record.md): `bxtui-record` records, replays and describes terminal sessions; the examples are recorded as casts and GIFs

## Engines

- [TamboUI engine](tamboui.md): the real terminal engine of the JVM
- [ratatui engine](ratatui.md): the real terminal engine of MatchBox

## Working on the module

- [Testing](testing.md): TestBox specs and MatchBox parity scripts
- [Documenting code](documenting.md): the DocBox rules
