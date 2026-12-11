---
title: Home
order: 1
summary: The terminal UI module for BoxLang on the JVM and on MatchBox.
---

# bx-tui

`bx-tui` is the terminal UI module for BoxLang. One design and one API behave the same on the JVM and on native binaries built with [MatchBox](https://github.com/ortus-boxlang/matchbox).

!!! note "Status: milestone M1"
    The core types are built and tested: geometry, colors, styles, text measurement, cells, and the cell buffer with text, ANSI and diff output. Layout, input, the engines and the `tui()` function are next. See the [M1 plan](m1.md).

## What exists today

| Area | Types | Guide |
|---|---|---|
| Geometry | `Rect`, `Size` | [Geometry](guides/geometry.md) |
| Styling | `Color`, `Style`, `Ansi` | [Styling](guides/styling.md) |
| Text and cells | `Text`, `Cell` | [Text and cells](guides/text-and-cells.md) |
| Drawing | `Buffer` | [Buffer](guides/buffer.md) |
| Terminal | `Pty`, `Emulator`, `Input`, `Recorder`, the `terminal` control | [Terminal pane](guides/terminal.md) |
| Deferred items | Theme files, tables, new controls, images, raw output, streaming pty | [Deferred items](deferred.md) |

## The rule

BoxLang on the JVM is the reference. When MatchBox behaves differently, MatchBox changes to match, unless the feature can only exist on the JVM. Every behavior is proven by a TestBox spec on BoxLang and a small parity script on MatchBox. See [Testing](guides/testing.md).

## Where to go next

- [Getting started](getting-started.md)
- [API reference](api/docbox/index.md)
- [Design](design.md) and [extensions](extensions.md)
- [Contributing](contributing.md)
