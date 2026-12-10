---
title: "Controls"
summary: "The registry of controls."
tags: [api, docbox]
---

# Controls

`core.Controls` &middot; Class

The registry of controls. A control is found by the element type, so a plugin adds a control by registering it. A
new registry is empty: Controls::standard() gives one with every core control.

Example:

  controls = Controls::standard();
  controls.register( new MyGauge() );
  controls.get( "button" );

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `registry` | `struct` | &mdash; | The controls by element type. |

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

<div class="bx-filter-item" data-n="Any register( required Any control, array aliases = [] )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any register( required Any control, array aliases = [] )`

Add a control under its name and any aliases.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `control` | `Any` | yes | &mdash; | The control. It follows the Control interface. |
| `aliases` | `array` | no | `[]` | Other element types that use the same control. |

- **Returns** This registry, to chain.


</div>


<div class="bx-filter-item" data-n="Any get( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any get( required string name )`

The control for an element type.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The element type. |

- **Returns** The control.
- **@throws** UnknownControl When no control has that name.


</div>


<div class="bx-filter-item" data-n="Any has( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any has( required string name )`

Whether a control is registered.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The element type. |

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any names()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any names()`

The registered element types, sorted.

- **Returns** An array of names.


</div>


<div class="bx-filter-item" data-n="Any standard()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any standard()`

A registry with every core control.

- **Returns** A Controls.


</div>


<div class="bx-filter-item" data-n="Any catalog()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any catalog()`

The core controls: the class name in controls/ and the extra element types it answers to.

- **Returns** An array of structs { class, aliases }.


</div>


<div class="bx-filter-item" data-n="Any standard()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any standard()`

A registry with every core control.

- **Returns** A Controls.


</div>


<div class="bx-filter-item" data-n="Any catalog()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any catalog()`

The core controls: the class name in controls/ and the extra element types it answers to.

- **Returns** An array of structs { class, aliases }.


</div>



</div>


</div>

