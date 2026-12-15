---
title: "Tui"
summary: "A terminal app session."
tags: [api, docbox]
---

# Tui

`core.Tui` &middot; Class

A terminal app session. It holds the chosen engine and the options, and runs the draw and input loop.
Make one with the tui() function, not with new.

Example:

  app = tui( engine = "memory", width = 20, height = 3 );
  app.engine().send( "q" );
  result = app.run(
      ( frame ) => frame.write( 0, 0, "hello" ),
      ( event ) => event.keyName() == "q" ? "quit" : ""
  );
  // result is { frames : 1, reason : "quit" }

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `engineInstance` | `any` | &mdash; | The engine the app draws on and reads input from. |
| `settings` | `struct` | &mdash; | The options the app was made with, after defaults and auto choices were resolved. |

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

<div class="bx-filter-item" data-n="Any init( required Any engine, required struct settings, Any log )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( required Any engine, required struct settings, Any log )`

Create an app session. tui() calls this.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `engine` | `Any` | yes | &mdash; | The engine to use. |
| `settings` | `struct` | yes | &mdash; | The resolved options: debug, engine, mode, theme, color, unicode and keymap. |
| `log` | `Any` | no | &mdash; | The DebugLog. Optional, defaults to a disabled one. |

- **Returns** The new Tui.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any log()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any log()`

The debug log. A disabled log when debug is off, so callers never check for null.

- **Returns** A DebugLog.


</div>


<div class="bx-filter-item" data-n="Any engine()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any engine()`

The engine in use.

- **Returns** The engine. For the memory engine, use it to send input and read the screen.


</div>


<div class="bx-filter-item" data-n="Any mode()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any mode()`

The screen mode.

- **Returns** "fullscreen" or "inline".


</div>


<div class="bx-filter-item" data-n="Any options()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any options()`

The options the app was made with, after "auto" values were resolved.

- **Returns** A copy of the struct { debug, engine, mode, theme, color, unicode, keymap }.


</div>


<div class="bx-filter-item" data-n="Any run( required Any view, Any onEvent, Any wanted )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any run( required Any view, Any onEvent, Any wanted )`

Run the draw and input loop until the app quits.

Each pass draws the view into a fresh Buffer the size of the screen, sends only the cells that changed to the
engine, and then waits for one Event. A pass draws only when a frame is due: the first pass, after any event, and
when wanted returns true. Without wanted every pass draws. The loop ends when:

  - the user presses ctrl+c (always),
  - onEvent returns "quit", or
  - the engine is not interactive, as the memory engine is, and its input has run out. A simulated terminal
    gets no new input by itself, so this lets a headless run finish.

A resize event makes the next pass draw at the new size. Every event, including resize, is passed to onEvent.
The engine is always left again, even when the view throws.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `view` | `Any` | yes | &mdash; | A function that takes the frame Buffer and draws into it. |
| `onEvent` | `Any` | no | &mdash; | A function that takes an Event and returns "quit" to stop. Optional. |
| `wanted` | `Any` | no | &mdash; | A function with no arguments, called once every pass, that returns true when the screen should be drawn          again though no event arrived, such as after a timer changed the data. Optional. |

- **Returns** A struct { frames, reason }. frames is how many frames were drawn. reason is "quit" or "drained".


</div>


<div class="bx-filter-item" data-n="Any sendOverlays( required Any engine, required Any previous, required Any frame, required array changes )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any sendOverlays( required Any engine, required Any previous, required Any frame, required array changes )`

Send the raw payloads of a frame (sixel, kitty) to the engine after the cells were presented. Each goes out as a save
of the cursor, a move to its top left cell, the bytes, and a restore. They go out again only when the payloads
changed or a cell under one of them was redrawn, since a cell write can paint over a picture. When the payloads
change and the terminal speaks kitty, the old pictures are deleted first. An engine without raw() is skipped.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `engine` | `Any` | yes | &mdash; | The engine. |
| `previous` | `Any` | yes | &mdash; | The last frame. |
| `frame` | `Any` | yes | &mdash; | The frame that was just presented. |
| `changes` | `array` | yes | &mdash; | The cell patches between the two. |


</div>


<div class="bx-filter-item" data-n="Any sendOverlays( required Any engine, required Any previous, required Any frame, required array changes )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any sendOverlays( required Any engine, required Any previous, required Any frame, required array changes )`

Send the raw payloads of a frame (sixel, kitty) to the engine after the cells were presented. Each goes out as a save
of the cursor, a move to its top left cell, the bytes, and a restore. They go out again only when the payloads
changed or a cell under one of them was redrawn, since a cell write can paint over a picture. When the payloads
change and the terminal speaks kitty, the old pictures are deleted first. An engine without raw() is skipped.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `engine` | `Any` | yes | &mdash; | The engine. |
| `previous` | `Any` | yes | &mdash; | The last frame. |
| `frame` | `Any` | yes | &mdash; | The frame that was just presented. |
| `changes` | `array` | yes | &mdash; | The cell patches between the two. |


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any answer( required Any event, Any onEvent, required Any log )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any answer( required Any event, Any onEvent, required Any log )`

Hand one event to the app: ctrl+c always quits, otherwise onEvent decides.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `event` | `Any` | yes | &mdash; | The Event. |
| `onEvent` | `Any` | no | &mdash; | The function of run(), or null. |
| `log` | `Any` | yes | &mdash; | The DebugLog. |

- **Returns** "quit" to stop the loop, or an empty string.


</div>


<div class="bx-filter-item" data-n="Any answer( required Any event, Any onEvent, required Any log )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any answer( required Any event, Any onEvent, required Any log )`

Hand one event to the app: ctrl+c always quits, otherwise onEvent decides.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `event` | `Any` | yes | &mdash; | The Event. |
| `onEvent` | `Any` | no | &mdash; | The function of run(), or null. |
| `log` | `Any` | yes | &mdash; | The DebugLog. |

- **Returns** "quit" to stop the loop, or an empty string.


</div>



</div>


</div>

