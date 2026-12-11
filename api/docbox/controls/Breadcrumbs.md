---
title: "Breadcrumbs"
summary: "A path of crumbs: \"Home > Projects > bx-tui\"."
tags: [api, docbox]
---

# Breadcrumbs

`controls.Breadcrumbs` &middot; Class

A path of crumbs: "Home > Projects > bx-tui". Attributes: items (strings, or structs { label, value }), separator
(" > "), value (the number of the current crumb, the last one by default). The current crumb is bold, the others use
the primary color. When the crumbs are wider than the area the middle ones fold into "...", but the first, the last and
the one under the cursor always show.

Keys: left and right move the cursor, home and end go to the first and the last crumb, enter opens the crumb under the
cursor. Mouse: a press opens a crumb. Actions: "change" (the cursor number), "activate" (a struct { index, item }).
Theme tokens: primary, title, muted, selected.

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
<button type="button" class="bx-filter-chip" :class="{ 'bx-filter-chip-on': k==='private' }" @click="k='private'">Private</button>
</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any name()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any name()`

The element type of this control.

- **Returns** "breadcrumbs".


</div>


<div class="bx-filter-item" data-n="Any focusable( required Any element )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any focusable( required Any element )`

Whether Tab can move focus to this element.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |

- **Returns** True.


</div>


<div class="bx-filter-item" data-n="Any draw( required Any element, required Any area, required Any scene )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any draw( required Any element, required Any area, required Any scene )`

Draw the element.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `area` | `Any` | yes | &mdash; | The Rect it may draw in. |
| `scene` | `Any` | yes | &mdash; | The Scene. |


</div>


<div class="bx-filter-item" data-n="Any key( required Any element, required Any event, required struct state )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any key( required Any element, required Any event, required struct state )`

Handle a key press while the element has the focus.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `event` | `Any` | yes | &mdash; | The key Event. |
| `state` | `struct` | yes | &mdash; | The state struct of the element. |

- **Returns** An action struct, or null when the key is not used.


</div>


<div class="bx-filter-item" data-n="Any mouse( required Any element, required Any event, required Any area, required struct state )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any mouse( required Any element, required Any event, required Any area, required struct state )`

Handle a mouse event inside the element.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `event` | `Any` | yes | &mdash; | The mouse Event. |
| `area` | `Any` | yes | &mdash; | The Rect the element was drawn in. |
| `state` | `struct` | yes | &mdash; | The state struct of the element. |

- **Returns** An action struct, or null when the event is not used.


</div>


<div class="bx-filter-item" data-n="Any tick( required Any element, required struct state )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any tick( required Any element, required struct state )`

Advance time by one tick.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `state` | `struct` | yes | &mdash; | The state struct of the element. |


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any prepare( required Any element, required struct state, required array items )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any prepare( required Any element, required struct state, required array items )`

Fill in the state the first time.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `state` | `struct` | yes | &mdash; | The state struct. |
| `items` | `array` | yes | &mdash; | The crumbs. |


</div>


<div class="bx-filter-item" data-n="Any crumbs( required Any element )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any crumbs( required Any element )`

The crumbs as structs { label, source }.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |

- **Returns** An array.


</div>


<div class="bx-filter-item" data-n="Any shown( required array items, required numeric cursor, required string separator, required numeric width )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any shown( required array items, required numeric cursor, required string separator, required numeric width )`

Choose which crumbs to show for a width: the first, the last and the cursor, then as many of the rest, last first,
as fit. Crumbs that are left out are shown as one "..." between the ones kept.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `items` | `array` | yes | &mdash; | The crumbs. |
| `cursor` | `numeric` | yes | &mdash; | The cursor. |
| `separator` | `string` | yes | &mdash; | The separator. |
| `width` | `numeric` | yes | &mdash; | The columns. |

- **Returns** An array of parts { index, gap } in order. index 0 is the fold, gap says a separator comes before it.


</div>


<div class="bx-filter-item" data-n="Any fold( required array items, required struct keep, required string separator )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any fold( required array items, required struct keep, required string separator )`

The columns the kept crumbs take, with a fold for each gap.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `items` | `array` | yes | &mdash; | The crumbs. |
| `keep` | `struct` | yes | &mdash; | A struct whose keys are the numbers kept. |
| `separator` | `string` | yes | &mdash; | The separator. |

- **Returns** The width.


</div>


<div class="bx-filter-item" data-n="Any build( required array items, required struct keep )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any build( required array items, required struct keep )`

The parts in order for the kept crumbs.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `items` | `array` | yes | &mdash; | The crumbs. |
| `keep` | `struct` | yes | &mdash; | A struct whose keys are the numbers kept. |

- **Returns** An array of parts { index, gap }.


</div>



</div>


</div>

