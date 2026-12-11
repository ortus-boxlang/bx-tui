---
title: "DataGrid"
summary: "A data grid: a table with a cell cursor, sorting, filtering, column resize, scrolling and cell editing."
tags: [api, docbox]
---

# DataGrid

`controls.DataGrid` &middot; Class

A data grid: a table with a cell cursor, sorting, filtering, column resize, scrolling and cell editing. The children are
column elements (key, heading, width or fill, editable). Attributes: rows (an array of structs), sortable, filterable,
resizable, editable (all columns may be edited, else only columns with editable), pagesize (rows a page key moves).

Keys: arrows move the cell cursor, page up, page down, home and end move the row, "s" sorts by the cursor column, "/" starts
the filter (typing, backspace, enter or escape leaves it) and escape outside it clears the filter, "<" and ">" make the
cursor column narrower or wider, "e" or F2 edits the cell (enter saves, escape cancels), enter activates the row.
Mouse: press a cell to put the cursor there, press a header to sort, press the divider after a header and drag to resize,
the wheel scrolls.

Actions: "change" (the row struct), "cell" (a struct { key, row }), "activate" (the row), "sort" ({ key, desc }),
"filter" (the text), "resize" ({ key, width }), "edit" ({ index, key, value }, the index is the position in the rows
attribute). Edits are kept in the state, the rows attribute is not changed.

Theme tokens: header, selected, input, muted.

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

- **Returns** "datagrid".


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

<div class="bx-filter-item" data-n="Any prepare( required struct state )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any prepare( required struct state )`

Fill in the state the first time.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `state` | `struct` | yes | &mdash; | The state struct. |


</div>


<div class="bx-filter-item" data-n="Any editKey( required Any element, required Any event, required struct state, required array rows )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any editKey( required Any element, required Any event, required struct state, required array rows )`

Handle a key while a cell is edited.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `event` | `Any` | yes | &mdash; | The key Event. |
| `state` | `struct` | yes | &mdash; | The state struct. |
| `rows` | `array` | yes | &mdash; | The rows in view. |

- **Returns** An action or null.


</div>


<div class="bx-filter-item" data-n="Any editable( required Any element, required Any column )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any editable( required Any element, required Any column )`

Whether a column can be edited.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The grid element. |
| `column` | `Any` | yes | &mdash; | The column element. |

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any cellText( required Any entry, required string key, required struct state )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any cellText( required Any entry, required string key, required struct state )`

The text of a cell, edits first.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `entry` | `Any` | yes | &mdash; | A view entry { index, row }. |
| `key` | `string` | yes | &mdash; | The column key. |
| `state` | `struct` | yes | &mdash; | The state struct. |

- **Returns** The text.


</div>


<div class="bx-filter-item" data-n="Any view( required Any element, required struct state )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any view( required Any element, required struct state )`

The rows to show: filtered, then sorted. Each entry is { index, row } where the index is the position in the rows attribute.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `state` | `struct` | yes | &mdash; | The state struct. |

- **Returns** An array of entries.


</div>


<div class="bx-filter-item" data-n="Any earlier( required Any a, required Any b, required boolean desc )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any earlier( required Any a, required Any b, required boolean desc )`

Whether a value sorts before another. Numbers compare as numbers, anything else as text ignoring case.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `a` | `Any` | yes | &mdash; | The first value. |
| `b` | `Any` | yes | &mdash; | The second value. |
| `desc` | `boolean` | yes | &mdash; | True for descending order. |

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any cells( required Any element, required Any area, required struct state )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any cells( required Any element, required Any area, required struct state )`

The Rect of each column on the heading line. A resized column has a fixed width.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `area` | `Any` | yes | &mdash; | The Rect of the grid. |
| `state` | `struct` | yes | &mdash; | The state struct, which keeps the widths. |

- **Returns** An array of Rects.


</div>


<div class="bx-filter-item" data-n="Any sortBy( required Any element, required struct state, required numeric n )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any sortBy( required Any element, required struct state, required numeric n )`

Sort by a column: the same column again flips the order.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `state` | `struct` | yes | &mdash; | The state struct. |
| `n` | `numeric` | yes | &mdash; | The column number. |

- **Returns** The "sort" action.


</div>



</div>


</div>

