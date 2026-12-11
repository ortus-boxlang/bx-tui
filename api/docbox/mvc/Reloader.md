---
title: "Reloader"
summary: "Hot reload for views, layouts and components."
tags: [api, docbox]
---

# Reloader

`mvc.Reloader` &middot; Class

Hot reload for views, layouts and components. It watches the template files the ViewRenderer has used and, when one
changes on disk, marks the store dirty so the next frame rebuilds the view. The renderer compiles a template again
because its stamp changed. State is kept: it lives in the store, the components and the control ids, not in the
element tree.

It does not use a thread or a timer of its own. The run loop calls advance( ms ) every frame, so it follows the loop
clock and a test can move time by hand.

  reloader = new Reloader( renderer, store, log, { interval : 500 } );
  reloader.advance( 600 );   // true when a file changed

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `renderer` | `any` | &mdash; | The ViewRenderer whose files are watched. |
| `store` | `any` | &mdash; | The Store to mark dirty. |
| `log` | `any` | &mdash; | The DebugLog. |
| `interval` | `numeric` | &mdash; | Milliseconds between two polls. |
| `enabled` | `boolean` | &mdash; | False makes advance() do nothing. |
| `elapsed` | `numeric` | &mdash; | Milliseconds since the last poll. |
| `stamps` | `struct` | &mdash; | The stamp of each watched file when it was last seen. |
| `count` | `numeric` | &mdash; | How many reloads happened. |
| `themeFiles` | `any` | &mdash; | The ThemeFiles whose files are watched too, or null. |
| `primed` | `boolean` | &mdash; | False until the first poll has recorded the files that exist. |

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
<button type="button" class="bx-filter-chip" :class="{ 'bx-filter-chip-on': k==='constructor' }" @click="k='constructor'">Constructor</button>
<button type="button" class="bx-filter-chip" :class="{ 'bx-filter-chip-on': k==='public' }" @click="k='public'">Public</button>
</div>


<div x-show="(k==='all'||k==='constructor')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Constructor

<div class="bx-filter-item" data-n="Any init( required Any renderer, required Any store, required Any log, struct options = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( required Any renderer, required Any store, required Any log, struct options = {} )`

Create a reloader.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `renderer` | `Any` | yes | &mdash; | The ViewRenderer. |
| `store` | `Any` | yes | &mdash; | The Store. |
| `log` | `Any` | yes | &mdash; | The DebugLog. |
| `options` | `struct` | no | `{}` | interval (milliseconds between polls, 500) and enabled (true). |

- **Returns** The new Reloader.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any advance( required numeric ms )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any advance( required numeric ms )`

Move the clock. Polls the files when the interval has passed.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `ms` | `numeric` | yes | &mdash; | Milliseconds since the last call. |

- **Returns** True when a file changed and a reload was asked for.


</div>


<div class="bx-filter-item" data-n="Any poll()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any poll()`

Compare the stamps of the watched files with the ones seen before. The first sight of a file only records it.

- **Returns** True when a known file changed or disappeared.


</div>


<div class="bx-filter-item" data-n="Any reloads()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any reloads()`

How many reloads happened.

- **Returns** A number.


</div>



</div>


</div>

