---
title: "Counter"
summary: "The actions of the counter example."
tags: [api, docbox]
---

# Counter

`cli.bundle.counter.handlers.Counter` &middot; Class

The actions of the counter example. Every public method is an action named counter.<method>, so a key, a button and
the command palette all reach the same code.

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

<div class="bx-filter-item" data-n="Any increment( Any context )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any increment( Any context )`

Counts up by the step. A toast marks every milestone, as set in config/Tui.bx.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `context` | `Any` | no | &mdash; | The call context. |


</div>


<div class="bx-filter-item" data-n="Any decrement( Any context )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any decrement( Any context )`

Counts down by the step.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `context` | `Any` | no | &mdash; | The call context. |


</div>


<div class="bx-filter-item" data-n="Any step( Any context )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any step( Any context )`

Changes the step.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `context` | `Any` | no | &mdash; | The call context. |


</div>


<div class="bx-filter-item" data-n="Any reset( Any context )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any reset( Any context )`

Asks before it sets the count back to zero.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `context` | `Any` | no | &mdash; | The call context. |


</div>


<div class="bx-filter-item" data-n="Any theme( Any context )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any theme( Any context )`

Switches between the two themes of the example.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `context` | `Any` | no | &mdash; | The call context. |


</div>


<div class="bx-filter-item" data-n="Any help( Any context )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any help( Any context )`

Opens a window that lists the keys. Press escape or click the x to close it.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `context` | `Any` | no | &mdash; | The call context. |


</div>


<div class="bx-filter-item" data-n="Any closeHelp( Any context )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any closeHelp( Any context )`

Closes the top window. The help window binds escape to this.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `context` | `Any` | no | &mdash; | The call context. |


</div>



</div>


</div>

