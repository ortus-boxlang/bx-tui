---
title: "Timers"
summary: "Timers that the run loop drives."
tags: [api, docbox]
---

# Timers

`mvc.Timers` &middot; Class

Timers that the run loop drives. after() runs a function once and every() runs it again and again. Time moves only when
advance() is called, so timers are deterministic and tests do not sleep.

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `items` | `array` | &mdash; | The timers: structs { id, due, every, handler }. |
| `clock` | `numeric` | &mdash; | The time so far, in milliseconds. |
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
<button type="button" class="bx-filter-chip" :class="{ 'bx-filter-chip-on': k==='private' }" @click="k='private'">Private</button>
</div>


<div x-show="(k==='all'||k==='constructor')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Constructor

<div class="bx-filter-item" data-n="Any init()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init()`

Create the timers at time 0.

- **Returns** The timers.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any after( required numeric milliseconds, required Any handler )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any after( required numeric milliseconds, required Any handler )`

Run a function once after a delay.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `milliseconds` | `numeric` | yes | &mdash; | The delay. |
| `handler` | `Any` | yes | &mdash; | A function with no arguments. |

- **Returns** A handle for cancel().


</div>


<div class="bx-filter-item" data-n="Any every( required numeric milliseconds, required Any handler )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any every( required numeric milliseconds, required Any handler )`

Run a function again and again.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `milliseconds` | `numeric` | yes | &mdash; | The time between runs. |
| `handler` | `Any` | yes | &mdash; | A function with no arguments. |

- **Returns** A handle for cancel().


</div>


<div class="bx-filter-item" data-n="Any cancel( required numeric handle )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any cancel( required numeric handle )`

Stop a timer.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `handle` | `numeric` | yes | &mdash; | The value after() or every() returned. |


</div>


<div class="bx-filter-item" data-n="Any advance( required numeric milliseconds )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any advance( required numeric milliseconds )`

Move time forward and run what is due, in the order of their due times.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `milliseconds` | `numeric` | yes | &mdash; | How far to move. |

- **Returns** True when at least one timer ran.


</div>


<div class="bx-filter-item" data-n="Any count()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any count()`

How many timers are waiting.

- **Returns** A number.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any add( required numeric delay, required numeric every, required Any handler )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any add( required numeric delay, required numeric every, required Any handler )`

Add a timer.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `delay` | `numeric` | yes | &mdash; | The first delay. |
| `every` | `numeric` | yes | &mdash; | The repeat time, 0 for once. |
| `handler` | `Any` | yes | &mdash; | The function. |

- **Returns** The handle.


</div>



</div>


</div>

