---
title: "Size"
summary: "An immutable width and height in terminal cells, such as the size of a screen or of a Buffer."
tags: [api, docbox]
---

# Size

`core.Size` &middot; Class

An immutable width and height in terminal cells, such as the size of a screen or of a Buffer.

A Size never has a negative dimension: a negative width or height is stored as 0.
A Size has no position. Use a Rect when you also need to say where something is.

Example:

  screen = new Size( 80, 24 );
  screen.area();   // 1920

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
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

<div class="bx-filter-item" data-n="Any init( required numeric width, required numeric height )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( required numeric width, required numeric height )`

Create a Size.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `width` | `numeric` | yes | &mdash; | The number of columns. A negative number is stored as 0. |
| `height` | `numeric` | yes | &mdash; | The number of rows. A negative number is stored as 0. |

- **Returns** The new Size.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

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


<div class="bx-filter-item" data-n="Any area()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any area()`

The number of cells.

- **Returns** width times height.


</div>


<div class="bx-filter-item" data-n="Any isEmpty()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any isEmpty()`

Whether the Size holds no cells, because its width or its height is 0.

- **Returns** True when the area is 0.


</div>


<div class="bx-filter-item" data-n="Any equals( required Any other )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any equals( required Any other )`

Whether another Size has the same width and height.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `other` | `Any` | yes | &mdash; | The Size to compare with. |

- **Returns** True when both dimensions match.


</div>


<div class="bx-filter-item" data-n="Any toString()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any toString()`

A short text form for logs and test failures, such as Size(80x24).

- **Returns** The text.


</div>



</div>


</div>

