---
title: "Run"
summary: "`run` starts the app of a folder on the BoxLang JVM."
tags: [api, docbox]
---

# Run

`cli.Run` &middot; Class

`run` starts the app of a folder on the BoxLang JVM.

A project has a `Launcher.bx` next to its `Application.bx` and its app folders: that file is the entry of the app (it may start
a timer or read saved state), so `run` runs it in a child BoxLang process that owns the terminal, with the project folder as
its working folder. It is the same file that `build` compiles into a native binary. A folder without a `Launcher.bx` is not a
project: `run` says so and names the file.

`--debug` is the debug mode of the module: the log (`tui.log`), the `f12` overlay and hot reload of views, components,
layouts and themes. `--engine` picks the engine: `tambo` (the real terminal), `memory` (no terminal: one frame is drawn and
printed) or `auto`. The Launcher reads the choices from the environment variables `BXTUI_DEBUG` and `BXTUI_ENGINE`, which this
verb sets, so `boxlang Launcher.bx` works with the same two variables.

## Annotations

- `@extends` BaseVerb

<style>
.bx-filter-toolbar { display: flex; flex-wrap: wrap; align-items: center; gap: 0.5rem; margin: 1.5rem 0; }
.bx-filter-search { flex: 1 1 12rem; min-width: 8rem; padding: 0.4rem 0.75rem; border: 1px solid var(--bxsites-border); border-radius: 999px; background: var(--bxsites-bg); color: var(--bxsites-text); font-size: 0.9rem; }
.bx-filter-chip { padding: 0.35rem 0.9rem; border: 1px solid var(--bxsites-border); border-radius: 999px; background: transparent; color: var(--bxsites-muted); font-size: 0.85rem; cursor: pointer; transition: all 0.15s ease; }
.bx-filter-chip:hover { border-color: var(--bxsites-accent); color: var(--bxsites-text); }
.bx-filter-chip.bx-filter-chip-on { background: var(--bxsites-accent); border-color: var(--bxsites-accent); color: var(--bxsites-bg); }
</style>

<div class="bx-filter" x-data="{ q: '', k: 'all' }">

<div class="bx-filter-toolbar">
<input type="search" class="bx-filter-search" x-model="q" placeholder="Search...">
<button type="button" class="bx-filter-chip" :class="{ 'bx-filter-chip-on': k==='all' }" @click="k='all'">All</button>
<button type="button" class="bx-filter-chip" :class="{ 'bx-filter-chip-on': k==='public' }" @click="k='public'">Public</button>
</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Struct meta()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct meta()`

What this verb is: read by the dispatcher, the help, the completions and the reference page.


</div>


<div class="bx-filter-item" data-n="Any handle()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any handle()`

- **Returns** { exitCode, message }


</div>



</div>


</div>

