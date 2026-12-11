---
title: "TreeTable"
summary: "A tree with columns."
tags: [api, docbox]
---

# TreeTable

`controls.TreeTable` &middot; Class

A tree with columns. Attribute: nodes, an array of structs { id, label, values, children, expanded }. The children of the
element are "column" elements that say which columns to show (key, heading, width or fill, align "left" or "right"). The
first column holds the tree: the indent, "-" for an open node, "+" for a closed one, and the label. The other columns show
values[ key ] of each node (the node itself is tried when it has no values). A column with the key "label", or the first
column, shows the label of the node.

Keys and mouse are those of the tree: up, down, home, end, page up and page down move the cursor, right opens a node (or
goes to its first child), left closes it (or goes to its parent), space toggles, enter activates. A press on the "+" or
"-" toggles, a press on a row selects it, the wheel scrolls. Actions: "change" (the node), "activate" (the node), "toggle"
({ id, open }). Theme tokens: header, selected, muted.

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

- **Returns** "treetable".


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


<div class="bx-filter-item" data-n="Any cells( required Any element, required Any area )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any cells( required Any element, required Any area )`

The rects of the columns, as the data grid lays them out.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `area` | `Any` | yes | &mdash; | The Rect. |

- **Returns** An array of Rects.


</div>


<div class="bx-filter-item" data-n="Any align( required string text, required numeric width, required Any column )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any align( required string text, required numeric width, required Any column )`

Text cut or padded to a width, left or right aligned.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |
| `width` | `numeric` | yes | &mdash; | The columns. |
| `column` | `Any` | yes | &mdash; | The column element. |

- **Returns** The text.


</div>


<div class="bx-filter-item" data-n="Any cellText( required Any row, required Any column, required numeric n )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any cellText( required Any row, required Any column, required numeric n )`

The text of a cell: the label for the first column or the key "label", else the value of the key.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `row` | `Any` | yes | &mdash; | The flat row. |
| `column` | `Any` | yes | &mdash; | The column element. |
| `n` | `numeric` | yes | &mdash; | The column number. |

- **Returns** Text.


</div>


<div class="bx-filter-item" data-n="Any toggle( required Any element, required struct state, required Any row )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any toggle( required Any element, required struct state, required Any row )`

Open or close a node.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `state` | `struct` | yes | &mdash; | The state struct. |
| `row` | `Any` | yes | &mdash; | The flat row of the node. |

- **Returns** The "toggle" action.


</div>


<div class="bx-filter-item" data-n="Any flatten( required Any element, required struct state )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any flatten( required Any element, required struct state )`

The visible rows in order: each is { id, label, depth, kids, open, node }.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `state` | `struct` | yes | &mdash; | The state struct. |

- **Returns** An array of rows.


</div>


<div class="bx-filter-item" data-n="Any walk( required array nodes, required numeric depth, required string prefix, required struct state, required array rows )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any walk( required array nodes, required numeric depth, required string prefix, required struct state, required array rows )`

Add the rows of a list of nodes, going into the open ones.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `nodes` | `array` | yes | &mdash; | The nodes. |
| `depth` | `numeric` | yes | &mdash; | The depth of this list. |
| `prefix` | `string` | yes | &mdash; | The path of the parent. |
| `state` | `struct` | yes | &mdash; | The state struct. |
| `rows` | `array` | yes | &mdash; | The array to fill. |


</div>



</div>


</div>

