---
title: "Engine"
summary: "The contract every terminal backend follows."
tags: [api, docbox]
---

# Engine

`core.Engine` &middot; Interface

The contract every terminal backend follows. An engine owns the real (or simulated) terminal: it reports what
the terminal can do, draws a Buffer on it and hands back input as Events.

The core never talks to a terminal directly. It builds a Buffer, diffs it against the last one and gives the
engine the changes to draw. There are three engines: TamboUI on the JVM, ratatui on MatchBox and the
MemoryEngine everywhere, which keeps the screen in memory for tests and recordings.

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

<div class="bx-filter-item" data-n="any name()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `any name()`

The engine's name.

- **Returns** "memory", "tamboui" or "ratatui".


</div>


<div class="bx-filter-item" data-n="any capabilities()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `any capabilities()`

What the terminal can do.

- **Returns** A struct { color, unicode, mouse, images, sixel, kitty, width, height, interactive }. color is "truecolor",
        "256", "16" or "none". images is "kitty", "halfblocks" or "none" (the memory engine gives an array of the
        protocols that work). sixel and kitty are booleans, false when unknown.


</div>


<div class="bx-filter-item" data-n="any size()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `any size()`

The terminal size right now.

- **Returns** A Size.


</div>


<div class="bx-filter-item" data-n="any enter( required string mode )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `any enter( required string mode )`

Take over the terminal.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `mode` | `string` | yes | &mdash; | "fullscreen" uses the whole screen and restores it on leave. "inline" draws below the prompt. |


</div>


<div class="bx-filter-item" data-n="any leave()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `any leave()`

Give the terminal back and restore it as it was before enter.


</div>


<div class="bx-filter-item" data-n="any present( required Any buffer, array patches )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `any present( required Any buffer, array patches )`

Draw a frame.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `buffer` | `Any` | yes | &mdash; | The new frame, as a Buffer. |
| `patches` | `array` | no | &mdash; | The cells that changed since the last frame, as returned by Buffer.diff. Leave it out to draw everything. |


</div>


<div class="bx-filter-item" data-n="any poll( required numeric timeoutMilliseconds )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `any poll( required numeric timeoutMilliseconds )`

Wait for input.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `timeoutMilliseconds` | `numeric` | yes | &mdash; | How long to wait at most. 0 returns at once. |

- **Returns** The next Event, or null when nothing arrived in time.


</div>


<div class="bx-filter-item" data-n="any setTitle( required string title )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `any setTitle( required string title )`

Set the window or tab title.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `title` | `string` | yes | &mdash; | The text to show. |


</div>


<div class="bx-filter-item" data-n="any raw( required string bytes )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `any raw( required string bytes )`

Write bytes to the terminal as they are, after the frame was flushed, at the cursor position the caller set in the
bytes themselves (the run loop starts a payload with a cursor move). Used for sixel and kitty graphics. Optional in
spirit: an engine that cannot do it returns false and the caller falls back to cells.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `bytes` | `string` | yes | &mdash; | The text to write. |

- **Returns** True when the engine took the bytes.


</div>



</div>


</div>

