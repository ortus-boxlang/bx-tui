---
title: "Color"
summary: "An immutable terminal color."
tags: [api, docbox]
---

# Color

`core.Color` &middot; Class

An immutable terminal color. Build one with a static factory, never with new.

  Color::named( "red" )               one of the 16 standard colors
  Color::index( 208 )                 one of the 256 palette colors
  Color::rgb( 122, 162, 247 )         a true color
  Color::hex( "#7aa2f7" )             a true color from a hex string
  Color::none()                       no color, so the terminal default shows through

A named color keeps its name instead of turning into numbers. That lets each engine map it to the
palette the user chose for their terminal. Every factory that can fail throws an InvalidColor error.

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `kind` | `string` | &mdash; | What kind of color this is: none, named, index or rgb. |
| `value` | `any` | &mdash; | The color name, the palette index, or a struct with red, green and blue. An empty string for none. |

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

<div class="bx-filter-item" data-n="Any init( required string kind, required Any value )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( required string kind, required Any value )`

Internal. Use a static factory instead, which checks its input.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `kind` | `string` | yes | &mdash; | none, named, index or rgb. |
| `value` | `Any` | yes | &mdash; | The color name, the palette index, a struct with red, green and blue, or an empty string for none. |

- **Returns** The new Color.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any kind()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any kind()`

What kind of color this is.

- **Returns** none, named, index or rgb.


</div>


<div class="bx-filter-item" data-n="Any value()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any value()`

The color's data. Its type depends on kind(): a name for named, a number for index,
a struct { red, green, blue } for rgb, and an empty string for none.

- **Returns** The value.


</div>


<div class="bx-filter-item" data-n="Any channels()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any channels()`

The red, green and blue parts of a true color.

- **Returns** An array [ red, green, blue ] of whole numbers from 0 to 255.
- **@throws** InvalidColor When the color is not a true color (a named or indexed color has no fixed parts).


</div>


<div class="bx-filter-item" data-n="Any toHex()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any toHex()`

A true color as a lower case hex string with a leading hash, such as #00ff78.

- **Returns** The six digit hex string.
- **@throws** InvalidColor When the color is not a true color.


</div>


<div class="bx-filter-item" data-n="Any mix( required Any other, required numeric amount )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any mix( required Any other, required numeric amount )`

A color between this one and another, for fades and gradients. Each part is rounded down, like the TuiKit mix of BxOS.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `other` | `Any` | yes | &mdash; | The color at an amount of 1, a true color. |
| `amount` | `numeric` | yes | &mdash; | How far to go from this color to the other, held to 0 through 1. |

- **Returns** A true color.
- **@throws** InvalidColor When either color is not a true color.


</div>


<div class="bx-filter-item" data-n="Any isNone()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any isNone()`

Whether this is the no color value.

- **Returns** True when kind() is none.


</div>


<div class="bx-filter-item" data-n="Any equals( required Any other )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any equals( required Any other )`

Whether another Color is the same color. Colors are equal when their text forms match,
so rgb( 255, 0, 0 ) and named( "red" ) are different.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `other` | `Any` | yes | &mdash; | The Color to compare with. |

- **Returns** True when both are the same color.


</div>


<div class="bx-filter-item" data-n="Any toString()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any toString()`

A short text form for logs and test failures, such as Color(red), Color(index 208) or Color(rgb 1,2,3).

- **Returns** The text.


</div>


<div class="bx-filter-item" data-n="Any names()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any names()`

The 16 standard color names, in palette order: black, red, green, yellow, blue, magenta, cyan and white,
then the same eight with a bright- prefix.

- **Returns** An array of 16 names.


</div>


<div class="bx-filter-item" data-n="Any none()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any none()`

No color. A Style with this color leaves the terminal default in place.

- **Returns** A Color of kind none.


</div>


<div class="bx-filter-item" data-n="Any named( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any named( required string name )`

One of the 16 standard colors, by name. The name ignores case and spaces around it, and an underscore
counts as a hyphen, so Bright_Blue is the same as bright-blue.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | One of the names returned by names(). |

- **Returns** A Color of kind named, holding the normalized name.
- **@throws** InvalidColor When the name is not one of the 16.


</div>


<div class="bx-filter-item" data-n="Any index( required numeric number )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any index( required numeric number )`

One of the 256 palette colors, by number.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `number` | `numeric` | yes | &mdash; | A whole number from 0 to 255. |

- **Returns** A Color of kind index.
- **@throws** InvalidColor When the number is not a whole number from 0 to 255.


</div>


<div class="bx-filter-item" data-n="Any rgb( required numeric red, required numeric green, required numeric blue )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any rgb( required numeric red, required numeric green, required numeric blue )`

A true color from its red, green and blue parts.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `red` | `numeric` | yes | &mdash; | A whole number from 0 to 255. |
| `green` | `numeric` | yes | &mdash; | A whole number from 0 to 255. |
| `blue` | `numeric` | yes | &mdash; | A whole number from 0 to 255. |

- **Returns** A Color of kind rgb.
- **@throws** InvalidColor When a part is not a whole number from 0 to 255.


</div>


<div class="bx-filter-item" data-n="Any hex( required string value )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any hex( required string value )`

A true color from a hex string. A leading hash is optional, and three digits such as fff mean ffffff.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `value` | `string` | yes | &mdash; | Three or six hex digits, with or without a leading hash. |

- **Returns** A Color of kind rgb.
- **@throws** InvalidColor When the value is not three or six hex digits.


</div>


<div class="bx-filter-item" data-n="Any named( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any named( required string name )`

One of the 16 standard colors, by name. The name ignores case and spaces around it, and an underscore
counts as a hyphen, so Bright_Blue is the same as bright-blue.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | One of the names returned by names(). |

- **Returns** A Color of kind named, holding the normalized name.
- **@throws** InvalidColor When the name is not one of the 16.


</div>


<div class="bx-filter-item" data-n="Any none()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any none()`

No color. A Style with this color leaves the terminal default in place.

- **Returns** A Color of kind none.


</div>


<div class="bx-filter-item" data-n="Any rgb( required numeric red, required numeric green, required numeric blue )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any rgb( required numeric red, required numeric green, required numeric blue )`

A true color from its red, green and blue parts.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `red` | `numeric` | yes | &mdash; | A whole number from 0 to 255. |
| `green` | `numeric` | yes | &mdash; | A whole number from 0 to 255. |
| `blue` | `numeric` | yes | &mdash; | A whole number from 0 to 255. |

- **Returns** A Color of kind rgb.
- **@throws** InvalidColor When a part is not a whole number from 0 to 255.


</div>


<div class="bx-filter-item" data-n="Any hex( required string value )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any hex( required string value )`

A true color from a hex string. A leading hash is optional, and three digits such as fff mean ffffff.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `value` | `string` | yes | &mdash; | Three or six hex digits, with or without a leading hash. |

- **Returns** A Color of kind rgb.
- **@throws** InvalidColor When the value is not three or six hex digits.


</div>


<div class="bx-filter-item" data-n="Any index( required numeric number )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any index( required numeric number )`

One of the 256 palette colors, by number.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `number` | `numeric` | yes | &mdash; | A whole number from 0 to 255. |

- **Returns** A Color of kind index.
- **@throws** InvalidColor When the number is not a whole number from 0 to 255.


</div>


<div class="bx-filter-item" data-n="Any names()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any names()`

The 16 standard color names, in palette order: black, red, green, yellow, blue, magenta, cyan and white,
then the same eight with a bright- prefix.

- **Returns** An array of 16 names.


</div>



</div>


</div>

