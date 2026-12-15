---
title: "Model"
summary: "The base class of a reactive model."
tags: [api, docbox]
---

# Model

`mvc.Model` &middot; Class

The base class of a reactive model. A model holds state and domain logic, and every write to its variables, to a
struct or array inside them, counts as a change. The store marks the app dirty on a change and the next frame redraws.

Example:

  class extends="bxModules.bxtui.mvc.Model" {
      function init() {
          super.init();
          variables.count = 0;
          return this;
      }
      function increment() { variables.count++; }
      function busiest() { return cached( "busiest", () => ... ); }
  }

A class that cannot extend can use the tracker by composition: create a Reactive and call watch( variables ).
The store only needs the four methods version(), touch(), onChange() and cached().

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `reactive` | `any` | &mdash; | The tracker of this model. |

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

Start tracking the variables scope. A subclass calls super.init() first.

- **Returns** The model.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any shallow( required string keys )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any shallow( required string keys )`

Track variables by assignment only: a new value counts as a change, but the structs and arrays inside it are not
watched. Call it in init() for a big value that the model replaces whole, such as the rows of a table.

Example:

  super.init();
  shallow( "rows" );

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `keys` | `string` | yes | &mdash; | A comma separated list of variable names. |


</div>


<div class="bx-filter-item" data-n="Any version()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any version()`

The number of changes so far.

- **Returns** A number that only grows.


</div>


<div class="bx-filter-item" data-n="Any touch()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any touch()`

Count a change by hand, after arrayClear(), arrayPop() or arrayDelete().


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

A value computed again only after a change.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The cache name. |
| `producer` | `Any` | yes | &mdash; | A function with no arguments. |

- **Returns** The value.


</div>



</div>


</div>

