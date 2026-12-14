---
title: Learn bx-tui
icon: phosphor-duotone:graduation-cap
order: 3
summary: A 15-lesson hands-on course that builds one terminal app, Habits, from a first screen to a native binary.
description: A 15-lesson hands-on course on bx-tui. You build one terminal app, Habits, from a first screen to a native binary, with models, handlers, bxm views, layouts, forms, charts, themes and tests.
tags: [course, getting-started]
toc: false
---

# Learn bx-tui

Fifteen lessons, one app. You draw a first screen, give it a folder of models, handlers and bxm views, and build **Habits** a lesson at a time: a list of daily habits that you tick off with the keyboard. Along the way it gets a table, charts, a form in a window, a command palette, two themes, tests and, in the last lesson, a native binary.

Every file shown in the lessons was run against the module, and the output you see under a script is the output it printed. Each lesson ends with something to try and a few questions to check yourself. The reference and the guides cover every control in depth. This course is the guided path through them.

!!! info
    Each lesson tracks your progress in this browser, with no account. Visit a lesson and mark it complete, and **Continue where you left off** below picks up where you stopped.

::: course id="bx-tui" :::

## The four parts

| Part | Lessons |
|---|---|
| **Foundations** | Hello terminal, scaffold with `bxtui new`, the frame and the widget tree, rows, columns and grids |
| **MVC** | Models, handlers, bxm views, bindings and events, layouts and components |
| **Polish** | Keymap and command palette, forms and inputs, tables, lists and charts, themes |
| **Ship** | Test with the memory engine, ship a native binary |

## Who this is for

Anyone who writes BoxLang and wants a terminal app with a real structure: state in models, actions in handlers, screens in templates. No experience with terminal programming is needed. You need BoxLang 1.20 or later on the JVM and the module built from the repository, as in [Getting started](../getting-started.md). Lesson 15 uses [MatchBox](https://matchbox.boxlang.io) (RUST) to make the binary.

!!! note
    The `bxtui new` command of lesson 2 is not built yet. The lesson gives the same folders to make by hand, and everything after it works the same.

## What you will have built by the last lesson

Habits: a table of habits with a cursor that you move with the arrow keys, a goal with a progress bar, a gauge, a sparkline and a heat strip, a window with a form to add a habit, a chord and a command palette to start the day again, two themes you switch with a key, a spec that plays the whole app with no terminal, and a baked folder that builds into one native executable.

Ready? Start with [Hello terminal](01-hello-terminal.md).
