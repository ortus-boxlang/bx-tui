---
title: "Palette"
summary: "The command palette: a search box over the registered actions."
tags: [api, docbox]
---

# Palette

`mvc.Palette` &middot; Class

The command palette: a search box over the registered actions. Type to filter by label, group or name, move with up and
down, press enter to run the selected action and escape to leave.

The palette keeps its own state. A window shows it through content(), and the App gives it the key events while it is open.

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `registry` | `any` | &mdash; | The Actions the palette lists. |
| `queryText` | `string` | &mdash; | The text typed to filter the list. |
| `position` | `numeric` | &mdash; | The selected row, counted from 1. |
| `rows` | `numeric` | &mdash; | How many rows the list shows at most. |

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

<div class="bx-filter-item" data-n="Any init( required Any actions, numeric rows = 6 )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( required Any actions, numeric rows = 6 )`

Starts empty.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `actions` | `Any` | yes | &mdash; | The Actions registry to list. |
| `rows` | `numeric` | no | `6` | How many matches to show at once. |


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any query()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any query()`

The text typed so far.


</div>


<div class="bx-filter-item" data-n="Any matches( required Any context )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any matches( required Any context )`

The actions that match the query and may run now, best first: a label that starts with the query, then any other match.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `context` | `Any` | yes | &mdash; | The context given to the when conditions. |

- **Returns** An array of { name, label, group }.


</div>


<div class="bx-filter-item" data-n="Any selected()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any selected()`

The position of the selected match, counted from 1.


</div>


<div class="bx-filter-item" data-n="Any handleKey( required Any event, required Any context )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any handleKey( required Any event, required Any context )`

Handles one key event.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `event` | `Any` | yes | &mdash; | A key Event. |
| `context` | `Any` | yes | &mdash; | The context given to the when conditions. |

- **Returns** { status, action }. status is run (action says which), cancel or none.


</div>


<div class="bx-filter-item" data-n="Any content( required Any context )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any content( required Any context )`

The element tree the palette window shows: the query row and the visible matches.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `context` | `Any` | yes | &mdash; | The context given to the when conditions. |


</div>



</div>


</div>

