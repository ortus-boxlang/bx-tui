---
title: "Component"
summary: "A reusable piece of view with its own state: properties that flow down from the parent, local reactive state, events that flow up, and a lifecycle."
tags: [api, docbox]
---

# Component

`mvc.Component` &middot; Class

A reusable piece of view with its own state: properties that flow down from the parent, local reactive state, events
that flow up, and a lifecycle. A component is what <bx:...> tags and layouts compose in M7.

Rules from the design: properties flow down and are read only, events flow up through emit(), the view never changes
state itself and calls an action instead.

Example:

  card = new Component( { title : "CPU" }, parentComponent, app );
  card.state().open = true;
  card.on( "select", ( data ) => ... );
  card.mount();

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `props` | `struct` | &mdash; | The read only properties from the parent. |
| `localState` | `struct` | &mdash; | The local reactive state. |
| `parentComponent` | `any` | &mdash; | The parent Component, or null at the top. |
| `owner` | `any` | &mdash; | The App. |
| `eventRegistry` | `any` | &mdash; | The events of this component, which children emit into. |
| `tracker` | `any` | &mdash; | The tracker of the local state. |
| `isMounted` | `boolean` | &mdash; | True after mount(). |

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

<div class="bx-filter-item" data-n="Any init( struct properties = {}, any parent, any app )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( struct properties = {}, any parent, any app )`

Create a component.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `properties` | `struct` | no | `{}` | The properties from the parent. |
| `parent` | `any` | no | &mdash; | The parent Component. Leave out at the top. |
| `app` | `any` | no | &mdash; | The App. Needed for context(). |

- **Returns** The component.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any properties()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any properties()`

The properties from the parent.

- **Returns** A copy, so the component cannot change what the parent owns.


</div>


<div class="bx-filter-item" data-n="Any state()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any state()`

The local reactive state. Changes mark the app dirty.

- **Returns** The struct.


</div>


<div class="bx-filter-item" data-n="Any parent()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any parent()`

The parent component.

- **Returns** The parent, or null at the top.


</div>


<div class="bx-filter-item" data-n="Any events()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any events()`

The events registry that children emit into.

- **Returns** An Events.


</div>


<div class="bx-filter-item" data-n="Any on( required string name, required Any handler )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any on( required string name, required Any handler )`

Listen for an event a child emitted.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The event name. |
| `handler` | `Any` | yes | &mdash; | A function that takes the data struct. |

- **Returns** A handle.


</div>


<div class="bx-filter-item" data-n="Any emit( required string name, struct data = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any emit( required string name, struct data = {} )`

Tell the parent component. Does nothing at the top.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The event name. |
| `data` | `struct` | no | `{}` | A struct. |


</div>


<div class="bx-filter-item" data-n="Any context()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any context()`

The context of this component.

- **Returns** A Context.
- **@throws** InvalidState When the component was made without an app.


</div>


<div class="bx-filter-item" data-n="Any mount()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any mount()`

Run the lifecycle start once. Override mounted() to do work.


</div>


<div class="bx-filter-item" data-n="Any mounted()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any mounted()`

Called once by mount(). Does nothing here.


</div>


<div class="bx-filter-item" data-n="Any mountedYet()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any mountedYet()`

Whether mount() ran.

- **Returns** True or false.


</div>



</div>


</div>

