---
title: "Rect"
summary: "An immutable rectangle of terminal cells."
tags: [api, docbox]
---

# Rect

`core.Rect` &middot; Class

An immutable rectangle of terminal cells. The origin is the top left corner, x grows to the right and y grows down.

A Rect never has a negative size: a negative width or height is stored as 0. A Rect with no area is empty.
Rects describe where things are drawn. Layout splits one into smaller Rects, and a Buffer clips drawing to its own area().

Example:

  area = new Rect( 0, 0, 80, 24 );
  area.inner( 1 ).toString();   // Rect(1,1,78x22)

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `x` | `numeric` | &mdash; | The column of the left edge. Can be negative for a Rect that starts off screen. |
| `y` | `numeric` | &mdash; | The row of the top edge. Can be negative for a Rect that starts off screen. |
| `width` | `numeric` | &mdash; | The number of columns. Never negative. |
| `height` | `numeric` | &mdash; | The number of rows. Never negative. |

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

<div class="bx-filter-item" data-n="Any init( required numeric x, required numeric y, required numeric width, required numeric height )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( required numeric x, required numeric y, required numeric width, required numeric height )`

Create a Rect.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `x` | `numeric` | yes | &mdash; | The column of the left edge. |
| `y` | `numeric` | yes | &mdash; | The row of the top edge. |
| `width` | `numeric` | yes | &mdash; | The number of columns. A negative number is stored as 0. |
| `height` | `numeric` | yes | &mdash; | The number of rows. A negative number is stored as 0. |

- **Returns** The new Rect.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any x()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any x()`

The column of the left edge.

- **Returns** The x position.


</div>


<div class="bx-filter-item" data-n="Any y()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any y()`

The row of the top edge.

- **Returns** The y position.


</div>


<div class="bx-filter-item" data-n="Any width()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any width()`

The number of columns.

- **Returns** The width, 0 or more.


</div>


<div class="bx-filter-item" data-n="Any height()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any height()`

The number of rows.

- **Returns** The height, 0 or more.


</div>


<div class="bx-filter-item" data-n="Any right()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any right()`

The column just past the right edge. A cell at this column is outside the Rect.

- **Returns** x plus width.


</div>


<div class="bx-filter-item" data-n="Any bottom()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any bottom()`

The row just past the bottom edge. A cell on this row is outside the Rect.

- **Returns** y plus height.


</div>


<div class="bx-filter-item" data-n="Any area()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any area()`

The number of cells inside the Rect.

- **Returns** width times height.


</div>


<div class="bx-filter-item" data-n="Any isEmpty()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any isEmpty()`

Whether the Rect has no cells, because its width or its height is 0.

- **Returns** True when the area is 0.


</div>


<div class="bx-filter-item" data-n="Any contains( required numeric x, required numeric y )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any contains( required numeric x, required numeric y )`

Whether the cell at a position is inside this Rect. The left and top edges are inside, the right and bottom edges are not.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `x` | `numeric` | yes | &mdash; | The column to test. |
| `y` | `numeric` | yes | &mdash; | The row to test. |

- **Returns** True when the cell is inside.


</div>


<div class="bx-filter-item" data-n="Any intersect( required Any other )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any intersect( required Any other )`

The overlap with another Rect. The result is empty when the two do not overlap.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `other` | `Any` | yes | &mdash; | The Rect to overlap with. |

- **Returns** A new Rect covering the cells both Rects share.


</div>


<div class="bx-filter-item" data-n="Any inner( required Any padding )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any inner( required Any padding )`

A smaller Rect, shrunk by padding on each side. If the padding is larger than the Rect, the result is empty.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `padding` | `Any` | yes | &mdash; | A number to shrink every side by, or a struct with any of top, right, bottom and left. A side left out is 0. |

- **Returns** A new Rect, moved in by the left and top padding.


</div>


<div class="bx-filter-item" data-n="Any equals( required Any other )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any equals( required Any other )`

Whether another Rect has the same position and size.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `other` | `Any` | yes | &mdash; | The Rect to compare with. |

- **Returns** True when x, y, width and height all match.


</div>


<div class="bx-filter-item" data-n="Any toString()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any toString()`

A short text form for logs and test failures, such as Rect(1,2,3x4).

- **Returns** The text.


</div>



</div>


</div>

