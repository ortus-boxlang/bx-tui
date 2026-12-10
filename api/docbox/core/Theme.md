---
title: "Theme"
summary: "A set of named styles."
tags: [api, docbox]
---

# Theme

`core.Theme` &middot; Class

A set of named styles. A control asks for a token such as "button.focus" and gets a Style, so no control hard codes a
color. Tokens are dotted: asking for "button.focus" when it is not set falls back to "button", then to "text", then to
an empty Style.

A token is written as a color string ("#7aa2f7", "red") for the foreground, or as a struct with any of fg, bg, bold,
dim, italic, underline, reverse and strike.

Example:

  theme = new Theme( { text : "white", primary : { fg : "#7aa2f7", bold : true }, "button.focus" : { reverse : true } } );
  theme.style( "button.focus" );

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `tokens` | `struct` | &mdash; | The token map as given. |
| `styles` | `struct` | &mdash; | The styles built from the tokens, by token name. |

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
<button type="button" class="bx-filter-chip" :class="{ 'bx-filter-chip-on': k==='private' }" @click="k='private'">Private</button>
</div>


<div x-show="(k==='all'||k==='constructor')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Constructor

<div class="bx-filter-item" data-n="Any init( struct tokens = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( struct tokens = {} )`

Create a theme.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `tokens` | `struct` | no | `{}` | A struct of token name to color string or style struct. |

- **Returns** The theme.
- **@throws** InvalidColor When a color in a token is not valid.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any style( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any style( required string name )`

The Style of a token, with fallback to its parents.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | A token name such as "button.focus". |

- **Returns** A Style. Empty when nothing matches.


</div>


<div class="bx-filter-item" data-n="Any has( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any has( required string name )`

Whether a token is set exactly, with no fallback.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The token name. |

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any tokens()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any tokens()`

The token map, to extend a theme.

- **Returns** A copy of the tokens struct.


</div>


<div class="bx-filter-item" data-n="Any extend( required struct changes )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any extend( required struct changes )`

A new theme with some tokens changed or added.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `changes` | `struct` | yes | &mdash; | The tokens to set. |

- **Returns** A new Theme. This one is not changed.


</div>


<div class="bx-filter-item" data-n="Any build( required Any value )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any build( required Any value )`

Build a Style from a token value.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `value` | `Any` | yes | &mdash; | A color string, or a struct with fg, bg and flags. |

- **Returns** A Style.
- **@throws** InvalidColor When a color is not valid.


</div>


<div class="bx-filter-item" data-n="Any build( required Any value )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any build( required Any value )`

Build a Style from a token value.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `value` | `Any` | yes | &mdash; | A color string, or a struct with fg, bg and flags. |

- **Returns** A Style.
- **@throws** InvalidColor When a color is not valid.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any color( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any color( required string text )`

A color from text: "#rrggbb", "#rgb", or a color name such as "bright-red".

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The color text. |

- **Returns** A Color.


</div>


<div class="bx-filter-item" data-n="Any color( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any color( required string text )`

A color from text: "#rrggbb", "#rgb", or a color name such as "bright-red".

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The color text. |

- **Returns** A Color.


</div>



</div>


</div>

