---
title: "TamboEngine"
summary: "The real terminal on the JVM."
tags: [api, docbox]
---

# TamboEngine

`engines.TamboEngine` &middot; Class

The real terminal on the JVM. It uses TamboUI and JLine, hidden behind the Java class TerminalBridge, for raw mode,
the alternate screen, mouse capture, the size and the input. It does not draw with TamboUI widgets: the core already
turns a Buffer into text (Painter), and the engine writes that text, so every engine shows the same cells.

Fullscreen uses the alternate screen and restores the terminal on leave(). Inline draws in the scrollback below the
prompt and leaves the cursor under the drawing when it ends.

With no terminal (a pipe, a file, CI) inline mode writes plain text to standard output with no colors, and fullscreen
refuses to start. A "sink" option replaces the terminal with any Java OutputStream, which is how the tests run.

Example:

  engine = new TamboEngine( { sink : new java.io.ByteArrayOutputStream(), width : 40, height : 10 } );
  engine.enter( "fullscreen" );
  engine.present( frame );
  engine.leave();

This engine only exists on the JVM: it needs Java. MatchBox uses the ratatui engine instead.

Like MemoryEngine, it follows the Engine interface method for method without writing implements="...Engine", because
MatchBox compiles every class of the module and cannot yet resolve an interface named by a module path. TamboEngineSpec
checks that every method the interface declares exists here.

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `bridge` | `any` | &mdash; | The Java TerminalBridge while entered, null otherwise. |
| `caps` | `struct` | &mdash; | The capabilities after detection and the user's choices. |
| `mode` | `string` | &mdash; | "fullscreen" or "inline" while entered, "" otherwise. |
| `previous` | `any` | &mdash; | The last frame that was drawn, to work out what changed. Null before the first frame. |
| `options` | `struct` | &mdash; | The options given to the constructor. |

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

<div class="bx-filter-item" data-n="Any init( struct options = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( struct options = {} )`

Create the engine. Nothing touches the terminal until enter().

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `options` | `struct` | no | `{}` | A struct, all keys optional:          sink        A java.io.OutputStream to write to instead of the terminal.          width       The columns of a sink. Defaults to 80.          height      The rows of a sink. Defaults to 24.          environment A struct of environment variables to detect from. Defaults to the real environment.          interactive Whether a terminal is present. Defaults to true for a sink and to the real answer otherwise.          mouse       Whether to ask for mouse events. Defaults to true.          color       "auto", "truecolor", "256", "16" or "none". Defaults to "auto".          unicode     "auto", true or false. Defaults to "auto". |

- **Returns** The engine.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any name()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any name()`

The engine's name.

- **Returns** "tamboui".


</div>


<div class="bx-filter-item" data-n="Any capabilities()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any capabilities()`

What the terminal can do.

- **Returns** A copy of the capabilities struct: color, unicode, mouse, images, sixel, kitty, width, height, interactive.


</div>


<div class="bx-filter-item" data-n="Any size()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any size()`

The size of the screen now.

- **Returns** A Size.


</div>


<div class="bx-filter-item" data-n="Any enter( required string mode )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any enter( required string mode )`

Take over the terminal.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `mode` | `string` | yes | &mdash; | "fullscreen" or "inline". |

- **@throws** NoTerminal       When fullscreen is asked for and there is no terminal.


</div>


<div class="bx-filter-item" data-n="Any leave()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any leave()`

Give the terminal back. Calling it when not entered does nothing, so cleanup code can always call it.


</div>


<div class="bx-filter-item" data-n="Any present( required Any buffer, array patches )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any present( required Any buffer, array patches )`

Draw a frame.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `buffer` | `Any` | yes | &mdash; | The new frame, as a Buffer. |
| `patches` | `array` | no | &mdash; | The cells that changed since the last frame, from Buffer.diff. Leave it out to draw everything. An empty          array writes nothing. Ignored when the size changed, and in inline mode, which repaints its whole area          when anything changed. |

- **@throws** InvalidState When enter() was not called.


</div>


<div class="bx-filter-item" data-n="Any poll( required numeric timeoutMilliseconds )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any poll( required numeric timeoutMilliseconds )`

Wait for the next event.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `timeoutMilliseconds` | `numeric` | yes | &mdash; | How long to wait at most. 0 returns at once. |

- **Returns** An Event, or null when nothing arrived in time.


</div>


<div class="bx-filter-item" data-n="Any setTitle( required string title )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any setTitle( required string title )`

Set the title of the terminal window.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `title` | `string` | yes | &mdash; | The text to show. |

- **@throws** InvalidState When enter() was not called.


</div>


<div class="bx-filter-item" data-n="Any raw( required string bytes )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any raw( required string bytes )`

Write bytes to the terminal as they are. Used for sixel and kitty graphics after a frame.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `bytes` | `string` | yes | &mdash; | The text to write. |

- **Returns** True when the bytes were written, false when the engine is not entered.


</div>


<div class="bx-filter-item" data-n="Any toEvent( required Any raw )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any toEvent( required Any raw )`

Turn the map that TerminalBridge returns into an Event. A key the Event class does not know is dropped.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `raw` | `Any` | yes | &mdash; | The Java map. |

- **Returns** An Event, or null.


</div>


<div class="bx-filter-item" data-n="Any toEvent( required Any raw )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any toEvent( required Any raw )`

Turn the map that TerminalBridge returns into an Event. A key the Event class does not know is dropped.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `raw` | `Any` | yes | &mdash; | The Java map. |

- **Returns** An Event, or null.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any realEnvironment()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any realEnvironment()`

The real environment variables as a struct.

- **Returns** A struct of strings.


</div>


<div class="bx-filter-item" data-n="Any realEnvironment()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any realEnvironment()`

The real environment variables as a struct.

- **Returns** A struct of strings.


</div>



</div>


</div>

