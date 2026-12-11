---
title: "Capabilities"
summary: "What a terminal can do, worked out from the environment."
tags: [api, docbox]
---

# Capabilities

`engines.Capabilities` &middot; Class

What a terminal can do, worked out from the environment. Nothing is assumed: with no terminal, no color and no
mouse are reported, and NO_COLOR always wins.

The environment is passed in as a struct, so the rules can be tested without touching the real one.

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

<div class="bx-filter-item" data-n="Any detect( struct environment = {}, boolean interactive = false, numeric width = 80, numeric height = 24 )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any detect( struct environment = {}, boolean interactive = false, numeric width = 80, numeric height = 24 )`

Detect the capabilities.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `environment` | `struct` | no | `{}` | A struct of environment variables. Used keys: NO_COLOR, COLORTERM, TERM, TERM_PROGRAM, LC_ALL, LC_CTYPE,               LANG, WT_SESSION, KITTY_WINDOW_ID, GHOSTTY_RESOURCES_DIR, TMUX, STY. |
| `interactive` | `boolean` | no | `false` | True when a real terminal is on both ends. |
| `width` | `numeric` | no | `80` | The columns. |
| `height` | `numeric` | no | `24` | The rows. |

- **Returns** A struct { color, unicode, mouse, images, sixel, kitty, width, height, interactive }. color is "truecolor", "256",
        "16" or "none". images is "kitty", "halfblocks" or "none". sixel and kitty are booleans: whether the terminal is
        known to draw sixel or kitty graphics (false when unknown, and always false in tmux and screen, which need
        passthrough). kitty is true when images is "kitty". sixel is true when TERM has "sixel" or is foot, mlterm
        or contour, or TERM_PROGRAM is WezTerm or iTerm.app.


</div>


<div class="bx-filter-item" data-n="Any choose( required struct detected, string color = &quot;auto&quot;, any unicode = auto, any sixel = auto, any kitty = auto )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any choose( required struct detected, string color = "auto", any unicode = auto, any sixel = auto, any kitty = auto )`

Apply what the user asked for on top of what was detected. Asking for more than the terminal can do is allowed:
the user may know better, for example inside a multiplexer.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `detected` | `struct` | yes | &mdash; | The struct from detect(). |
| `color` | `string` | no | `auto` | "auto", "truecolor", "256", "16" or "none". Auto keeps what was detected. |
| `unicode` | `any` | no | `auto` | "auto", true or false. Auto keeps what was detected. |
| `sixel` | `any` | no | `auto` | "auto", true or false. Forces the sixel flag. |
| `kitty` | `any` | no | `auto` | "auto", true or false. Forces the kitty flag and the images value "kitty". |

- **Returns** A new struct with the choices applied.


</div>


<div class="bx-filter-item" data-n="Any detect( struct environment = {}, boolean interactive = false, numeric width = 80, numeric height = 24 )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any detect( struct environment = {}, boolean interactive = false, numeric width = 80, numeric height = 24 )`

Detect the capabilities.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `environment` | `struct` | no | `{}` | A struct of environment variables. Used keys: NO_COLOR, COLORTERM, TERM, TERM_PROGRAM, LC_ALL, LC_CTYPE,               LANG, WT_SESSION, KITTY_WINDOW_ID, GHOSTTY_RESOURCES_DIR, TMUX, STY. |
| `interactive` | `boolean` | no | `false` | True when a real terminal is on both ends. |
| `width` | `numeric` | no | `80` | The columns. |
| `height` | `numeric` | no | `24` | The rows. |

- **Returns** A struct { color, unicode, mouse, images, sixel, kitty, width, height, interactive }. color is "truecolor", "256",
        "16" or "none". images is "kitty", "halfblocks" or "none". sixel and kitty are booleans: whether the terminal is
        known to draw sixel or kitty graphics (false when unknown, and always false in tmux and screen, which need
        passthrough). kitty is true when images is "kitty". sixel is true when TERM has "sixel" or is foot, mlterm
        or contour, or TERM_PROGRAM is WezTerm or iTerm.app.


</div>


<div class="bx-filter-item" data-n="Any choose( required struct detected, string color = &quot;auto&quot;, any unicode = auto, any sixel = auto, any kitty = auto )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any choose( required struct detected, string color = "auto", any unicode = auto, any sixel = auto, any kitty = auto )`

Apply what the user asked for on top of what was detected. Asking for more than the terminal can do is allowed:
the user may know better, for example inside a multiplexer.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `detected` | `struct` | yes | &mdash; | The struct from detect(). |
| `color` | `string` | no | `auto` | "auto", "truecolor", "256", "16" or "none". Auto keeps what was detected. |
| `unicode` | `any` | no | `auto` | "auto", true or false. Auto keeps what was detected. |
| `sixel` | `any` | no | `auto` | "auto", true or false. Forces the sixel flag. |
| `kitty` | `any` | no | `auto` | "auto", true or false. Forces the kitty flag and the images value "kitty". |

- **Returns** A new struct with the choices applied.


</div>



</div>


</div>

