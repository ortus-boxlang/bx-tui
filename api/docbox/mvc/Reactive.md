---
title: "Reactive"
summary: "The change tracker behind Model."
tags: [api, docbox]
---

# Reactive

`mvc.Reactive` &middot; Class

The change tracker behind Model. It listens to a struct, an array or a class `variables` scope through
`$bx.registerChangeListener`, counts every change in a version number, follows structs and arrays that are assigned
later, and keeps cached values that are recomputed only when the version moved.

Reads are not observable, so a cached value depends on the whole version, not on the keys it read. Models call
touch() after arrayClear(), arrayPop() and arrayDelete(), which the runtimes do not report.

Example:

  tracker = new Reactive();
  tracker.watch( someStruct );
  tracker.onChange( ( key, newValue, oldValue ) => println( key & " changed" ) );

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `counter` | `numeric` | &mdash; | The number of changes seen so far. |
| `listeners` | `array` | &mdash; | The functions to call on a change. |
| `cache` | `struct` | &mdash; | Cached values by name: { version, value }. |
| `shallowKeys` | `struct` | &mdash; | The keys of the watched target whose new values are not watched inside, as a struct of key to true. |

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

Create a tracker with nothing watched.

- **Returns** The tracker.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any shallow( required string keys )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any shallow( required string keys )`

Track keys of the watched target by assignment only. Assigning a new value still counts as a change, but the structs
and arrays inside the value are not watched, so a write inside it later goes unseen. Use it for a big value that is
replaced whole, such as the rows of a table: watching 500 structs of eight keys costs
about 20 milliseconds on MatchBox and 25 on the JVM, every time the rows are assigned.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `keys` | `string` | yes | &mdash; | A comma separated list of key names. |


</div>


<div class="bx-filter-item" data-n="Any watch( required Any target, numeric depth = 0 )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any watch( required Any target, numeric depth = 0 )`

Start tracking a struct, an array or a class variables scope. Structs and arrays inside it are tracked too.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `target` | `Any` | yes | &mdash; | The value to watch. |
| `depth` | `numeric` | no | `0` | Internal. How deep the walk is, to stop on a value that holds itself. |


</div>


<div class="bx-filter-item" data-n="Any changed( required Any key, Any newValue, Any oldValue, boolean top = false )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any changed( required Any key, Any newValue, Any oldValue, boolean top = false )`

Record a change. The listeners of the runtime call this. A struct or array that was assigned is watched too.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `key` | `Any` | yes | &mdash; | The key or index that changed. |
| `newValue` | `Any` | no | &mdash; | The new value. |
| `oldValue` | `Any` | no | &mdash; | The old value. |
| `top` | `boolean` | no | `false` | True when the key belongs to the target given to watch() itself, where shallow() keys apply. |


</div>


<div class="bx-filter-item" data-n="Any version()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any version()`

The number of changes so far.

- **Returns** A number that only grows.


</div>


<div class="bx-filter-item" data-n="Any touch()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any touch()`

Count a change by hand, for what the runtimes cannot see.


</div>


<div class="bx-filter-item" data-n="Any onChange( required Any listener )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any onChange( required Any listener )`

Call a function on every change.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `listener` | `Any` | yes | &mdash; | A function that takes ( key, newValue, oldValue ). |


</div>


<div class="bx-filter-item" data-n="Any cached( required string name, required Any producer )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any cached( required string name, required Any producer )`

A value that is computed again only after a change.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The cache name. |
| `producer` | `Any` | yes | &mdash; | A function with no arguments that makes the value. |

- **Returns** The cached or new value.


</div>



</div>


</div>

