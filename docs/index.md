---
title: Home
order: 1
summary: The terminal UI module for BoxLang on the JVM and on MatchBox.
---

# bx-tui

`bx-tui` is the terminal UI module for BoxLang. One design and one API behave the same on the JVM and on native binaries built with [MatchBox](https://github.com/ortus-boxlang/matchbox).

bx-tui has the core types, the engines for a real terminal on the JVM and on MatchBox, an app framework (models, a store, handlers, actions, windows, prompts), controls and tags for views, polyfill controls, a terminal pane, eight example apps and tools. The plan is in the [design](design.md).

## What it has

| Area | Types | Guide |
|---|---|---|
| Core | `Rect`, `Size`, `Color`, `Style`, `Text`, `Cell`, `Buffer`, `Layout` | [Geometry](guides/geometry.md), [Styling](guides/styling.md), [Buffer](guides/buffer.md), [Layout](guides/layout.md) |
| Engines | `MemoryEngine`, `TamboEngine` (JVM), `RatatuiEngine` (MatchBox), `tui()` | [Engines](guides/engines.md), [Running an app](guides/running-an-app.md) |
| Controls | Core, polyfill and tag controls, themes | [Element reference](guides/controls.md), [Polyfill controls](guides/polyfill.md), [Views](guides/views.md), [Themes](guides/themes.md) |
| App framework | Models, store, actions, keymap, windows, prompts, wizard, debug mode | [Models](guides/mvc.md), [Actions](guides/actions.md), [Windows](guides/windows.md), [Prompts](guides/prompts.md), [Debugging](guides/debugging.md) |
| Terminal | `Pty`, `Emulator`, `Input`, `Recorder`, the `terminal` control | [Terminal pane](guides/terminal.md) |
| Examples | Eight apps for both runtimes | [Examples](guides/examples.md) |
| Tools | `bxtui-record`, a TuiKit migration guide | [Recorder](guides/recorder.md), [Migrating from TuiKit](guides/migrating.md) |
| Deferred items | Theme files, tables, new controls, images, raw output, streaming pty | [Deferred items](deferred.md) |

## The rule

BoxLang on the JVM is the reference. When MatchBox behaves differently, MatchBox changes to match, unless the feature can only exist on the JVM. Every behavior is proven by a TestBox spec on BoxLang and a small parity script on MatchBox. See [Testing](guides/testing.md).

## Where to go next

- [Getting started](getting-started.md)
- [Guides](guides/index.md)
- [Examples](guides/examples.md)
- [API reference](api/docbox/index.md)
- [Design](design.md) and [extensions](extensions.md)
- [Contributing](contributing.md)
