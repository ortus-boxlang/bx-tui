---
title: "Graphics"
summary: "Encoders for terminal graphics, written in plain BoxLang so both runtimes give the same bytes."
tags: [api, docbox]
---

# Graphics

`polyfill.Graphics` &middot; Class

Encoders for terminal graphics, written in plain BoxLang so both runtimes give the same bytes. The input is the
rows of 0xRRGGBB integers that Decoder gives (an array of height arrays of width integers).

  Graphics::sixel( rows )                       a DCS sixel string
  Graphics::kitty( rows, columns, lines )       kitty graphics protocol, chunked base64 RGB

Sixel uses a fixed palette of 6 x 6 x 6 colors (the web cube), so the output does not depend on the picture. Kitty
sends raw 24 bit RGB and asks the terminal to scale it into the given number of cells. The cell box that the Image
control assumes is 8 by 16 pixels, see cellWidth() and cellHeight().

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

<div class="bx-filter-item" data-n="Any cellWidth()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any cellWidth()`

The width of a terminal cell in pixels that bx-tui assumes when it sizes a picture.

- **Returns** 8.


</div>


<div class="bx-filter-item" data-n="Any cellHeight()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any cellHeight()`

The height of a terminal cell in pixels that bx-tui assumes when it sizes a picture.

- **Returns** 16.


</div>


<div class="bx-filter-item" data-n="Any sixel( required array rows )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any sixel( required array rows )`

Encode a picture as sixel.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `rows` | `array` | yes | &mdash; | An array of rows of 0xRRGGBB integers. |

- **Returns** The escape sequence, from the start of the sixel string to its terminator.


</div>


<div class="bx-filter-item" data-n="Any kitty( required array rows, required numeric columns, required numeric lines )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any kitty( required array rows, required numeric columns, required numeric lines )`

Encode a picture for the kitty graphics protocol.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `rows` | `array` | yes | &mdash; | An array of rows of 0xRRGGBB integers. |
| `columns` | `numeric` | yes | &mdash; | The cells wide the terminal should draw it. |
| `lines` | `numeric` | yes | &mdash; | The cells high. |

- **Returns** The escape sequences, one for each chunk of 4096 base64 characters.


</div>


<div class="bx-filter-item" data-n="Any base64( required array bytes )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any base64( required array bytes )`

Base64 of a list of byte values.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `bytes` | `array` | yes | &mdash; | An array of integers 0 to 255. |

- **Returns** The text, padded with "=".


</div>


<div class="bx-filter-item" data-n="Any base64( required array bytes )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any base64( required array bytes )`

Base64 of a list of byte values.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `bytes` | `array` | yes | &mdash; | An array of integers 0 to 255. |

- **Returns** The text, padded with "=".


</div>


<div class="bx-filter-item" data-n="Any kitty( required array rows, required numeric columns, required numeric lines )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any kitty( required array rows, required numeric columns, required numeric lines )`

Encode a picture for the kitty graphics protocol.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `rows` | `array` | yes | &mdash; | An array of rows of 0xRRGGBB integers. |
| `columns` | `numeric` | yes | &mdash; | The cells wide the terminal should draw it. |
| `lines` | `numeric` | yes | &mdash; | The cells high. |

- **Returns** The escape sequences, one for each chunk of 4096 base64 characters.


</div>


<div class="bx-filter-item" data-n="Any sixel( required array rows )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any sixel( required array rows )`

Encode a picture as sixel.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `rows` | `array` | yes | &mdash; | An array of rows of 0xRRGGBB integers. |

- **Returns** The escape sequence, from the start of the sixel string to its terminator.


</div>


<div class="bx-filter-item" data-n="Any cellWidth()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any cellWidth()`

The width of a terminal cell in pixels that bx-tui assumes when it sizes a picture.

- **Returns** 8.


</div>


<div class="bx-filter-item" data-n="Any cellHeight()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any cellHeight()`

The height of a terminal cell in pixels that bx-tui assumes when it sizes a picture.

- **Returns** 16.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any runs( required array bits )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any runs( required array bits )`

Run length encode one color's masks of a sixel band.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `bits` | `array` | yes | &mdash; | One number from 0 to 63 for each column. |

- **Returns** The sixel characters, with !n for runs longer than three.


</div>


<div class="bx-filter-item" data-n="Any runs( required array bits )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any runs( required array bits )`

Run length encode one color's masks of a sixel band.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `bits` | `array` | yes | &mdash; | One number from 0 to 63 for each column. |

- **Returns** The sixel characters, with !n for runs longer than three.


</div>



</div>


</div>

