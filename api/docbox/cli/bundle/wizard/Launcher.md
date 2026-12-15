---
title: "Launcher"
summary: "The entry of wizard."
tags: [api, docbox]
---

# Launcher

`cli.bundle.wizard.Launcher` &middot; Class

The entry of wizard. `bxtui run`, `boxlang Launcher.bx` and a native binary made by `bxtui build` all start it.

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

<div class="bx-filter-item" data-n="Any main( Any args )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any main( Any args )`

Starts the app and runs its main view. Without a terminal (a pipe, CI) the memory engine draws one frame, and it is printed.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `args` | `Any` | no | &mdash; | The arguments of the command line. The app takes none. |


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any ask( required Any terminal )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any ask( required Any terminal )`

Asks three questions in the scrollback before the app starts: the project name, the template and whether to open the wizard.
A cancelled question (escape, or input that ran out) makes the whole result cancelled, so a pipe or CI skips the preset.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `terminal` | `Any` | yes | &mdash; | An inline session from tui( mode = "inline" ). |

- **Returns** A struct { name, template, wizard, cancelled }.


</div>


<div class="bx-filter-item" data-n="Any bakedApp()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any bakedApp()`

What `bxtui build` baked into the binary: the classes and the compiled views. When nothing is baked the app runs from its
folder, with the classes of `classes()`.

- **Returns** A struct { factory, manifest }, or a struct with the factory of `classes()` only.


</div>


<div class="bx-filter-item" data-n="Any classes( required string className )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any classes( required string className )`

Makes one of the classes of the app. MatchBox (RUST) only creates classes it saw at compile time, so they are named here;
the JVM would find them by their names alone.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `className` | `string` | yes | &mdash; | The class name, relative to this folder. |

- **Returns** A new instance.


</div>



</div>


</div>

