---
title: "Image"
summary: "An image drawn with characters, or with sixel or kitty graphics where the terminal has them."
tags: [api, docbox]
---

# Image

`controls.Image` &middot; Class

An image drawn with characters, or with sixel or kitty graphics where the terminal has them. Attributes: pixels (rows
of colors, see Pixels), ppm (PPM text, P3), src (a file path or the file as binary: PNG, JPEG and the rest of what
Decoder reads, the working folder is the base of a relative path), protocol ("auto", "kitty", "sixel", "halfblocks" or
"text"), mode (the older name for protocol, "halfblocks" or "text"), images (the engine capability: "kitty",
"halfblocks" or "none", used by auto when the frame carries no capabilities), alt (shown when there is no image or the
file cannot be decoded). The image is scaled down or up to fit the area and keeps its shape. "halfblocks" draws two pixels in
each cell with the upper half block, the top pixel as the foreground and the bottom one as the background. "text" is the
fallback for terminals with no color: a ramp of characters from light to dark. "auto" uses halfblocks unless images is "none".
It takes no input and no focus. Theme tokens: muted (the alt text).

Protocol "auto" takes kitty when the engine says kitty is on, else sixel when sixel is on, else half blocks. The
capabilities come from the frame (see Buffer.hints). A sixel or kitty picture is a raw payload on the frame
(Buffer.overlay) that the run loop sends to engine.raw() after the cells, and the cells under it are blank. It assumes
a cell of 8 by 16 pixels. Inline mode never reports sixel or kitty, so it draws half blocks.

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

- **Returns** "image".


</div>


<div class="bx-filter-item" data-n="Any focusable( required Any element )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any focusable( required Any element )`

Whether Tab can move focus to this element.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |

- **Returns** False.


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

Handle a key press. The image takes none.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `event` | `Any` | yes | &mdash; | The key Event. |
| `state` | `struct` | yes | &mdash; | The state struct of the element. |

- **Returns** Null.


</div>


<div class="bx-filter-item" data-n="Any mouse( required Any element, required Any event, required Any area, required struct state )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any mouse( required Any element, required Any event, required Any area, required struct state )`

Handle a mouse event. The image takes none.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `event` | `Any` | yes | &mdash; | The mouse Event. |
| `area` | `Any` | yes | &mdash; | The Rect the element was drawn in. |
| `state` | `struct` | yes | &mdash; | The state struct of the element. |

- **Returns** Null.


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

<div class="bx-filter-item" data-n="Any protocolFor( required Any element, required struct hints )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any protocolFor( required Any element, required struct hints )`

Which way to draw: sixel, kitty, halfblocks or text.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `hints` | `struct` | yes | &mdash; | The capabilities of the engine, from the frame. |

- **Returns** The protocol.


</div>


<div class="bx-filter-item" data-n="Any prepare( required Any element, required struct state, required numeric wide, required numeric tall, required boolean graphic )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any prepare( required Any element, required struct state, required numeric wide, required numeric tall, required boolean graphic )`

Work out the picture for this size and keep it in the state until the source or the size changes.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `state` | `struct` | yes | &mdash; | The state struct. |
| `wide` | `numeric` | yes | &mdash; | The pixels the picture may be wide. |
| `tall` | `numeric` | yes | &mdash; | The pixels it may be tall. |
| `graphic` | `boolean` | yes | &mdash; | True when the picture goes out as sixel or kitty. |

- **Returns** A struct { grid, ints }: the grid of colors and, for graphics, the rows of integers.


</div>


<div class="bx-filter-item" data-n="Any drawGraphic( required Any element, required Any area, required Any scene, required struct state, required string mode, required struct shown )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any drawGraphic( required Any element, required Any area, required Any scene, required struct state, required string mode, required struct shown )`

Draw a sixel or kitty picture: blank the cells it covers and put the payload on the frame.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `area` | `Any` | yes | &mdash; | The Rect. |
| `scene` | `Any` | yes | &mdash; | The Scene. |
| `state` | `struct` | yes | &mdash; | The state struct. |
| `mode` | `string` | yes | &mdash; | "sixel" or "kitty". |
| `shown` | `struct` | yes | &mdash; | The picture from prepare(). |


</div>



</div>


</div>

