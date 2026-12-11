---
title: "Events"
summary: "A small named event registry."
tags: [api, docbox]
---

# Events

`mvc.Events` &middot; Class

A small named event registry. Handlers run in the order they were added. A handler that returns true stops the
handlers after it. Context.on, emit and announce use it, and the extension events of extensions.md reuse the rule.

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `handlers` | `struct` | &mdash; | Handlers by event name: arrays of { id, handler }. |
| `next` | `numeric` | &mdash; | The next handle number. |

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

<div class="bx-filter-item" data-n="Any init()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init()`

Create an empty registry.

- **Returns** The registry.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any on( required string name, required Any handler )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any on( required string name, required Any handler )`

Add a handler.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The event name. |
| `handler` | `Any` | yes | &mdash; | A function that takes the data struct. |

- **Returns** A handle that off() takes.


</div>


<div class="bx-filter-item" data-n="Any off( required numeric handle )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any off( required numeric handle )`

Remove a handler.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `handle` | `numeric` | yes | &mdash; | The value on() returned. |


</div>


<div class="bx-filter-item" data-n="Any fire( required string name, struct data = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any fire( required string name, struct data = {} )`

Run the handlers of an event.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The event name. |
| `data` | `struct` | no | `{}` | The data struct handlers receive. |

- **Returns** True when a handler stopped the rest by returning true.


</div>



</div>


</div>

