---
title: "Pixels"
summary: "Pixel grids for the image control."
tags: [api, docbox]
---

# Pixels

`polyfill.Pixels` &middot; Class

Pixel grids for the image control. A grid is an array of rows, each row an array of colors { r, g, b } (0 to 255). It
reads rows of "#rrggbb", "#rgb" or named colors, and PPM text (P3), scales a grid by nearest neighbour and gives the
brightness of a color. No decoder for PNG or JPEG is here: those need a library that MatchBox does not have, so an app
decodes its files and hands over the rows.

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

<div class="bx-filter-item" data-n="Any color( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any color( required string text )`

Read a color text into { r, g, b }.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | "#rrggbb", "#rgb", or a color name of the 16 standard colors. |

- **Returns** A struct { r, g, b }.
- **@throws** InvalidColor When the text is not a color.


</div>


<div class="bx-filter-item" data-n="Any hex( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any hex( required string text )`

A two digit hex number.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | Two characters from 0 to f. |

- **Returns** 0 to 255.


</div>


<div class="bx-filter-item" data-n="Any fromRows( required array rows )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any fromRows( required array rows )`

Read rows of color texts into a grid.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `rows` | `array` | yes | &mdash; | An array of rows. A row is an array of color texts, or one string of colors separated by spaces. |

- **Returns** A grid.


</div>


<div class="bx-filter-item" data-n="Any fromInts( required array rows )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any fromInts( required array rows )`

A grid from the rows of 0xRRGGBB integers that Decoder gives.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `rows` | `array` | yes | &mdash; | An array of rows of integers. |

- **Returns** A grid.


</div>


<div class="bx-filter-item" data-n="Any toInts( required array grid )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any toInts( required array grid )`

Rows of 0xRRGGBB integers from a grid, the form Decoder gives and Graphics takes.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `grid` | `array` | yes | &mdash; | A grid. |

- **Returns** An array of rows of integers.


</div>


<div class="bx-filter-item" data-n="Any fromPpm( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any fromPpm( required string text )`

Read PPM text (the P3 format: "P3", width, height, max, then the numbers). Comments start with a hash.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The file text. |

- **Returns** A grid.
- **@throws** InvalidImage When the text is not a P3 image.


</div>


<div class="bx-filter-item" data-n="Any fit( required numeric width, required numeric height, required numeric boxW, required numeric boxH )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any fit( required numeric width, required numeric height, required numeric boxW, required numeric boxH )`

The size a grid must have to fit in a box, keeping its shape.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `width` | `numeric` | yes | &mdash; | The grid width. |
| `height` | `numeric` | yes | &mdash; | The grid height. |
| `boxW` | `numeric` | yes | &mdash; | The columns available. |
| `boxH` | `numeric` | yes | &mdash; | The pixel rows available (two for each text row with half blocks). |

- **Returns** A struct { width, height }, each at least 1.


</div>


<div class="bx-filter-item" data-n="Any scale( required array grid, required numeric width, required numeric height )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any scale( required array grid, required numeric width, required numeric height )`

Scale a grid to a size, taking the nearest pixel.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `grid` | `array` | yes | &mdash; | The grid. |
| `width` | `numeric` | yes | &mdash; | The new width. |
| `height` | `numeric` | yes | &mdash; | The new height. |

- **Returns** A new grid.


</div>


<div class="bx-filter-item" data-n="Any luma( required Any pixel )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any luma( required Any pixel )`

The brightness of a color.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `pixel` | `Any` | yes | &mdash; | A struct { r, g, b }. |

- **Returns** 0 (black) to 255 (white).


</div>


<div class="bx-filter-item" data-n="Any color( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any color( required string text )`

Read a color text into { r, g, b }.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | "#rrggbb", "#rgb", or a color name of the 16 standard colors. |

- **Returns** A struct { r, g, b }.
- **@throws** InvalidColor When the text is not a color.


</div>


<div class="bx-filter-item" data-n="Any scale( required array grid, required numeric width, required numeric height )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any scale( required array grid, required numeric width, required numeric height )`

Scale a grid to a size, taking the nearest pixel.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `grid` | `array` | yes | &mdash; | The grid. |
| `width` | `numeric` | yes | &mdash; | The new width. |
| `height` | `numeric` | yes | &mdash; | The new height. |

- **Returns** A new grid.


</div>


<div class="bx-filter-item" data-n="Any fromPpm( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any fromPpm( required string text )`

Read PPM text (the P3 format: "P3", width, height, max, then the numbers). Comments start with a hash.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The file text. |

- **Returns** A grid.
- **@throws** InvalidImage When the text is not a P3 image.


</div>


<div class="bx-filter-item" data-n="Any fit( required numeric width, required numeric height, required numeric boxW, required numeric boxH )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any fit( required numeric width, required numeric height, required numeric boxW, required numeric boxH )`

The size a grid must have to fit in a box, keeping its shape.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `width` | `numeric` | yes | &mdash; | The grid width. |
| `height` | `numeric` | yes | &mdash; | The grid height. |
| `boxW` | `numeric` | yes | &mdash; | The columns available. |
| `boxH` | `numeric` | yes | &mdash; | The pixel rows available (two for each text row with half blocks). |

- **Returns** A struct { width, height }, each at least 1.


</div>


<div class="bx-filter-item" data-n="Any fromInts( required array rows )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any fromInts( required array rows )`

A grid from the rows of 0xRRGGBB integers that Decoder gives.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `rows` | `array` | yes | &mdash; | An array of rows of integers. |

- **Returns** A grid.


</div>


<div class="bx-filter-item" data-n="Any hex( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any hex( required string text )`

A two digit hex number.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | Two characters from 0 to f. |

- **Returns** 0 to 255.


</div>


<div class="bx-filter-item" data-n="Any fromRows( required array rows )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any fromRows( required array rows )`

Read rows of color texts into a grid.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `rows` | `array` | yes | &mdash; | An array of rows. A row is an array of color texts, or one string of colors separated by spaces. |

- **Returns** A grid.


</div>


<div class="bx-filter-item" data-n="Any toInts( required array grid )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any toInts( required array grid )`

Rows of 0xRRGGBB integers from a grid, the form Decoder gives and Graphics takes.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `grid` | `array` | yes | &mdash; | A grid. |

- **Returns** An array of rows of integers.


</div>


<div class="bx-filter-item" data-n="Any luma( required Any pixel )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any luma( required Any pixel )`

The brightness of a color.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `pixel` | `Any` | yes | &mdash; | A struct { r, g, b }. |

- **Returns** 0 (black) to 255 (white).


</div>



</div>


</div>

