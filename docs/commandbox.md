---
title: CommandBox
order: 4
summary: What bx-tui can do for CommandBox modules today, what is only likely to work, and how to find out.
---

# bx-tui and CommandBox

CommandBox modules often print long progress lists, tables and prompts. bx-tui could give them real screens: panels, tables, gauges, forms and a wizard. This page says what is known and what is not. It stays short on purpose, because most of the integration has not been tried yet.

## What is true today

- bx-tui is a BoxLang module (`"type": "boxlang-modules"` in its `box.json`). Its own build and test tasks use CommandBox with the `commandbox-boxlang` and TestBox packages, as the `devDependencies` of `box.json` show.
- The memory engine needs no terminal. It draws a view tree into a buffer and you read the buffer back as text, so any BoxLang code, including a command that runs on BoxLang, can render a layout, a table or a gauge as plain lines. [Getting started](getting-started.md) has a complete example (`Elements`, `Interaction`, `Buffer.toText()`), and the module's own specs use the same path.
- The JVM engine (`TamboEngine`) and the native engine take over a real terminal: raw input, the alternate screen and mouse events. See [Engines](guides/engines.md).

## What has not been tried

- An interactive bx-tui app started from inside the CommandBox shell. CommandBox owns the console while a command runs, so a full screen app needs to share or take the terminal. Nobody has checked whether that works with `TamboEngine`, and this repository has no test for it.
- A CommandBox command that starts a bx-tui app in its own process (`boxlang app.bxs`, or a native binary such as bxtop) and waits for it. It should work like any external program, but it is untested too.
- Installing the module into a CommandBox-hosted BoxLang with `box install`. The package metadata is there, whether the install works end to end has not been confirmed.

## How to find out

Try the smallest thing first and keep the result:

1. In a CommandBox module that runs on BoxLang, render a view to text with the memory engine and print the lines. This should work.
2. Start one of the [examples](guides/examples.md) in a separate process from a command and check that keys, resize and exit leave the console in a good state.
3. Only then try a full screen app inside the CommandBox shell.

If you try one of these, please [open an issue](https://github.com/ortus-boxlang/bx-tui/issues) with the CommandBox and BoxLang versions and what happened. Once a CommandBox example runs in CI it will get a recording in the [gallery](gallery.md).
