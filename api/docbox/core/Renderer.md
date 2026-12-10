---
title: "Renderer"
summary: "Draws an element tree into a Buffer."
tags: [api, docbox]
---

# Renderer

`core.Renderer` &middot; Class

Draws an element tree into a Buffer. This is the core of how a view becomes cells: it uses Layout to size each
child, draws boxes and text with plain ASCII, and clips to the area it was given.

Layout hints on any element inside a row, window or panel (attributes):

  width / height   a fixed size along the split direction (width in a row, height in a column)
  fill             a share of the leftover space, weighted. This is the default, with weight 1
  min / max        at least or at most this many cells

What each element draws:

  window   a box with a title that fills the buffer. Its children are stacked top to bottom.
  panel    a box with a title and optional text. Its children are stacked top to bottom.
  row      no border. Its children are placed side by side. The gap attribute sets the space between them.
  table    a heading line, a rule and one line per row. The rows attribute is an array of structs, and the
           column children name the key of each cell and size the columns.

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

<div class="bx-filter-item" data-n="Any render( required Any element, required Any area, required Any frame )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any render( required Any element, required Any area, required Any frame )`

Draw an element and everything under it.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element to draw. |
| `area` | `Any` | yes | &mdash; | The Rect it may draw in. |
| `frame` | `Any` | yes | &mdash; | The Buffer to draw into. |


</div>


<div class="bx-filter-item" data-n="Any render( required Any element, required Any area, required Any frame )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any render( required Any element, required Any area, required Any frame )`

Draw an element and everything under it.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element to draw. |
| `area` | `Any` | yes | &mdash; | The Rect it may draw in. |
| `frame` | `Any` | yes | &mdash; | The Buffer to draw into. |


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any box( required Any element, required Any area, required Any frame )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any box( required Any element, required Any area, required Any frame )`

Draw a window or a panel: the border, the title, the text and then the children stacked.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The window or panel. |
| `area` | `Any` | yes | &mdash; | Where to draw it. |
| `frame` | `Any` | yes | &mdash; | The Buffer. |


</div>


<div class="bx-filter-item" data-n="Any place( required array children, required Any area, required Any frame, required string direction, required numeric gap )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any place( required array children, required Any area, required Any frame, required string direction, required numeric gap )`

Split an area among children and draw each one in its part.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `children` | `array` | yes | &mdash; | The child elements. |
| `area` | `Any` | yes | &mdash; | The Rect to split. |
| `frame` | `Any` | yes | &mdash; | The Buffer. |
| `direction` | `string` | yes | &mdash; | "row" or "column". |
| `gap` | `numeric` | yes | &mdash; | The cells between children. |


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


<div class="bx-filter-item" data-n="Any table( required Any element, required Any area, required Any frame )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any table( required Any element, required Any area, required Any frame )`

Draw a table: headings, a rule and the rows, with columns sized by their hints.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The table element. Its attributes.rows is an array of structs. |
| `area` | `Any` | yes | &mdash; | Where to draw it. |
| `frame` | `Any` | yes | &mdash; | The Buffer. |


</div>


<div class="bx-filter-item" data-n="Any box( required Any element, required Any area, required Any frame )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any box( required Any element, required Any area, required Any frame )`

Draw a window or a panel: the border, the title, the text and then the children stacked.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The window or panel. |
| `area` | `Any` | yes | &mdash; | Where to draw it. |
| `frame` | `Any` | yes | &mdash; | The Buffer. |


</div>


<div class="bx-filter-item" data-n="Any place( required array children, required Any area, required Any frame, required string direction, required numeric gap )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any place( required array children, required Any area, required Any frame, required string direction, required numeric gap )`

Split an area among children and draw each one in its part.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `children` | `array` | yes | &mdash; | The child elements. |
| `area` | `Any` | yes | &mdash; | The Rect to split. |
| `frame` | `Any` | yes | &mdash; | The Buffer. |
| `direction` | `string` | yes | &mdash; | "row" or "column". |
| `gap` | `numeric` | yes | &mdash; | The cells between children. |


</div>


<div class="bx-filter-item" data-n="Any table( required Any element, required Any area, required Any frame )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any table( required Any element, required Any area, required Any frame )`

Draw a table: headings, a rule and the rows, with columns sized by their hints.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The table element. Its attributes.rows is an array of structs. |
| `area` | `Any` | yes | &mdash; | Where to draw it. |
| `frame` | `Any` | yes | &mdash; | The Buffer. |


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

