---
title: "Scene"
summary: "What a control draws with: the Buffer, the Theme, the state kept for each element, the focus, and a list of where every element was drawn (the hit map that mouse handling reads)."
tags: [api, docbox]
---

# Scene

`core.Scene` &middot; Class

What a control draws with: the Buffer, the Theme, the state kept for each element, the focus, and a list of where
every element was drawn (the hit map that mouse handling reads). Interaction makes one for each frame.

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `buffer` | `any` | &mdash; | The Buffer being drawn. |
| `themeObject` | `any` | &mdash; | The Theme that gives styles. |
| `controls` | `any` | &mdash; | The Controls registry. |
| `states` | `struct` | &mdash; | State structs by element id. |
| `focusId` | `string` | &mdash; | The id of the focused element. |
| `hitList` | `array` | &mdash; | What was drawn, in drawing order: structs { element, area }. The last one that contains a point is the innermost. |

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

<div class="bx-filter-item" data-n="Any init( required Any buffer, required Any theme, required Any controls, required struct states, string focusId )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( required Any buffer, required Any theme, required Any controls, required struct states, string focusId )`

Create a scene.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `buffer` | `Any` | yes | &mdash; | The Buffer to draw into. |
| `theme` | `Any` | yes | &mdash; | The Theme. |
| `controls` | `Any` | yes | &mdash; | The Controls registry. |
| `states` | `struct` | yes | &mdash; | The state structs by element id. It is shared, so changes survive from frame to frame. |
| `focusId` | `string` | no | &mdash; | The id of the focused element, or "". |

- **Returns** The scene.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any frame()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any frame()`

The Buffer.

- **Returns** The Buffer.


</div>


<div class="bx-filter-item" data-n="Any theme()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any theme()`

The Theme.

- **Returns** The Theme.


</div>


<div class="bx-filter-item" data-n="Any controls()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any controls()`

The Controls registry.

- **Returns** The registry.


</div>


<div class="bx-filter-item" data-n="Any focusedId()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any focusedId()`

The id of the focused element.

- **Returns** The id, or "".


</div>


<div class="bx-filter-item" data-n="Any hits()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any hits()`

Where each element was drawn so far.

- **Returns** An array of structs { element, area }, in drawing order.


</div>


<div class="bx-filter-item" data-n="Any state( required Any element )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any state( required Any element )`

The state struct of an element. It is created empty the first time.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |

- **Returns** The struct. Changing it changes what is kept.


</div>


<div class="bx-filter-item" data-n="Any isFocused( required Any element )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any isFocused( required Any element )`

Whether an element has the focus.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any isDisabled( required Any element )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any isDisabled( required Any element )`

Whether an element is disabled by its attribute.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any style( required Any element, required string base )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any style( required Any element, required string base )`

The Style for an element: the base token, with ".focus" added when it has the focus, or ".disabled" when it is off.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `base` | `string` | yes | &mdash; | The token name such as "button". |

- **Returns** A Style.


</div>


<div class="bx-filter-item" data-n="Any put( required Any area, required numeric dx, required numeric dy, required string text, any style )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any put( required Any area, required numeric dx, required numeric dy, required string text, any style )`

Write text inside an area, cut to its right edge. Nothing is written outside the area.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `area` | `Any` | yes | &mdash; | The Rect. |
| `dx` | `numeric` | yes | &mdash; | The column inside the area, counted from 0. |
| `dy` | `numeric` | yes | &mdash; | The row inside the area, counted from 0. |
| `text` | `string` | yes | &mdash; | The text. |
| `style` | `any` | no | &mdash; | The Style, or leave out for none. |


</div>


<div class="bx-filter-item" data-n="Any putColumn( required Any area, required numeric dx, required numeric dy, required string symbol, required numeric count, any style )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any putColumn( required Any area, required numeric dx, required numeric dy, required string symbol, required numeric count, any style )`

Write one symbol down a column inside an area: the same symbol on count rows. Rows outside the area are skipped.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `area` | `Any` | yes | &mdash; | The Rect. |
| `dx` | `numeric` | yes | &mdash; | The column inside the area, counted from 0. |
| `dy` | `numeric` | yes | &mdash; | The first row inside the area, counted from 0. |
| `symbol` | `string` | yes | &mdash; | The symbol for each row, one column wide, such as a border line. |
| `count` | `numeric` | yes | &mdash; | How many rows. |
| `style` | `any` | no | &mdash; | The Style, or leave out for none. |


</div>


<div class="bx-filter-item" data-n="Any paint( required Any area, required Any style )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any paint( required Any area, required Any style )`

Fill an area with one style, keeping its text. Used for highlights and bars.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `area` | `Any` | yes | &mdash; | The Rect. |
| `style` | `Any` | yes | &mdash; | The Style to put on every cell. |


</div>


<div class="bx-filter-item" data-n="Any draw( required Any element, required Any area )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any draw( required Any element, required Any area )`

Draw an element in an area, with the control registered for its type. The area is kept in the hit map.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `area` | `Any` | yes | &mdash; | The Rect. |


</div>


<div class="bx-filter-item" data-n="Any place( required array children, required Any area, required string direction, numeric gap = 0 )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any place( required array children, required Any area, required string direction, numeric gap = 0 )`

Split an area among children and draw each in its part. The hints on a child are width or height (fixed), min,
max and fill (weight, the default is 1).

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `children` | `array` | yes | &mdash; | The child elements. |
| `area` | `Any` | yes | &mdash; | The Rect to split. |
| `direction` | `string` | yes | &mdash; | "row" or "column". |
| `gap` | `numeric` | no | `0` | The cells between children. |


</div>


<div class="bx-filter-item" data-n="Any constraintFor( required Any child, required string direction )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any constraintFor( required Any child, required string direction )`

The Constraint a child asks for from its attributes.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `child` | `Any` | yes | &mdash; | The child element. |
| `direction` | `string` | yes | &mdash; | "row" for width, "column" for height. |

- **Returns** A Constraint. fill with weight 1 when no hint is given.


</div>


<div class="bx-filter-item" data-n="Any constraintFor( required Any child, required string direction )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any constraintFor( required Any child, required string direction )`

The Constraint a child asks for from its attributes.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `child` | `Any` | yes | &mdash; | The child element. |
| `direction` | `string` | yes | &mdash; | "row" for width, "column" for height. |

- **Returns** A Constraint. fill with weight 1 when no hint is given.


</div>



</div>


</div>

