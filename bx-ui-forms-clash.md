---
title: bx-ui-forms name clash
order: 22
summary: The result of installing bx-ui-forms next to bx-tui (M1 T11).
---

# bx-ui-forms name clash (M1 T11)

Result of installing `bx-ui-forms` 1.2.2 next to bx-tui on BoxLang 1.19. JVM only, as MatchBox has no bx-ui-forms.

## What bx-ui-forms defines

Components `form`, `input`, `select`, `slider` and `textarea`.

## What happens today

bx-tui M1 defines `window`, `row`, `panel`, `table` and `column`. None of them overlap. A template using `<bx:window>`, `<bx:panel>` and `<bx:input>` together renders the TUI screen and the HTML input, each from its own module.

## What happens if bx-tui adds the same names

Tested by adding bx-tui components named `Input`, `Select`, `TextArea` and `Slider`. The tag goes to one of the two modules with no error and no warning. The winner changed with how the modules were placed in the modules folder (bx-tui won in one layout, bx-ui-forms in another), so it cannot be relied on.

## Decision

- Do not ship bx-tui components named `input`, `select`, `textarea`, `slider` or `form`.
- When bx-tui gets input widgets, give them names that cannot clash, for example `tuiinput`, `tuiselect`, `tuitextarea` and `tuislider`.
- Revisit if bx-ui-forms adds `window`, `row`, `panel`, `table` or `column`.
