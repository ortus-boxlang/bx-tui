---
title: "Buffer"
summary: "A grid of cells the size of the screen."
tags: [api, docbox]
---

# Buffer

`core.Buffer` &middot; Class

A grid of cells the size of the screen. A view draws into a Buffer, and the engine shows it.

Drawing is clipped: writing past an edge drops what does not fit and never throws. Reading or setting one cell
outside the grid throws a BufferBounds error, because that is always a bug in the caller.
Cells are immutable, so a copy of a Buffer can share them.

A wide symbol (width 2) is stored in its left cell and followed by a continuation cell. The Buffer keeps the
pair together: replacing either half blanks the other half, and a wide symbol never starts in the last column.

Example:

  buffer = new Buffer( 20, 3 );
  buffer.write( 1, 1, "Hello", new Style().bold() );
  buffer.rowText( 1 );   // " Hello              "

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `width` | `numeric` | &mdash; | The number of columns. |
| `height` | `numeric` | &mdash; | The number of rows. |
| `rows` | `array` | &mdash; | The cells, one array of width cells for each row. Cell x,y is rows[ y + 1 ][ x + 1 ]. Writing text puts a new array in place of a row. |
| `blank` | `any` | &mdash; | The blank cell used to fill and to erase. One shared instance, because cells are immutable. |
| `overlayList` | `array` | &mdash; | Raw payloads for rectangles of cells (sixel, kitty): structs { x, y, width, height, bytes }. Cleared with the cells. |
| `hintStruct` | `struct` | &mdash; | What the engine can do, set by the run loop: the capabilities struct, so a control can pick a protocol. |
| `wideRows` | `array` | &mdash; | For each row, whether it may hold half of a wide symbol. A row without one needs no care when text replaces part of it, so write() splices it at once. Set when a wide cell goes in; cleared only when a fill covers the whole row. |
| `noStyle` | `any` | &mdash; | The Style of write() without one. Styles do not change once made, so one serves every call. |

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
<button type="button" class="bx-filter-chip" :class="{ 'bx-filter-chip-on': k==='private' }" @click="k='private'">Private</button>
</div>


<div x-show="(k==='all'||k==='constructor')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Constructor

<div class="bx-filter-item" data-n="Any init( required numeric width, required numeric height )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( required numeric width, required numeric height )`

Create a Buffer filled with blank cells.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `width` | `numeric` | yes | &mdash; | The number of columns. A negative number is stored as 0. |
| `height` | `numeric` | yes | &mdash; | The number of rows. A negative number is stored as 0. |

- **Returns** The new Buffer.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any width()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any width()`

The number of columns.

- **Returns** The width.


</div>


<div class="bx-filter-item" data-n="Any height()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any height()`

The number of rows.

- **Returns** The height.


</div>


<div class="bx-filter-item" data-n="Any size()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any size()`

The size of the grid.

- **Returns** A Size.


</div>


<div class="bx-filter-item" data-n="Any area()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any area()`

The whole grid as a Rect at 0,0. Useful to clip another Rect to the Buffer.

- **Returns** A Rect.


</div>


<div class="bx-filter-item" data-n="Any inBounds( required numeric x, required numeric y )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any inBounds( required numeric x, required numeric y )`

Whether a position is inside the grid.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `x` | `numeric` | yes | &mdash; | The column. |
| `y` | `numeric` | yes | &mdash; | The row. |

- **Returns** True when the position is inside.


</div>


<div class="bx-filter-item" data-n="Any get( required numeric x, required numeric y )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any get( required numeric x, required numeric y )`

Read one cell.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `x` | `numeric` | yes | &mdash; | The column. |
| `y` | `numeric` | yes | &mdash; | The row. |

- **Returns** The Cell. The right half of a wide symbol is a continuation cell.
- **@throws** BufferBounds When the position is outside the grid.


</div>


<div class="bx-filter-item" data-n="Any set( required numeric x, required numeric y, required Any cell )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any set( required numeric x, required numeric y, required Any cell )`

Put one cell. A wide cell also claims the cell to its right. If a wide cell would not fit in the
last column, a blank with the same style is put there instead. Replacing half of a wide symbol blanks the other half.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `x` | `numeric` | yes | &mdash; | The column. |
| `y` | `numeric` | yes | &mdash; | The row. |
| `cell` | `Any` | yes | &mdash; | The Cell to put. A continuation cell cannot be put on its own. |

- **Returns** This Buffer.
- **@throws** BufferBounds When the position is outside the grid, or when the cell is a continuation cell.


</div>


<div class="bx-filter-item" data-n="Any write( required numeric x, required numeric y, required string text, any style )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any write( required numeric x, required numeric y, required string text, any style )`

Write text starting at a position, with one style for all of it.

The text is clipped at every edge, including the left one when x is negative. A wide character cut by an edge
is not drawn, and the half that shows is left blank. Control characters such as newline are skipped.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `x` | `numeric` | yes | &mdash; | The column of the first character. Can be negative. |
| `y` | `numeric` | yes | &mdash; | The row. A row outside the grid writes nothing. |
| `text` | `string` | yes | &mdash; | The text to write. |
| `style` | `any` | no | &mdash; | The Style for every character. Defaults to no style. |

- **Returns** The number of columns written, not counting what was clipped.


</div>


<div class="bx-filter-item" data-n="Any writeColumn( required numeric x, required numeric y, required string symbol, required numeric count, any style )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any writeColumn( required numeric x, required numeric y, required string symbol, required numeric count, any style )`

Write one symbol down a column: the same symbol on count rows, starting at a position. Box sides use it, which
would otherwise be one write() for each row. Rows outside the grid are skipped.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `x` | `numeric` | yes | &mdash; | The column. A column outside the grid writes nothing. |
| `y` | `numeric` | yes | &mdash; | The first row. Can be negative. |
| `symbol` | `string` | yes | &mdash; | The text for each row, usually one character such as a border line. |
| `count` | `numeric` | yes | &mdash; | How many rows. |
| `style` | `any` | no | &mdash; | The Style. Defaults to no style. |

- **Returns** This Buffer.


</div>


<div class="bx-filter-item" data-n="Any restyle( required numeric x, required numeric y, required numeric count, required Any style )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any restyle( required numeric x, required numeric y, required numeric count, required Any style )`

Merge a style into the cells of part of a row, keeping their symbols: the cells get their own style merged with
this one on top, as for a highlighted row. A wide symbol keeps its two halves together: the right half takes the
style of its left half. A right half at the start whose left half is outside the part is left as it is.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `x` | `numeric` | yes | &mdash; | The first column. The part is clipped to the grid. |
| `y` | `numeric` | yes | &mdash; | The row. A row outside the grid changes nothing. |
| `count` | `numeric` | yes | &mdash; | How many columns. |
| `style` | `Any` | yes | &mdash; | The Style to merge on top. |

- **Returns** This Buffer.


</div>


<div class="bx-filter-item" data-n="Any fill( required Any rect, required Any cell )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any fill( required Any rect, required Any cell )`

Fill a Rect with one cell. The Rect is clipped to the grid. Fill with a blank cell to erase.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `rect` | `Any` | yes | &mdash; | The Rect to fill. The part outside the grid is ignored. |
| `cell` | `Any` | yes | &mdash; | The Cell to put in every position. |

- **Returns** This Buffer.


</div>


<div class="bx-filter-item" data-n="Any clear()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any clear()`

Reset every cell to a blank.

- **Returns** This Buffer.


</div>


<div class="bx-filter-item" data-n="Any overlay( required numeric x, required numeric y, required numeric width, required numeric height, required string bytes )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any overlay( required numeric x, required numeric y, required numeric width, required numeric height, required string bytes )`

Record a raw payload for a rectangle of cells, such as a sixel or a kitty image. The cells under it are the caller's
to blank. The run loop sends the payload to engine.raw() after the frame, at the top left cell of the rectangle.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `x` | `numeric` | yes | &mdash; | The column of the top left cell. |
| `y` | `numeric` | yes | &mdash; | The row of the top left cell. |
| `width` | `numeric` | yes | &mdash; | The columns the payload covers. |
| `height` | `numeric` | yes | &mdash; | The rows the payload covers. |
| `bytes` | `string` | yes | &mdash; | The text to write to the terminal. |

- **Returns** This Buffer.


</div>


<div class="bx-filter-item" data-n="Any overlays()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any overlays()`

The raw payloads of this frame.

- **Returns** An array of structs { x, y, width, height, bytes }.


</div>


<div class="bx-filter-item" data-n="Any hints()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any hints()`

What the engine can do. The run loop sets it on every frame it makes.

- **Returns** A struct, empty when nobody set it.


</div>


<div class="bx-filter-item" data-n="Any setHints( required struct hints )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any setHints( required struct hints )`

Set what the engine can do.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `hints` | `struct` | yes | &mdash; | A capabilities struct. |

- **Returns** This Buffer.


</div>


<div class="bx-filter-item" data-n="Any resize( required numeric width, required numeric height )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any resize( required numeric width, required numeric height )`

Change the size, keeping what still fits and filling new space with blanks.
A wide symbol cut in half by the new right edge is blanked.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `width` | `numeric` | yes | &mdash; | The new number of columns. A negative number is stored as 0. |
| `height` | `numeric` | yes | &mdash; | The new number of rows. A negative number is stored as 0. |

- **Returns** This Buffer.


</div>


<div class="bx-filter-item" data-n="Any copy()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any copy()`

An independent Buffer with the same cells. Changing the copy does not change this Buffer.

- **Returns** A new Buffer.


</div>


<div class="bx-filter-item" data-n="Any rowText( required numeric y )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any rowText( required numeric y )`

The symbols of one row as a string. A wide symbol counts once, so the string can be shorter than the width.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `y` | `numeric` | yes | &mdash; | The row. |

- **Returns** The text of the row, with blank cells as spaces.
- **@throws** BufferBounds When the row is outside the grid.


</div>


<div class="bx-filter-item" data-n="Any toText( boolean trim = false )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any toText( boolean trim = false )`

The symbols of the whole buffer, one line per row, joined with a newline.
Without styles, so it suits golden files and plain logs.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `trim` | `boolean` | no | `false` | Drop the trailing spaces of every row. |

- **Returns** The text.


</div>


<div class="bx-filter-item" data-n="Any toAnsi()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any toAnsi()`

The buffer with ANSI colors and attributes, one line per row.

A new escape sequence starts only when the style changes. A row that ends in a styled cell ends
with a reset, so a row never leaks its style into the next one.

- **Returns** The text, with escape sequences.
- **@see** Ansi


</div>


<div class="bx-filter-item" data-n="Any diff( required Any other )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any diff( required Any other )`

The cells of another buffer that differ from this one. An engine uses it to redraw only what changed.

Continuation cells are left out because their wide cell draws them. If the sizes differ, every cell
of the other buffer is returned, so the screen is repainted.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `other` | `Any` | yes | &mdash; | The Buffer to compare with, usually the newer frame. |

- **Returns** An array of structs { x, y, cell } in row order, with the cell as it is in the other buffer.


</div>


<div class="bx-filter-item" data-n="Any row( required numeric y )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any row( required numeric y )`

The cells of one row, for code that walks the whole grid at once, such as diff() and the engines. Read it, do not
change it: write through set(), write() and fill(), which keep wide symbols whole.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `y` | `numeric` | yes | &mdash; | The row. |

- **Returns** The array of width Cells.
- **@throws** BufferBounds When the row is outside the grid.


</div>


<div class="bx-filter-item" data-n="Any load( required array cells, array wide )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any load( required array cells, array wide )`

Replace all cells at once. Only copy() uses this. It has to be public because it is called on another Buffer.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `cells` | `array` | yes | &mdash; | The new cells, in row order. The array must hold exactly width times height cells. |
| `wide` | `array` | no | &mdash; | The wideRows flags of the buffer the cells come from. Without them every cell is looked at. |

- **Returns** This Buffer.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any putRun( required numeric y, required numeric x, required array cells, required boolean plain )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any putRun( required numeric y, required numeric x, required array cells, required boolean plain )`

Put a run of cells into a row from a column on, in place of what was there. The run must fit in the row. A wide
symbol cut by either end of the run loses its other half, which becomes a blank.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `y` | `numeric` | yes | &mdash; | The row. |
| `x` | `numeric` | yes | &mdash; | The first column. |
| `cells` | `array` | yes | &mdash; | The Cells, none of them cut in half. |
| `plain` | `boolean` | yes | &mdash; | True when no cell of the run is wide, so the row gains no wide symbol. |


</div>


<div class="bx-filter-item" data-n="Any requireInBounds( required numeric x, required numeric y, boolean rowOnly = false )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any requireInBounds( required numeric x, required numeric y, boolean rowOnly = false )`

Throw when a position is outside the grid.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `x` | `numeric` | yes | &mdash; | The column. |
| `y` | `numeric` | yes | &mdash; | The row. |
| `rowOnly` | `boolean` | no | `false` | Only check the row, and ignore the column. |

- **@throws** BufferBounds When the position is outside the grid.


</div>


<div class="bx-filter-item" data-n="Any breakWide( required numeric x, required numeric y )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any breakWide( required numeric x, required numeric y )`

Called before a cell is overwritten. If it is half of a wide symbol, blank the other half.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `x` | `numeric` | yes | &mdash; | The column about to be overwritten. |
| `y` | `numeric` | yes | &mdash; | The row. |


</div>


<div class="bx-filter-item" data-n="Any runOf( required string text, required Any style )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any runOf( required string text, required Any style )`

The cells of a text in one style, from column 0: one Cell for each column, a wide symbol followed by its
continuation. Kept in runCache, so the same text is turned into cells once.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |
| `style` | `Any` | yes | &mdash; | The Style. |

- **Returns** A struct { text, cells, plain }: the array of Cells, shared (copy it before changing it), and whether no cell is wide.


</div>


<div class="bx-filter-item" data-n="Any wideFlags( required array rows )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any wideFlags( required array rows )`

The wideRows flags of some rows: true for a row that holds a wide symbol or its right half.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `rows` | `array` | yes | &mdash; | The rows of Cells. |

- **Returns** An array of booleans, one for each row.


</div>


<div class="bx-filter-item" data-n="Any slice( required array items, required numeric start, required numeric length )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any slice( required array items, required numeric start, required numeric length )`

A copy of part of an array. Unlike arraySlice() it takes a length of 0 and gives an empty array.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `items` | `array` | yes | &mdash; | The array. |
| `start` | `numeric` | yes | &mdash; | The first position, from 1. |
| `length` | `numeric` | yes | &mdash; | How many items. |

- **Returns** A new array.


</div>


<div class="bx-filter-item" data-n="Any slice( required array items, required numeric start, required numeric length )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any slice( required array items, required numeric start, required numeric length )`

A copy of part of an array. Unlike arraySlice() it takes a length of 0 and gives an empty array.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `items` | `array` | yes | &mdash; | The array. |
| `start` | `numeric` | yes | &mdash; | The first position, from 1. |
| `length` | `numeric` | yes | &mdash; | How many items. |

- **Returns** A new array.


</div>


<div class="bx-filter-item" data-n="Any wideFlags( required array rows )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any wideFlags( required array rows )`

The wideRows flags of some rows: true for a row that holds a wide symbol or its right half.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `rows` | `array` | yes | &mdash; | The rows of Cells. |

- **Returns** An array of booleans, one for each row.


</div>


<div class="bx-filter-item" data-n="Any runOf( required string text, required Any style )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any runOf( required string text, required Any style )`

The cells of a text in one style, from column 0: one Cell for each column, a wide symbol followed by its
continuation. Kept in runCache, so the same text is turned into cells once.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |
| `style` | `Any` | yes | &mdash; | The Style. |

- **Returns** A struct { text, cells, plain }: the array of Cells, shared (copy it before changing it), and whether no cell is wide.


</div>



</div>


</div>

