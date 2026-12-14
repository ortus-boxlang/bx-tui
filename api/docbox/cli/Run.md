---
title: "Run"
summary: "`run` starts the app of a folder on the BoxLang JVM."
tags: [api, docbox]
---

# Run

`cli.Run` &middot; Class

`run` starts the app of a folder on the BoxLang JVM.

A project made by `new` has a `run.bxs`: that script is the way the app starts (it may start a timer or read saved
state), so `run` runs it in a child BoxLang process that owns the terminal, with the folder as its working folder. A folder with
only the app folders (`config/Tui.bx`, `models/` ...), such as an example of this repository, has no script: `run` makes the
app itself (see AppHost) and runs its `main` view.

`--debug` is the debug mode of the module: the log (`tui.log`), the `f12` overlay and hot reload of views, components,
layouts and themes. `--engine` picks the engine: `tambo` (the real terminal), `memory` (no terminal: one frame is drawn and
printed) or `auto`. The script reads the choices from the environment variables `BXTUI_DEBUG` and `BXTUI_ENGINE`, which this
verb sets, so `boxlang run.bxs` works with the same two variables.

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
<button type="button" class="bx-filter-chip" :class="{ 'bx-filter-chip-on': k==='private' }" @click="k='private'">Private</button>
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


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Struct runScript( required string folder, required string engine )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct runScript( required string folder, required string engine )`

Runs run.bxs in a child process that owns the terminal.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `folder` | `string` | yes | &mdash; | The project folder. |
| `engine` | `string` | yes | &mdash; | The engine name of the module. |

- **Returns** { exitCode, message }


</div>


<div class="bx-filter-item" data-n="Struct runApp( required Any host, required string folder, required string engine )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct runApp( required Any host, required string folder, required string engine )`

Makes the app of a folder with no run.bxs and runs its main view.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `host` | `Any` | yes | &mdash; | The AppHost. |
| `folder` | `string` | yes | &mdash; | The folder. |
| `engine` | `string` | yes | &mdash; | The engine name of the module. |

- **Returns** { exitCode, message }


</div>



</div>


</div>

