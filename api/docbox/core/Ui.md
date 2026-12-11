---
title: "Ui"
summary: "Small helpers the controls share: cutting and aligning text by columns, reading tag attributes that arrive as strings, and turning an event into a typed character."
tags: [api, docbox]
---

# Ui

`core.Ui` &middot; Class

Small helpers the controls share: cutting and aligning text by columns, reading tag attributes that arrive as
strings, and turning an event into a typed character.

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

<div class="bx-filter-item" data-n="Any clip( required string text, required numeric width )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any clip( required string text, required numeric width )`

Cut text to a number of columns. Wide characters count two.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |
| `width` | `numeric` | yes | &mdash; | The most columns to keep. |

- **Returns** The text, cut so it fits.


</div>


<div class="bx-filter-item" data-n="Any ellipsize( required string text, required numeric width )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any ellipsize( required string text, required numeric width )`

Cut a text to a number of columns and end it with an ellipsis when it was cut. The ellipsis counts in the width.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |
| `width` | `numeric` | yes | &mdash; | The columns. One column leaves just the ellipsis, zero or less leaves nothing. |

- **Returns** The text when it fits, otherwise the cut text and a trailing ellipsis.


</div>


<div class="bx-filter-item" data-n="Any bytes( required numeric count )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any bytes( required numeric count )`

A size in bytes as people read it: 900 B, 12 KB, 1.4 GB. One decimal, and a trailing .0 is dropped.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `count` | `numeric` | yes | &mdash; | The bytes. |

- **Returns** The text.


</div>


<div class="bx-filter-item" data-n="Any hints( required array pairs, required numeric width )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any hints( required array pairs, required numeric width )`

The text of a row of key hints, as in the bottom bar of an app: a space, then each pair as the key, a space, the
words and three spaces. Pairs that do not fit are left out. The result is padded to the width.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `pairs` | `array` | yes | &mdash; | An array of [ key, words ] arrays. |
| `width` | `numeric` | yes | &mdash; | The columns of the bar. |

- **Returns** The text, exactly width columns wide.


</div>


<div class="bx-filter-item" data-n="Any head( required string text, required numeric count )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any head( required string text, required numeric count )`

The first characters of a text. Unlike left(), a count of 0 gives an empty string.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |
| `count` | `numeric` | yes | &mdash; | How many characters. |

- **Returns** The characters.


</div>


<div class="bx-filter-item" data-n="Any tail( required string text, required numeric start )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any tail( required string text, required numeric start )`

The rest of a text from a position. Past the end it gives an empty string.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |
| `start` | `numeric` | yes | &mdash; | The first character to keep, counted from 1. |

- **Returns** The characters.


</div>


<div class="bx-filter-item" data-n="Any fit( required string text, required numeric width, string how = &quot;left&quot; )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any fit( required string text, required numeric width, string how = "left" )`

Cut and pad text to exactly a number of columns.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |
| `width` | `numeric` | yes | &mdash; | The columns. |
| `how` | `string` | no | `left` | "left", "center" or "right". |

- **Returns** The text.


</div>


<div class="bx-filter-item" data-n="Any wrap( required string text, required numeric width )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any wrap( required string text, required numeric width )`

Break text into lines of at most a width, at spaces. A word longer than the width is cut. Line breaks in the text stay.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |
| `width` | `numeric` | yes | &mdash; | The columns. |

- **Returns** An array of lines.


</div>


<div class="bx-filter-item" data-n="Any flag( required struct attributes, required string key, boolean default = false )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any flag( required struct attributes, required string key, boolean default = false )`

An attribute as true or false. Tag attributes arrive as strings, so "true", "yes" and "1" are true.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `attributes` | `struct` | yes | &mdash; | The attribute struct. |
| `key` | `string` | yes | &mdash; | The attribute name. |
| `default` | `boolean` | no | `false` | The value when it is not set. |

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any number( required struct attributes, required string key, required numeric default )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any number( required struct attributes, required string key, required numeric default )`

An attribute as a number.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `attributes` | `struct` | yes | &mdash; | The attribute struct. |
| `key` | `string` | yes | &mdash; | The attribute name. |
| `default` | `numeric` | yes | &mdash; | The value when it is not set or not a number. |

- **Returns** A number.


</div>


<div class="bx-filter-item" data-n="Any list( required struct attributes, required string key )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any list( required struct attributes, required string key )`

An attribute as an array. A string such as "red,green" is split at commas, so a tag can give a short list.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `attributes` | `struct` | yes | &mdash; | The attribute struct. |
| `key` | `string` | yes | &mdash; | The attribute name. |

- **Returns** A copy of the array, or an empty one when the attribute is not set.


</div>


<div class="bx-filter-item" data-n="Any options( required Any source )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any options( required Any source )`

Options as an array of { value, label }. Each option may be a plain value or a struct with value and label.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `source` | `Any` | yes | &mdash; | An array, or a comma separated string. |

- **Returns** An array of structs.


</div>


<div class="bx-filter-item" data-n="Any typed( required Any event )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any typed( required Any event )`

The character a key event types, or an empty string for a key that types nothing.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `event` | `Any` | yes | &mdash; | A key Event. |

- **Returns** One character, or "".


</div>


<div class="bx-filter-item" data-n="Any move( required numeric index, required string key, required numeric size, numeric page = 5 )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any move( required numeric index, required string key, required numeric size, numeric page = 5 )`

Move a selection in a list of a given size, staying inside it.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `index` | `numeric` | yes | &mdash; | The current position, counted from 1. |
| `key` | `string` | yes | &mdash; | The key name: up, down, home, end, pageup or pagedown. |
| `size` | `numeric` | yes | &mdash; | The number of items. |
| `page` | `numeric` | no | `5` | How many items a page key moves. |

- **Returns** The new position, or the same one when the key moves nothing.


</div>


<div class="bx-filter-item" data-n="Any scrollTo( required numeric top, required numeric index, required numeric visible )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any scrollTo( required numeric top, required numeric index, required numeric visible )`

The first row to show so that the selected row is visible.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `top` | `numeric` | yes | &mdash; | The current first row, counted from 1. |
| `index` | `numeric` | yes | &mdash; | The selected row. |
| `visible` | `numeric` | yes | &mdash; | How many rows fit. |

- **Returns** The new first row.


</div>


<div class="bx-filter-item" data-n="Any action( required string name, required Any value, required string target )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any action( required string name, required Any value, required string target )`

An action struct.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The action name, such as "click" or "change". |
| `value` | `Any` | yes | &mdash; | The value that goes with it. |
| `target` | `string` | yes | &mdash; | The element id. |

- **Returns** A struct { name, value, target }.


</div>


<div class="bx-filter-item" data-n="Any flag( required struct attributes, required string key, boolean default = false )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any flag( required struct attributes, required string key, boolean default = false )`

An attribute as true or false. Tag attributes arrive as strings, so "true", "yes" and "1" are true.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `attributes` | `struct` | yes | &mdash; | The attribute struct. |
| `key` | `string` | yes | &mdash; | The attribute name. |
| `default` | `boolean` | no | `false` | The value when it is not set. |

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any scrollTo( required numeric top, required numeric index, required numeric visible )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any scrollTo( required numeric top, required numeric index, required numeric visible )`

The first row to show so that the selected row is visible.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `top` | `numeric` | yes | &mdash; | The current first row, counted from 1. |
| `index` | `numeric` | yes | &mdash; | The selected row. |
| `visible` | `numeric` | yes | &mdash; | How many rows fit. |

- **Returns** The new first row.


</div>


<div class="bx-filter-item" data-n="Any head( required string text, required numeric count )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any head( required string text, required numeric count )`

The first characters of a text. Unlike left(), a count of 0 gives an empty string.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |
| `count` | `numeric` | yes | &mdash; | How many characters. |

- **Returns** The characters.


</div>


<div class="bx-filter-item" data-n="Any fit( required string text, required numeric width, string how = &quot;left&quot; )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any fit( required string text, required numeric width, string how = "left" )`

Cut and pad text to exactly a number of columns.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |
| `width` | `numeric` | yes | &mdash; | The columns. |
| `how` | `string` | no | `left` | "left", "center" or "right". |

- **Returns** The text.


</div>


<div class="bx-filter-item" data-n="Any number( required struct attributes, required string key, required numeric default )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any number( required struct attributes, required string key, required numeric default )`

An attribute as a number.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `attributes` | `struct` | yes | &mdash; | The attribute struct. |
| `key` | `string` | yes | &mdash; | The attribute name. |
| `default` | `numeric` | yes | &mdash; | The value when it is not set or not a number. |

- **Returns** A number.


</div>


<div class="bx-filter-item" data-n="Any options( required Any source )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any options( required Any source )`

Options as an array of { value, label }. Each option may be a plain value or a struct with value and label.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `source` | `Any` | yes | &mdash; | An array, or a comma separated string. |

- **Returns** An array of structs.


</div>


<div class="bx-filter-item" data-n="Any action( required string name, required Any value, required string target )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any action( required string name, required Any value, required string target )`

An action struct.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The action name, such as "click" or "change". |
| `value` | `Any` | yes | &mdash; | The value that goes with it. |
| `target` | `string` | yes | &mdash; | The element id. |

- **Returns** A struct { name, value, target }.


</div>


<div class="bx-filter-item" data-n="Any ellipsize( required string text, required numeric width )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any ellipsize( required string text, required numeric width )`

Cut a text to a number of columns and end it with an ellipsis when it was cut. The ellipsis counts in the width.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |
| `width` | `numeric` | yes | &mdash; | The columns. One column leaves just the ellipsis, zero or less leaves nothing. |

- **Returns** The text when it fits, otherwise the cut text and a trailing ellipsis.


</div>


<div class="bx-filter-item" data-n="Any move( required numeric index, required string key, required numeric size, numeric page = 5 )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any move( required numeric index, required string key, required numeric size, numeric page = 5 )`

Move a selection in a list of a given size, staying inside it.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `index` | `numeric` | yes | &mdash; | The current position, counted from 1. |
| `key` | `string` | yes | &mdash; | The key name: up, down, home, end, pageup or pagedown. |
| `size` | `numeric` | yes | &mdash; | The number of items. |
| `page` | `numeric` | no | `5` | How many items a page key moves. |

- **Returns** The new position, or the same one when the key moves nothing.


</div>


<div class="bx-filter-item" data-n="Any hints( required array pairs, required numeric width )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any hints( required array pairs, required numeric width )`

The text of a row of key hints, as in the bottom bar of an app: a space, then each pair as the key, a space, the
words and three spaces. Pairs that do not fit are left out. The result is padded to the width.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `pairs` | `array` | yes | &mdash; | An array of [ key, words ] arrays. |
| `width` | `numeric` | yes | &mdash; | The columns of the bar. |

- **Returns** The text, exactly width columns wide.


</div>


<div class="bx-filter-item" data-n="Any tail( required string text, required numeric start )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any tail( required string text, required numeric start )`

The rest of a text from a position. Past the end it gives an empty string.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |
| `start` | `numeric` | yes | &mdash; | The first character to keep, counted from 1. |

- **Returns** The characters.


</div>


<div class="bx-filter-item" data-n="Any list( required struct attributes, required string key )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any list( required struct attributes, required string key )`

An attribute as an array. A string such as "red,green" is split at commas, so a tag can give a short list.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `attributes` | `struct` | yes | &mdash; | The attribute struct. |
| `key` | `string` | yes | &mdash; | The attribute name. |

- **Returns** A copy of the array, or an empty one when the attribute is not set.


</div>


<div class="bx-filter-item" data-n="Any typed( required Any event )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any typed( required Any event )`

The character a key event types, or an empty string for a key that types nothing.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `event` | `Any` | yes | &mdash; | A key Event. |

- **Returns** One character, or "".


</div>


<div class="bx-filter-item" data-n="Any bytes( required numeric count )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any bytes( required numeric count )`

A size in bytes as people read it: 900 B, 12 KB, 1.4 GB. One decimal, and a trailing .0 is dropped.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `count` | `numeric` | yes | &mdash; | The bytes. |

- **Returns** The text.


</div>


<div class="bx-filter-item" data-n="Any wrap( required string text, required numeric width )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any wrap( required string text, required numeric width )`

Break text into lines of at most a width, at spaces. A word longer than the width is cut. Line breaks in the text stay.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |
| `width` | `numeric` | yes | &mdash; | The columns. |

- **Returns** An array of lines.


</div>


<div class="bx-filter-item" data-n="Any clip( required string text, required numeric width )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any clip( required string text, required numeric width )`

Cut text to a number of columns. Wide characters count two.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |
| `width` | `numeric` | yes | &mdash; | The most columns to keep. |

- **Returns** The text, cut so it fits.


</div>



</div>


</div>

