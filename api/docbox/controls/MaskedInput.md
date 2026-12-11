---
title: "MaskedInput"
summary: "A text field with a fixed pattern."
tags: [api, docbox]
---

# MaskedInput

`controls.MaskedInput` &middot; Class

A text field with a fixed pattern. Attributes: mask, value (the raw characters without the literals), placeholder.
In the mask "9" takes a digit, "a" a letter and "*" any character, every other character is shown as it is, for example
"(999) 999-9999". Keys: typing (only characters that fit the slot), backspace, delete, left, right, home, end, enter
(action "submit"). Every edit answers with "change" and the raw text. Theme tokens: input, input.focus, muted.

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

- **Returns** "masked".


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

<div class="bx-filter-item" data-n="Any prepare( required Any element, required struct state )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any prepare( required Any element, required struct state )`

Fill in the state the first time.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `state` | `struct` | yes | &mdash; | The state struct. |


</div>


<div class="bx-filter-item" data-n="Any slotsOf( required string mask )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any slotsOf( required string mask )`

The slot characters of a mask, in order.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `mask` | `string` | yes | &mdash; | The mask. |

- **Returns** An array of "9", "a" or "*".


</div>


<div class="bx-filter-item" data-n="Any accepts( required string slot, required string char )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any accepts( required string slot, required string char )`

Whether a slot takes a character.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `slot` | `string` | yes | &mdash; | The slot: "9", "a" or "*". |
| `char` | `string` | yes | &mdash; | The typed character. |

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any render( required string mask, required string raw )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any render( required string mask, required string raw )`

The text of the mask filled with the raw characters, "_" for empty slots.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `mask` | `string` | yes | &mdash; | The mask. |
| `raw` | `string` | yes | &mdash; | The raw characters. |

- **Returns** The text.


</div>


<div class="bx-filter-item" data-n="Any position( required string mask, required numeric cursor )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any position( required string mask, required numeric cursor )`

The column of the slot at a raw position.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `mask` | `string` | yes | &mdash; | The mask. |
| `cursor` | `numeric` | yes | &mdash; | The raw position, 0 based. |

- **Returns** The column, 0 based.


</div>



</div>


</div>

