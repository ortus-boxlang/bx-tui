---
title: "Test"
summary: "`test` runs the TestBox specs of an app (`tests/specs`) in this process, and the golden screens they compare."
tags: [api, docbox]
---

# Test

`cli.Test` &middot; Class

`test` runs the TestBox specs of an app (`tests/specs`) in this process, and the golden screens they compare.

TestBox is looked for in the project (`testbox/`, installed by `box install`, or `lib/testbox/`) and then in the BoxLang
mappings; when it is nowhere the command stops with exit code 2 and says how to install it. The specs of a scaffold build the app
on the memory engine (see AppHost), so they need no terminal.

`--update-golden` makes `Golden::check` write the screen instead of comparing, for every golden file the specs name, so
a screen you changed on purpose becomes the new golden screen. Read the diff before you commit it.

Exit code 0 when every spec passes, 1 when one fails or errors, 2 when TestBox is missing.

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

- **Returns** { exitCode, message, result }


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Struct locateTestBox( required string folder )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct locateTestBox( required string folder )`

Looks for TestBox: in the project, then where the runtime already finds it.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `folder` | `string` | yes | &mdash; | The project folder. |

- **Returns** A struct { found, folder }; folder is empty when the runtime already has a testbox mapping.


</div>


<div class="bx-filter-item" data-n="Array failuresOf( required Any results )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array failuresOf( required Any results )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `results` | `Any` | yes | &mdash; | The TestBox results object. |

- **Returns** An array of { bundle, suite, spec, status, message } for every spec that failed or errored.


</div>



</div>


</div>

