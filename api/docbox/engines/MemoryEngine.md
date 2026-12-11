---
title: "MemoryEngine"
summary: "An engine with no terminal."
tags: [api, docbox]
---

# MemoryEngine

`engines.MemoryEngine` &middot; Class

An engine with no terminal. It keeps the screen as a Buffer in memory and reads input from a queue that the
caller fills with send(). It is the same on every runtime, so it is what tests, golden files, docs and
recordings use, and what the other engines are compared with.

Example:

  engine = new MemoryEngine( 20, 3 );
  engine.enter( "fullscreen" );
  engine.present( frame );              // frame is a Buffer
  engine.toText();                      // the screen as text
  engine.send( "ctrl+k" );              // queue a key press
  engine.poll( 0 ).toString();          // "key(ctrl+k)"

poll never waits: a simulated terminal has no clock, so it returns the next queued Event or null.

This class follows the Engine interface method for method. It does not write implements="...Engine" because
MatchBox cannot yet resolve an interface named by a module path while it compiles a module class. EngineSpec
checks that every method the interface declares exists here, so the two cannot drift apart.

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `screen` | `any` | &mdash; | What the screen currently shows. |
| `terminalSize` | `any` | &mdash; | The size of the terminal. It follows the frames in fullscreen mode and stays put in inline mode, where a frame is only as tall as the prompt or app that draws it. |
| `caps` | `struct` | &mdash; | The reported capabilities. |
| `queue` | `array` | &mdash; | Events waiting to be polled, oldest first. |
| `mode` | `string` | &mdash; | "fullscreen" or "inline" while entered, "" otherwise. |
| `rawLog` | `array` | &mdash; | The raw writes in order, for tests. |
| `windowTitle` | `string` | &mdash; | The window title. |
| `frameCount` | `numeric` | &mdash; | How many frames were presented. |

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

<div class="bx-filter-item" data-n="Any init( numeric width = 80, numeric height = 24, struct capabilities = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( numeric width = 80, numeric height = 24, struct capabilities = {} )`

Create a memory engine.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `width` | `numeric` | no | `80` | The number of columns. Defaults to 80. |
| `height` | `numeric` | no | `24` | The number of rows. Defaults to 24. |
| `capabilities` | `struct` | no | `{}` | Values to override in the reported capabilities, for example { color : "16", mouse : false }. |

- **Returns** The new engine.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any name()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any name()`

The engine's name.

- **Returns** "memory".


</div>


<div class="bx-filter-item" data-n="Any capabilities()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any capabilities()`

What this simulated terminal can do. The size is always the current screen size.

- **Returns** A struct { color, unicode, mouse, images, width, height, interactive }.


</div>


<div class="bx-filter-item" data-n="Any size()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any size()`

The terminal size. In inline mode it is not the size of the last frame: an inline frame is only as tall as it needs.

- **Returns** A Size.


</div>


<div class="bx-filter-item" data-n="Any enter( required string mode )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any enter( required string mode )`

Start a session.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `mode` | `string` | yes | &mdash; | "fullscreen" or "inline". |

- **@throws** InvalidArgument When the mode is not one of those, or the engine is already entered.


</div>


<div class="bx-filter-item" data-n="Any leave()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any leave()`

End the session. Calling it when not entered does nothing, so cleanup code can always call it.


</div>


<div class="bx-filter-item" data-n="Any present( required Any buffer, array patches )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any present( required Any buffer, array patches )`

Draw a frame onto the screen.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `buffer` | `Any` | yes | &mdash; | The new frame. When its size differs from the screen the screen is resized to match. |
| `patches` | `array` | no | &mdash; | The changed cells from Buffer.diff. Leave it out to copy the whole frame. |

- **@throws** InvalidState When the engine has not been entered.


</div>


<div class="bx-filter-item" data-n="Any poll( required numeric timeoutMilliseconds )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any poll( required numeric timeoutMilliseconds )`

Take the next queued Event.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `timeoutMilliseconds` | `numeric` | yes | &mdash; | Ignored: the memory engine never waits. |

- **Returns** The oldest queued Event, or null when the queue is empty.


</div>


<div class="bx-filter-item" data-n="Any setTitle( required string title )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any setTitle( required string title )`

Set the window title.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `title` | `string` | yes | &mdash; | The text to show. |


</div>


<div class="bx-filter-item" data-n="Any raw( required string bytes )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any raw( required string bytes )`

Take bytes that would go to the terminal after the frame, and keep them for tests. This engine accepts them while it
is entered, whatever its sixel and kitty flags say, so a test can look at what the run loop sends.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `bytes` | `string` | yes | &mdash; | The text. |

- **Returns** True while entered, false otherwise.


</div>


<div class="bx-filter-item" data-n="Any rawWrites()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any rawWrites()`

The raw writes so far, oldest first.

- **Returns** An array of strings.


</div>


<div class="bx-filter-item" data-n="Any send( required Any input )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any send( required Any input )`

Queue input, as if the user did it.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `input` | `Any` | yes | &mdash; | A shortcut string such as "ctrl+k" or "g g" (one key Event per press), an Event, or an array of those. |

- **Returns** This engine, so calls can be chained.


</div>


<div class="bx-filter-item" data-n="Any resize( required numeric width, required numeric height )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any resize( required numeric width, required numeric height )`

Simulate the terminal being resized. The screen is resized and a resize Event is queued.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `width` | `numeric` | yes | &mdash; | The new number of columns. |
| `height` | `numeric` | yes | &mdash; | The new number of rows. |

- **Returns** This engine.


</div>


<div class="bx-filter-item" data-n="Any toText( boolean trim = false )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any toText( boolean trim = false )`

What the screen shows, as text.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `trim` | `boolean` | no | `false` | True removes the trailing spaces from each row. |

- **Returns** The text, one line per row.


</div>


<div class="bx-filter-item" data-n="Any toAnsi()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any toAnsi()`

What the screen shows, with color and style escape sequences.

- **Returns** The text with escape sequences.


</div>


<div class="bx-filter-item" data-n="Any screen()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any screen()`

A copy of the screen.

- **Returns** A Buffer. Changing it does not change the screen.


</div>


<div class="bx-filter-item" data-n="Any mode()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any mode()`

The current mode.

- **Returns** "fullscreen" or "inline" while entered, "" otherwise.


</div>


<div class="bx-filter-item" data-n="Any isEntered()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any isEntered()`

Whether enter() was called and leave() has not been.

- **Returns** True while entered.


</div>


<div class="bx-filter-item" data-n="Any title()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any title()`

The window title.

- **Returns** The last text given to setTitle, or "".


</div>


<div class="bx-filter-item" data-n="Any frames()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any frames()`

How many frames were presented.

- **Returns** The count.


</div>


<div class="bx-filter-item" data-n="Any pending()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any pending()`

How many Events are waiting to be polled.

- **Returns** The count.


</div>



</div>


</div>

