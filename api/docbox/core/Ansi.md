---
title: "Ansi"
summary: "Turns a Style into ANSI SGR codes."
tags: [api, docbox]
---

# Ansi

`core.Ansi` &middot; Class

Turns a Style into ANSI SGR codes. Buffer.toAnsi() and engines that write to a real terminal use it.

Named colors use the 16 standard codes (30 to 37 and 90 to 97), so the user's own palette decides the exact shade.
Indexed colors use 38;5;n and RGB colors use 38;2;r;g;b. Backgrounds add 10 to the standard codes and use 48 instead of 38.

Example:

  Ansi::codes( new Style().bold().foreground( Color::named( "red" ) ) );   // "1;31"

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

<div class="bx-filter-item" data-n="Any esc()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any esc()`

The escape character, code 27, that starts every ANSI sequence.

- **Returns** A one character string.


</div>


<div class="bx-filter-item" data-n="Any codes( required Any style, string level = &quot;truecolor&quot; )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any codes( required Any style, string level = "truecolor" )`

The SGR parameters for a style. The flags come first, in the order bold, dim, italic, underline, reverse, strike,
then the foreground and then the background.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `style` | `Any` | yes | &mdash; | The Style to translate. |
| `level` | `string` | no | `truecolor` | How many colors the terminal shows: "truecolor" (default), "256", "16" or "none". Colors are        reduced to the nearest one that fits, and "none" leaves colors out but keeps bold, italic and the other flags. |

- **Returns** The parameters joined with semicolons, such as "1;31". An empty string when the style draws nothing special.


</div>


<div class="bx-filter-item" data-n="Any color( required Any color, required boolean background )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any color( required Any color, required boolean background )`

The SGR parameters for one color.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `color` | `Any` | yes | &mdash; | The Color to translate. |
| `background` | `boolean` | yes | &mdash; | True for a background color, false for a foreground color. |

- **Returns** A number such as 31, or text such as "38;5;208" or "48;2;1;2;3". An empty string for Color::none().


</div>


<div class="bx-filter-item" data-n="Any reduce( required Any color, required string level )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any reduce( required Any color, required string level )`

The nearest color a terminal with a smaller palette can show.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `color` | `Any` | yes | &mdash; | The Color to reduce. |
| `level` | `string` | yes | &mdash; | "truecolor" (nothing changes), "256" or "16". |

- **Returns** A Color. "256" turns an rgb color into an index color, and "16" turns rgb and index colors into one of the 16 names.


</div>


<div class="bx-filter-item" data-n="Any rgbOf( required Any color )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any rgbOf( required Any color )`

The red, green and blue of any color.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `color` | `Any` | yes | &mdash; | The Color. |

- **Returns** An array of three numbers, or an empty array for Color::none().


</div>


<div class="bx-filter-item" data-n="Any codes( required Any style, string level = &quot;truecolor&quot; )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any codes( required Any style, string level = "truecolor" )`

The SGR parameters for a style. The flags come first, in the order bold, dim, italic, underline, reverse, strike,
then the foreground and then the background.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `style` | `Any` | yes | &mdash; | The Style to translate. |
| `level` | `string` | no | `truecolor` | How many colors the terminal shows: "truecolor" (default), "256", "16" or "none". Colors are        reduced to the nearest one that fits, and "none" leaves colors out but keeps bold, italic and the other flags. |

- **Returns** The parameters joined with semicolons, such as "1;31". An empty string when the style draws nothing special.


</div>


<div class="bx-filter-item" data-n="Any color( required Any color, required boolean background )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any color( required Any color, required boolean background )`

The SGR parameters for one color.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `color` | `Any` | yes | &mdash; | The Color to translate. |
| `background` | `boolean` | yes | &mdash; | True for a background color, false for a foreground color. |

- **Returns** A number such as 31, or text such as "38;5;208" or "48;2;1;2;3". An empty string for Color::none().


</div>


<div class="bx-filter-item" data-n="Any rgbOf( required Any color )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any rgbOf( required Any color )`

The red, green and blue of any color.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `color` | `Any` | yes | &mdash; | The Color. |

- **Returns** An array of three numbers, or an empty array for Color::none().


</div>


<div class="bx-filter-item" data-n="Any reduce( required Any color, required string level )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any reduce( required Any color, required string level )`

The nearest color a terminal with a smaller palette can show.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `color` | `Any` | yes | &mdash; | The Color to reduce. |
| `level` | `string` | yes | &mdash; | "truecolor" (nothing changes), "256" or "16". |

- **Returns** A Color. "256" turns an rgb color into an index color, and "16" turns rgb and index colors into one of the 16 names.


</div>


<div class="bx-filter-item" data-n="Any esc()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any esc()`

The escape character, code 27, that starts every ANSI sequence.

- **Returns** A one character string.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any work( required Any style, required string level )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any work( required Any style, required string level )`

The work of codes(), without the cache.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `style` | `Any` | yes | &mdash; | The Style to translate. |
| `level` | `string` | yes | &mdash; | The color level. |

- **Returns** The parameters joined with semicolons.


</div>


<div class="bx-filter-item" data-n="Any palette()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any palette()`

The red, green and blue of the 16 standard colors, in palette order.

- **Returns** An array of 16 arrays of three numbers.


</div>


<div class="bx-filter-item" data-n="Any indexToRgb( required numeric number )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any indexToRgb( required numeric number )`

The red, green and blue of a color of the 256 color palette.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `number` | `numeric` | yes | &mdash; | The palette index, 0 to 255. |

- **Returns** An array of three numbers.


</div>


<div class="bx-filter-item" data-n="Any nearestIndex( required numeric red, required numeric green, required numeric blue )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any nearestIndex( required numeric red, required numeric green, required numeric blue )`

The index of the 256 color palette nearest to a color, looking at the 6x6x6 cube and the gray ramp.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `red` | `numeric` | yes | &mdash; | 0 to 255. |
| `green` | `numeric` | yes | &mdash; | 0 to 255. |
| `blue` | `numeric` | yes | &mdash; | 0 to 255. |

- **Returns** A number from 16 to 255.


</div>


<div class="bx-filter-item" data-n="Any indexToRgb( required numeric number )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any indexToRgb( required numeric number )`

The red, green and blue of a color of the 256 color palette.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `number` | `numeric` | yes | &mdash; | The palette index, 0 to 255. |

- **Returns** An array of three numbers.


</div>


<div class="bx-filter-item" data-n="Any palette()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any palette()`

The red, green and blue of the 16 standard colors, in palette order.

- **Returns** An array of 16 arrays of three numbers.


</div>


<div class="bx-filter-item" data-n="Any work( required Any style, required string level )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any work( required Any style, required string level )`

The work of codes(), without the cache.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `style` | `Any` | yes | &mdash; | The Style to translate. |
| `level` | `string` | yes | &mdash; | The color level. |

- **Returns** The parameters joined with semicolons.


</div>


<div class="bx-filter-item" data-n="Any nearestIndex( required numeric red, required numeric green, required numeric blue )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any nearestIndex( required numeric red, required numeric green, required numeric blue )`

The index of the 256 color palette nearest to a color, looking at the 6x6x6 cube and the gray ramp.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `red` | `numeric` | yes | &mdash; | 0 to 255. |
| `green` | `numeric` | yes | &mdash; | 0 to 255. |
| `blue` | `numeric` | yes | &mdash; | 0 to 255. |

- **Returns** A number from 16 to 255.


</div>



</div>


</div>

