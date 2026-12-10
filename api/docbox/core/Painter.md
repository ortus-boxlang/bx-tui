---
title: "Painter"
summary: "Turns a Buffer, or the cells that changed in it, into the text a terminal needs to show it."
tags: [api, docbox]
---

# Painter

`core.Painter` &middot; Class

Turns a Buffer, or the cells that changed in it, into the text a terminal needs to show it. This is what a real
terminal engine writes. It is pure BoxLang, so the output can be checked against golden files without a terminal.

Fullscreen output uses absolute cursor positions, so a patch can touch any cell. Inline output repaints the whole
area from its top left corner and then moves the cursor back there, because an inline screen has no fixed origin.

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

<div class="bx-filter-item" data-n="Any full( required Any buffer, string mode = &quot;fullscreen&quot;, string level = &quot;truecolor&quot; )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any full( required Any buffer, string mode = "fullscreen", string level = "truecolor" )`

Everything in a buffer, drawn from the top left corner.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `buffer` | `Any` | yes | &mdash; | The Buffer to draw. |
| `mode` | `string` | no | `fullscreen` | "fullscreen" or "inline". |
| `level` | `string` | no | `truecolor` | The color level: "truecolor", "256", "16" or "none". |

- **Returns** The text to write.


</div>


<div class="bx-filter-item" data-n="Any patches( required array patches, string level = &quot;truecolor&quot; )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any patches( required array patches, string level = "truecolor" )`

Only the cells that changed. Cells next to each other in a row with the same style are written together.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `patches` | `array` | yes | &mdash; | The array returned by Buffer.diff: structs { x, y, cell }. |
| `level` | `string` | no | `truecolor` | The color level. |

- **Returns** The text to write. Only for fullscreen: an inline screen repaints with full().


</div>


<div class="bx-filter-item" data-n="Any move( required numeric x, required numeric y )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any move( required numeric x, required numeric y )`

The text that moves the cursor to a cell.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `x` | `numeric` | yes | &mdash; | The column, counted from 0. |
| `y` | `numeric` | yes | &mdash; | The row, counted from 0. |

- **Returns** An escape sequence.


</div>


<div class="bx-filter-item" data-n="Any move( required numeric x, required numeric y )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any move( required numeric x, required numeric y )`

The text that moves the cursor to a cell.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `x` | `numeric` | yes | &mdash; | The column, counted from 0. |
| `y` | `numeric` | yes | &mdash; | The row, counted from 0. |

- **Returns** An escape sequence.


</div>


<div class="bx-filter-item" data-n="Any patches( required array patches, string level = &quot;truecolor&quot; )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any patches( required array patches, string level = "truecolor" )`

Only the cells that changed. Cells next to each other in a row with the same style are written together.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `patches` | `array` | yes | &mdash; | The array returned by Buffer.diff: structs { x, y, cell }. |
| `level` | `string` | no | `truecolor` | The color level. |

- **Returns** The text to write. Only for fullscreen: an inline screen repaints with full().


</div>


<div class="bx-filter-item" data-n="Any full( required Any buffer, string mode = &quot;fullscreen&quot;, string level = &quot;truecolor&quot; )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any full( required Any buffer, string mode = "fullscreen", string level = "truecolor" )`

Everything in a buffer, drawn from the top left corner.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `buffer` | `Any` | yes | &mdash; | The Buffer to draw. |
| `mode` | `string` | no | `fullscreen` | "fullscreen" or "inline". |
| `level` | `string` | no | `truecolor` | The color level: "truecolor", "256", "16" or "none". |

- **Returns** The text to write.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any row( required Any buffer, required numeric y, required string level )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any row( required Any buffer, required numeric y, required string level )`

One row of a buffer with its styles. A style is switched on only when it changes, and a styled row ends with a reset.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `buffer` | `Any` | yes | &mdash; | The Buffer. |
| `y` | `numeric` | yes | &mdash; | The row, counted from 0. |
| `level` | `string` | yes | &mdash; | The color level. |

- **Returns** The row text.


</div>


<div class="bx-filter-item" data-n="Any row( required Any buffer, required numeric y, required string level )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any row( required Any buffer, required numeric y, required string level )`

One row of a buffer with its styles. A style is switched on only when it changes, and a styled row ends with a reset.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `buffer` | `Any` | yes | &mdash; | The Buffer. |
| `y` | `numeric` | yes | &mdash; | The row, counted from 0. |
| `level` | `string` | yes | &mdash; | The color level. |

- **Returns** The row text.


</div>



</div>


</div>

