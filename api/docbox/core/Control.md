---
title: "Control"
summary: "The contract every control follows: the box, the button, the table and every control that M4 to M8 add."
tags: [api, docbox]
---

# Control

`core.Control` &middot; Interface

The contract every control follows: the box, the button, the table and every control that M4 to M8 add. A control
draws one element of the tree into a Buffer and answers keys and mouse. It keeps no state of its own: what changes
(cursor, scroll offset, selection, open or closed) lives in a state struct that Interaction keeps for each element,
so a redraw and a golden screen are deterministic.

An action is the answer to input: a struct { name, value, target } such as { name : "change", value : true,
target : "agree" }. A control returns null when the input was not for it.

Like Engine, this interface is the contract. MatchBox cannot resolve interfaces by module path yet, so controls
follow it without writing implements, and the specs check that every method exists.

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

<div class="bx-filter-item" data-n="any name()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `any name()`

The control's name, as used for the element type.

- **Returns** A lowercase word such as "button".


</div>


<div class="bx-filter-item" data-n="any focusable( required Any element )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `any focusable( required Any element )`

Whether Tab can move focus to this element.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element, because some controls depend on their attributes (a table is focusable when it is selectable). |

- **Returns** True for input controls such as a button, false for plain output such as a label.


</div>


<div class="bx-filter-item" data-n="any draw( required Any element, required Any area, required Any scene )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `any draw( required Any element, required Any area, required Any scene )`

Draw the element. A control that holds children draws them with scene.draw( child, rect ) or scene.place(), and
reads or writes what it keeps between frames through scene.state( element ).

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element: { type, id, attributes, children }. |
| `area` | `Any` | yes | &mdash; | The Rect it may draw in. |
| `scene` | `Any` | yes | &mdash; | The Scene: the Buffer, the Theme, the states and the focus. |


</div>


<div class="bx-filter-item" data-n="any key( required Any element, required Any event, required struct state )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `any key( required Any element, required Any event, required struct state )`

Handle a key press while this control has the focus.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `event` | `Any` | yes | &mdash; | The key Event. |
| `state` | `struct` | yes | &mdash; | The struct kept for this element. The control may change it. |

- **Returns** An action struct, or null when the key was not used.


</div>


<div class="bx-filter-item" data-n="any mouse( required Any element, required Any event, required Any area, required struct state )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `any mouse( required Any element, required Any event, required Any area, required struct state )`

Handle a mouse event inside this control's area.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `event` | `Any` | yes | &mdash; | The mouse Event. |
| `area` | `Any` | yes | &mdash; | The Rect the control was drawn in. |
| `state` | `struct` | yes | &mdash; | The struct kept for this element. The control may change it. |

- **Returns** An action struct, or null when the event was not used.


</div>


<div class="bx-filter-item" data-n="any tick( required Any element, required struct state )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `any tick( required Any element, required struct state )`

Advance time. Interaction calls it for every control on each tick, so a spinner or a toast can age.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `state` | `struct` | yes | &mdash; | The struct kept for this element. The control may change it. |


</div>



</div>


</div>

