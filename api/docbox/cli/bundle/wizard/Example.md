---
title: "Example"
summary: "Starts the wizard example."
tags: [api, docbox]
---

# Example

`cli.bundle.wizard.Example` &middot; Class

Starts the wizard example. run.bxs and the specs both go through here, so MatchBox, which only creates classes it saw
at compile time, gets its class names from one place.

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

<div class="bx-filter-item" data-n="Any factory( required string className )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any factory( required string className )`

Makes one of the classes of the app.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `className` | `string` | yes | &mdash; | The dotted class name. |

- **Returns** A new instance.


</div>


<div class="bx-filter-item" data-n="Any make( struct options = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any make( struct options = {} )`

Makes the app in debug mode: the log goes to a file, f12 shows the last lines over the screen and a changed view,
component, layout or theme file is loaded again while the app runs.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `options` | `struct` | no | `{}` | engine, width, height, directory (the folder of the app on disk), environment, logFile (empty keeps the log in memory), clock (a function that gives the time stamp of a log line), answers (what ask() gave) and debug (false turns debug mode off). |

- **Returns** An App.


</div>


<div class="bx-filter-item" data-n="Any ask( required Any terminal )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any ask( required Any terminal )`

Asks three questions in the scrollback before the app starts: the project name, the template and whether to open
the wizard. A cancelled question (escape, or input that ran out) makes the whole result cancelled.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `terminal` | `Any` | yes | &mdash; | An inline session from tui( mode = "inline" ). |

- **Returns** A struct { name, template, wizard, cancelled }.


</div>


<div class="bx-filter-item" data-n="Any make( struct options = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any make( struct options = {} )`

Makes the app in debug mode: the log goes to a file, f12 shows the last lines over the screen and a changed view,
component, layout or theme file is loaded again while the app runs.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `options` | `struct` | no | `{}` | engine, width, height, directory (the folder of the app on disk), environment, logFile (empty keeps the log in memory), clock (a function that gives the time stamp of a log line), answers (what ask() gave) and debug (false turns debug mode off). |

- **Returns** An App.


</div>


<div class="bx-filter-item" data-n="Any factory( required string className )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any factory( required string className )`

Makes one of the classes of the app.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `className` | `string` | yes | &mdash; | The dotted class name. |

- **Returns** A new instance.


</div>


<div class="bx-filter-item" data-n="Any ask( required Any terminal )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any ask( required Any terminal )`

Asks three questions in the scrollback before the app starts: the project name, the template and whether to open
the wizard. A cancelled question (escape, or input that ran out) makes the whole result cancelled.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `terminal` | `Any` | yes | &mdash; | An inline session from tui( mode = "inline" ). |

- **Returns** A struct { name, template, wizard, cancelled }.


</div>



</div>


</div>

