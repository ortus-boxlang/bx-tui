---
title: "Store"
summary: "The application wide state container."
tags: [api, docbox]
---

# Store

`mvc.Store` &middot; Class

The application wide state container. It holds the models by name and a reactive struct for plain values, and it
knows whether anything changed since the last frame.

Example:

  store = new Store();
  store.register( "counter", counterModel );
  store.state.title = "Monitor";
  store.dirty();     // true
  store.clean();

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `models` | `struct` | &mdash; | The models by lower case name. |
| `isDirty` | `boolean` | &mdash; | True when something changed since clean(). |
| `listeners` | `array` | &mdash; | Functions called on any change in any model or in the state. |
| `tracker` | `any` | &mdash; | The tracker of the state struct. |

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

Starts with no models and a reactive state struct. state is a public key on this (store.state), not a property.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any register( required string name, required Any model )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any register( required string name, required Any model )`

Add a model and watch it.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The name views and actions use. |
| `model` | `Any` | yes | &mdash; | An object with version(), touch(), onChange() and cached(): a Model, or a class that uses a Reactive. |

- **Returns** This store, to chain.
- **@throws** InvalidModel When the object does not have onChange().


</div>


<div class="bx-filter-item" data-n="Any model( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any model( required string name )`

A model by name.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The model name. |

- **Returns** The model.
- **@throws** UnknownModel When no model has that name.


</div>


<div class="bx-filter-item" data-n="Any has( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any has( required string name )`

Whether a model is registered.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The model name. |

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any names()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any names()`

The model names, sorted.

- **Returns** An array of names.


</div>


<div class="bx-filter-item" data-n="Any changed( required string source, required Any key, Any newValue, Any oldValue )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any changed( required string source, required Any key, Any newValue, Any oldValue )`

Record a change from a model or from the state, and tell the listeners. Models call this through their listener.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `source` | `string` | yes | &mdash; | The model name, or "state". |
| `key` | `Any` | yes | &mdash; | The key that changed. |
| `newValue` | `Any` | no | &mdash; | The new value. |
| `oldValue` | `Any` | no | &mdash; | The old value. |


</div>


<div class="bx-filter-item" data-n="Any onChange( required Any listener )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any onChange( required Any listener )`

Call a function on every change anywhere in the store.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `listener` | `Any` | yes | &mdash; | A function that takes ( source, key, newValue, oldValue ). |


</div>


<div class="bx-filter-item" data-n="Any version()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any version()`

The sum of the versions of the state and every model, which grows with every change.

- **Returns** A number.


</div>


<div class="bx-filter-item" data-n="Any dirty()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any dirty()`

Whether anything changed since clean().

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any clean()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any clean()`

Say the frame was drawn.


</div>


<div class="bx-filter-item" data-n="Any markDirty()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any markDirty()`

Mark the store dirty without a change, so the next frame redraws.


</div>



</div>


</div>

