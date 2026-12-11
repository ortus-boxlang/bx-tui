---
title: "ScriptedPty"
summary: "A Pty that runs no process."
tags: [api, docbox]
---

# ScriptedPty

`terminal.ScriptedPty` &middot; Class

A Pty that runs no process. It plays back chunks of output that were recorded or written by hand, one chunk for each
read(), and keeps everything the app writes so a test can look at it. Golden screens and specs use it, so they need no
python and no child.

The child is "alive" while chunks are left, and "exits" with the code given once the last chunk was read. Pass
keepOpen to have it stay alive after the last chunk, like a shell waiting for input.

Example:

  pty = new ScriptedPty( [ "$ ", "hello" & char( 13 ) & char( 10 ) ], { cols : 40, rows : 10 } );
  pty.read();            // "$ "
  pty.write( "ls" );
  pty.written();         // "ls"

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `chunks` | `array` | &mdash; | The chunks left to play. |
| `sent` | `string` | &mdash; | Everything the app wrote. |
| `cols` | `numeric` | &mdash; | Columns. |
| `rows` | `numeric` | &mdash; | Rows. |
| `keepOpen` | `boolean` | &mdash; | Whether the child stays alive after the last chunk. |
| `finalCode` | `numeric` | &mdash; | The exit code once the chunks ran out. |
| `resizes` | `array` | &mdash; | The sizes the app asked for, as an array of { cols, rows }. |
| `closed` | `boolean` | &mdash; | True after close(). |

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

<div class="bx-filter-item" data-n="Any init( array chunks = [], struct options = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( array chunks = [], struct options = {} )`

Create a scripted Pty.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `chunks` | `array` | no | `[]` | An array of strings, played one for each read(). |
| `options` | `struct` | no | `{}` | cols (80), rows (24), exitCode (0) and keepOpen (false). |

- **Returns** The new ScriptedPty.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any push( required string chunk )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any push( required string chunk )`

Add a chunk to play after the others.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `chunk` | `string` | yes | &mdash; | The text. |

- **Returns** This Pty.


</div>


<div class="bx-filter-item" data-n="Any read()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any read()`

The next chunk.

- **Returns** The text, or an empty string when none is left.


</div>


<div class="bx-filter-item" data-n="Any write( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any write( required string text )`

Keep what the app sent.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |

- **Returns** This Pty.


</div>


<div class="bx-filter-item" data-n="Any resize( required numeric cols, required numeric rows )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any resize( required numeric cols, required numeric rows )`

Keep the size the app asked for.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `cols` | `numeric` | yes | &mdash; | The columns. |
| `rows` | `numeric` | yes | &mdash; | The rows. |

- **Returns** This Pty.


</div>


<div class="bx-filter-item" data-n="Any alive()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any alive()`

Whether chunks are left or the child was kept open.

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any exitCode()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any exitCode()`

The exit code.

- **Returns** The code, or null while alive.


</div>


<div class="bx-filter-item" data-n="Any pid()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any pid()`

The process id.

- **Returns** Always 0: there is no process.


</div>


<div class="bx-filter-item" data-n="Any size()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any size()`

The size.

- **Returns** A struct { cols, rows }.


</div>


<div class="bx-filter-item" data-n="Any written()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any written()`

Everything the app wrote with write().

- **Returns** The text.


</div>


<div class="bx-filter-item" data-n="Any resized()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any resized()`

The sizes the app asked for with resize(), in order.

- **Returns** An array of structs { cols, rows }.


</div>


<div class="bx-filter-item" data-n="Any close()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any close()`

Stop playing.


</div>



</div>


</div>

