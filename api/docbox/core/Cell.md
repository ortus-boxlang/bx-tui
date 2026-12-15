---
title: "Cell"
summary: "One terminal cell: a symbol and a style."
tags: [api, docbox]
---

# Cell

`core.Cell` &middot; Class

One terminal cell: a symbol and a style. Immutable, so a Buffer and its copies can share cells.

A symbol is one grapheme: a base character plus any combining marks. A wide symbol takes two columns. It is stored
in the left cell, and the cell to its right is a continuation cell that draws nothing of its own.

The width tells the three kinds apart: 1 for a normal cell, 2 for a wide cell, and 0 for a continuation.

Example:

  new Cell( "x", new Style().bold() );
  new Cell( "世" ).isWide();            // true
  Cell::blank().symbol();               // " "

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `symbol` | `string` | &mdash; | The grapheme the cell shows. A space for a blank cell and an empty string for a continuation. |
| `style` | `any` | &mdash; | The Style the cell is drawn with. |
| `width` | `numeric` | &mdash; | The columns the cell takes: 1, 2, or 0 for a continuation cell. |
| `identity` | `string` | &mdash; | symbol, width and style in one text, built the first time equals() or key() needs it. Empty until then. |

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

<div class="bx-filter-item" data-n="Any init( string symbol = &quot; &quot;, any style, numeric width )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( string symbol = " ", any style, numeric width )`

Create a Cell.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `symbol` | `string` | no | &mdash; | One grapheme. Defaults to a space. An empty symbol is shown as a one column blank. |
| `style` | `any` | no | &mdash; | The Style of the cell. Defaults to no style. |
| `width` | `numeric` | no | &mdash; | Leave it out to measure the symbol. Continuation cells pass 0. |

- **Returns** The new Cell.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any symbol()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any symbol()`

The grapheme the cell shows.

- **Returns** The symbol. An empty string for a continuation cell.


</div>


<div class="bx-filter-item" data-n="Any style()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any style()`

The Style the cell is drawn with.

- **Returns** A Style.


</div>


<div class="bx-filter-item" data-n="Any width()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any width()`

The number of columns the cell takes.

- **Returns** 1 or 2 columns. A continuation cell is 0.


</div>


<div class="bx-filter-item" data-n="Any isContinuation()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any isContinuation()`

Whether this is the right half of a wide symbol.

- **Returns** True when the width is 0.


</div>


<div class="bx-filter-item" data-n="Any isWide()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any isWide()`

Whether this cell holds a wide symbol, which also claims the cell to its right.

- **Returns** True when the width is 2.


</div>


<div class="bx-filter-item" data-n="Any withStyle( required Any style )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any withStyle( required Any style )`

The same symbol with another style.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `style` | `Any` | yes | &mdash; | The new Style. |

- **Returns** A new Cell.


</div>


<div class="bx-filter-item" data-n="Any equals( required Any other )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any equals( required Any other )`

Whether another cell shows the same symbol, with the same width and style.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `other` | `Any` | yes | &mdash; | The Cell to compare with. |

- **Returns** True when symbol, width and style all match.


</div>


<div class="bx-filter-item" data-n="Any key()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any key()`

One text that is the same for two cells exactly when they are equal: the symbol, the width and the style. It is
built once, so comparing the cells of two frames is a comparison of two texts.

- **Returns** The text.


</div>


<div class="bx-filter-item" data-n="Any toString()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any toString()`

A short text form for logs and test failures, such as Cell(x) or Cell(continuation).

- **Returns** The text.


</div>


<div class="bx-filter-item" data-n="Any blank()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any blank()`

An empty cell: a space with no style. A Buffer starts out filled with these.

- **Returns** The Cell, one shared instance: a Cell never changes.


</div>


<div class="bx-filter-item" data-n="Any shared( required string symbol, required Any style, required numeric width )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any shared( required string symbol, required Any style, required numeric width )`

A Cell that is shared with every other caller that asks for the same symbol, style and width. A Cell never changes,
so a frame can use one object in many places, and finding one costs far less than building one. Use it where many
cells are made, such as writing text.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `symbol` | `string` | yes | &mdash; | The characters of one grapheme. |
| `style` | `Any` | yes | &mdash; | The Style. |
| `width` | `numeric` | yes | &mdash; | The columns: 1 or 2, or 0 for a continuation. |

- **Returns** A Cell. Do not expect a new object.


</div>


<div class="bx-filter-item" data-n="Any sharedOf( required Any style )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any sharedOf( required Any style )`

The shared cells of one style, by sharedKey(). A loop that writes many cells in one style asks for this once and
then looks cells up itself, which is much cheaper than calling shared() for each. Add a missing cell with shared().

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `style` | `Any` | yes | &mdash; | The Style. |

- **Returns** The struct of Cells, shared: read it, do not change it.


</div>


<div class="bx-filter-item" data-n="Any sharedKey( required string symbol, required numeric width )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any sharedKey( required string symbol, required numeric width )`

The key of a symbol and width in sharedOf(): the width and the character codes. Struct keys ignore case, codes do not.
A one column printable ASCII character has the key "1:" and its code, such as "1:97" for a.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `symbol` | `string` | yes | &mdash; | The characters of one grapheme. |
| `width` | `numeric` | yes | &mdash; | The columns. |

- **Returns** The key.


</div>


<div class="bx-filter-item" data-n="Any continuation( any style )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any continuation( any style )`

The right half of a wide symbol. It draws nothing of its own and has a width of 0.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `style` | `any` | no | &mdash; | The Style of the wide cell it belongs to. Defaults to no style. |

- **Returns** The Cell, shared with every other continuation of the same style.


</div>


<div class="bx-filter-item" data-n="Any shared( required string symbol, required Any style, required numeric width )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any shared( required string symbol, required Any style, required numeric width )`

A Cell that is shared with every other caller that asks for the same symbol, style and width. A Cell never changes,
so a frame can use one object in many places, and finding one costs far less than building one. Use it where many
cells are made, such as writing text.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `symbol` | `string` | yes | &mdash; | The characters of one grapheme. |
| `style` | `Any` | yes | &mdash; | The Style. |
| `width` | `numeric` | yes | &mdash; | The columns: 1 or 2, or 0 for a continuation. |

- **Returns** A Cell. Do not expect a new object.


</div>


<div class="bx-filter-item" data-n="Any blank()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any blank()`

An empty cell: a space with no style. A Buffer starts out filled with these.

- **Returns** The Cell, one shared instance: a Cell never changes.


</div>


<div class="bx-filter-item" data-n="Any sharedOf( required Any style )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any sharedOf( required Any style )`

The shared cells of one style, by sharedKey(). A loop that writes many cells in one style asks for this once and
then looks cells up itself, which is much cheaper than calling shared() for each. Add a missing cell with shared().

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `style` | `Any` | yes | &mdash; | The Style. |

- **Returns** The struct of Cells, shared: read it, do not change it.


</div>


<div class="bx-filter-item" data-n="Any continuation( any style )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any continuation( any style )`

The right half of a wide symbol. It draws nothing of its own and has a width of 0.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `style` | `any` | no | &mdash; | The Style of the wide cell it belongs to. Defaults to no style. |

- **Returns** The Cell, shared with every other continuation of the same style.


</div>


<div class="bx-filter-item" data-n="Any sharedKey( required string symbol, required numeric width )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any sharedKey( required string symbol, required numeric width )`

The key of a symbol and width in sharedOf(): the width and the character codes. Struct keys ignore case, codes do not.
A one column printable ASCII character has the key "1:" and its code, such as "1:97" for a.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `symbol` | `string` | yes | &mdash; | The characters of one grapheme. |
| `width` | `numeric` | yes | &mdash; | The columns. |

- **Returns** The key.


</div>



</div>


</div>

