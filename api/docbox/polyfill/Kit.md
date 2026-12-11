---
title: "Kit"
summary: "Small helpers the polyfill controls share: the style of a token that the default theme does not define, a null value, a number clamp and line editing on a plain string."
tags: [api, docbox]
---

# Kit

`polyfill.Kit` &middot; Class

Small helpers the polyfill controls share: the style of a token that the default theme does not define, a null
value, a number clamp and line editing on a plain string.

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

<div class="bx-filter-item" data-n="Any defaults()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any defaults()`

The built in tokens for the polyfill controls. A theme that defines a token overrides it.

- **Returns** A struct of token name to color string or style struct.


</div>


<div class="bx-filter-item" data-n="Any style( required Any scene, required string token )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any style( required Any scene, required string token )`

The Style of a token. The theme wins when it defines the token or a parent other than "text", else the built in
default applies, else the theme fallback.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `scene` | `Any` | yes | &mdash; | The Scene. |
| `token` | `string` | yes | &mdash; | The token name such as "syntax.keyword". |

- **Returns** A Style.


</div>


<div class="bx-filter-item" data-n="Any none()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any none()`

A null value, written once because javacast is long to type.

- **Returns** Null.


</div>


<div class="bx-filter-item" data-n="Any clamp( required numeric value, required numeric low, required numeric high )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any clamp( required numeric value, required numeric low, required numeric high )`

Keep a number inside a range.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `value` | `numeric` | yes | &mdash; | The number. |
| `low` | `numeric` | yes | &mdash; | The smallest allowed. |
| `high` | `numeric` | yes | &mdash; | The largest allowed. |

- **Returns** The number, moved into the range.


</div>


<div class="bx-filter-item" data-n="Any zeros( required numeric value, required numeric width )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any zeros( required numeric value, required numeric width )`

Pad a number with zeros on the left.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `value` | `numeric` | yes | &mdash; | The number. |
| `width` | `numeric` | yes | &mdash; | The digits to give. |

- **Returns** The text.


</div>


<div class="bx-filter-item" data-n="Any lines( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any lines( required string text )`

Split text into lines, keeping empty lines, on every runtime.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |

- **Returns** An array with at least one line.


</div>


<div class="bx-filter-item" data-n="Any edit( required string value, required numeric cursor, required Any event, numeric limit = 100000 )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any edit( required string value, required numeric cursor, required Any event, numeric limit = 100000 )`

Apply a typed key to a single line of text and its cursor. Handles typing, backspace, delete, left, right, home
and end. The same edit rules as the text input.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `value` | `string` | yes | &mdash; | The text. |
| `cursor` | `numeric` | yes | &mdash; | The cursor, 0 to the length. |
| `event` | `Any` | yes | &mdash; | The key Event. |
| `limit` | `numeric` | no | `100000` | The longest text allowed. |

- **Returns** A struct { value, cursor, used } where used says whether the key was an edit key.


</div>


<div class="bx-filter-item" data-n="Any field( required Any scene, required Any area, required string shown, required numeric cursor, required Any style )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any field( required Any scene, required Any area, required string shown, required numeric cursor, required Any style )`

Draw one line field: the text scrolled so the cursor shows, underscores for empty space, and the cursor cell.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `scene` | `Any` | yes | &mdash; | The Scene. |
| `area` | `Any` | yes | &mdash; | The Rect of the one line. |
| `shown` | `string` | yes | &mdash; | The text to show. |
| `cursor` | `numeric` | yes | &mdash; | The cursor, or -1 for none. |
| `style` | `Any` | yes | &mdash; | The Style of the text. |


</div>


<div class="bx-filter-item" data-n="Any none()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any none()`

A null value, written once because javacast is long to type.

- **Returns** Null.


</div>


<div class="bx-filter-item" data-n="Any lines( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any lines( required string text )`

Split text into lines, keeping empty lines, on every runtime.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |

- **Returns** An array with at least one line.


</div>


<div class="bx-filter-item" data-n="Any clamp( required numeric value, required numeric low, required numeric high )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any clamp( required numeric value, required numeric low, required numeric high )`

Keep a number inside a range.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `value` | `numeric` | yes | &mdash; | The number. |
| `low` | `numeric` | yes | &mdash; | The smallest allowed. |
| `high` | `numeric` | yes | &mdash; | The largest allowed. |

- **Returns** The number, moved into the range.


</div>


<div class="bx-filter-item" data-n="Any edit( required string value, required numeric cursor, required Any event, numeric limit = 100000 )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any edit( required string value, required numeric cursor, required Any event, numeric limit = 100000 )`

Apply a typed key to a single line of text and its cursor. Handles typing, backspace, delete, left, right, home
and end. The same edit rules as the text input.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `value` | `string` | yes | &mdash; | The text. |
| `cursor` | `numeric` | yes | &mdash; | The cursor, 0 to the length. |
| `event` | `Any` | yes | &mdash; | The key Event. |
| `limit` | `numeric` | no | `100000` | The longest text allowed. |

- **Returns** A struct { value, cursor, used } where used says whether the key was an edit key.


</div>


<div class="bx-filter-item" data-n="Any zeros( required numeric value, required numeric width )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any zeros( required numeric value, required numeric width )`

Pad a number with zeros on the left.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `value` | `numeric` | yes | &mdash; | The number. |
| `width` | `numeric` | yes | &mdash; | The digits to give. |

- **Returns** The text.


</div>


<div class="bx-filter-item" data-n="Any defaults()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any defaults()`

The built in tokens for the polyfill controls. A theme that defines a token overrides it.

- **Returns** A struct of token name to color string or style struct.


</div>


<div class="bx-filter-item" data-n="Any field( required Any scene, required Any area, required string shown, required numeric cursor, required Any style )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any field( required Any scene, required Any area, required string shown, required numeric cursor, required Any style )`

Draw one line field: the text scrolled so the cursor shows, underscores for empty space, and the cursor cell.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `scene` | `Any` | yes | &mdash; | The Scene. |
| `area` | `Any` | yes | &mdash; | The Rect of the one line. |
| `shown` | `string` | yes | &mdash; | The text to show. |
| `cursor` | `numeric` | yes | &mdash; | The cursor, or -1 for none. |
| `style` | `Any` | yes | &mdash; | The Style of the text. |


</div>


<div class="bx-filter-item" data-n="Any style( required Any scene, required string token )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any style( required Any scene, required string token )`

The Style of a token. The theme wins when it defines the token or a parent other than "text", else the built in
default applies, else the theme fallback.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `scene` | `Any` | yes | &mdash; | The Scene. |
| `token` | `string` | yes | &mdash; | The token name such as "syntax.keyword". |

- **Returns** A Style.


</div>



</div>


</div>

