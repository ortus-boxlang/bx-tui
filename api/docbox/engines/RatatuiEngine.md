---
title: "RatatuiEngine"
summary: "The real terminal engine of MatchBox."
tags: [api, docbox]
---

# RatatuiEngine

`engines.RatatuiEngine` &middot; Class

The real terminal engine of MatchBox. It draws through the built-in tui.TUI object (the matchbox-tui crate, built on
ratatui and crossterm). Like every engine it shows what the core drew into a Buffer: each frame is begin_frame, one
text() call for every run of cells that share a style, and end_frame. ratatui writes only the cells that changed, so
patches are not needed.

With the headless option nothing touches a terminal. The frame is drawn in memory and read back with toText(), which is
how the engine is tested and how the conformance scenes are checked.

Example:

  engine = new RatatuiEngine( { headless : true, width : 20, height : 3 } );
  engine.enter( "fullscreen" );
  engine.present( frame );
  engine.toText();

What matchbox-tui cannot do yet shows here: there is no inline mode (enter throws EngineUnavailableException), no mouse
release or drag events, and no reverse or strike styles. See docs/guides/ratatui.md.

Like the other engines, this class follows the Engine interface method for method without writing implements, and
RatatuiEngineSpec checks that every method of the interface exists here.

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `tuiObject` | `any` | &mdash; | The tui.TUI object, or a stand-in with the same methods. |
| `caps` | `struct` | &mdash; | The capabilities after detection and the user's choices. |
| `mode` | `string` | &mdash; | "fullscreen" while entered, "" otherwise. |
| `options` | `struct` | &mdash; | The options given to the constructor. |
| `rawSupported` | `boolean` | &mdash; | Whether the tui object takes raw output (tui.raw). Without it sixel and kitty are reported as false. |
| `windowTitle` | `string` | &mdash; | The window title that was last set. |
| `styleCache` | `struct` | &mdash; | For each style seen, by its text: { codes, look }, the escape codes that tell runs apart and the style for tui.text(). |
| `styleCacheLevel` | `string` | &mdash; | The color level styleCache was built for. A different level starts the cache again. |
| `rowRuns` | `array` | &mdash; | For each row of the last frame: { cells, runs }, its cells and the tui.text() calls they made. A row with the same cells makes the same calls. |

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
| `options` | `struct` | no | `{}` | A struct, all keys optional:          headless    True to draw in memory only. Defaults to false.          width       The columns when headless. Defaults to 80.          height      The rows when headless. Defaults to 24.          environment A struct of environment variables to detect from. Defaults to the real environment.          interactive Whether a terminal is present. Defaults to false when headless and to cliIsTerminal() otherwise.          mouse       Whether to ask for mouse events. Defaults to true.          color       "auto", "truecolor", "256", "16" or "none". Defaults to "auto".          unicode     "auto", true or false. Defaults to "auto".          tui         An object with the methods of tui.TUI, to use instead of the built-in one. |

- **Returns** The engine.
- **@throws** EngineUnavailableException When this MatchBox was built without the tui feature.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any name()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any name()`

The engine's name.

- **Returns** "ratatui".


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
| `mode` | `string` | yes | &mdash; | "fullscreen". "inline" is not supported yet. |

- **@throws** EngineUnavailableException For inline mode.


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
| `patches` | `array` | no | &mdash; | Ignored: ratatui finds the changed cells itself. |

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

Set the title of the terminal window, with an escape sequence.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `title` | `string` | yes | &mdash; | The text to show. |

- **@throws** InvalidState When enter() was not called.


</div>


<div class="bx-filter-item" data-n="Any raw( required string bytes )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any raw( required string bytes )`

Queue bytes for the terminal. The tui object writes them right after its next end_frame, so a payload sent after
present() shows with the following frame. Returns false when this MatchBox has no tui.raw().

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `bytes` | `string` | yes | &mdash; | The text to write. |

- **Returns** True when the object took the bytes.


</div>


<div class="bx-filter-item" data-n="Any rawPending()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any rawPending()`

The raw bytes that are queued and not written yet, for tests without a terminal.

- **Returns** The text, or an empty string when nothing is queued or the object cannot say.


</div>


<div class="bx-filter-item" data-n="Any toText( boolean trim = false )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any toText( boolean trim = false )`

What the screen shows, as text. For a headless engine, after present().

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `trim` | `boolean` | no | `false` | True removes the trailing spaces from each row. |

- **Returns** The text, one line per row, each padded to the screen width unless trim is true.


</div>


<div class="bx-filter-item" data-n="Any styleOf( required Any style, required string level )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any styleOf( required Any style, required string level )`

The style struct that tui.TUI understands.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `style` | `Any` | yes | &mdash; | The Style. |
| `level` | `string` | yes | &mdash; | The color level: "truecolor", "256", "16" or "none". |

- **Returns** A struct with fg, bg, bold, dim, italic and underline, only for what is set.


</div>


<div class="bx-filter-item" data-n="Any colorText( required Any color, required string level )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any colorText( required Any color, required string level )`

A color as text for tui.TUI: a name it knows, or "#rrggbb".

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `color` | `Any` | yes | &mdash; | The Color. |
| `level` | `string` | yes | &mdash; | The color level. |

- **Returns** The text.


</div>


<div class="bx-filter-item" data-n="Any toEvent( required Any raw )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any toEvent( required Any raw )`

Turn the struct that poll_event returns into an Event. An event or key bx-tui does not know is dropped.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `raw` | `Any` | yes | &mdash; | The event struct. |

- **Returns** An Event, or null.


</div>


<div class="bx-filter-item" data-n="Any colorText( required Any color, required string level )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any colorText( required Any color, required string level )`

A color as text for tui.TUI: a name it knows, or "#rrggbb".

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `color` | `Any` | yes | &mdash; | The Color. |
| `level` | `string` | yes | &mdash; | The color level. |

- **Returns** The text.


</div>


<div class="bx-filter-item" data-n="Any styleOf( required Any style, required string level )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any styleOf( required Any style, required string level )`

The style struct that tui.TUI understands.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `style` | `Any` | yes | &mdash; | The Style. |
| `level` | `string` | yes | &mdash; | The color level: "truecolor", "256", "16" or "none". |

- **Returns** A struct with fg, bg, bold, dim, italic and underline, only for what is set.


</div>


<div class="bx-filter-item" data-n="Any toEvent( required Any raw )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any toEvent( required Any raw )`

Turn the struct that poll_event returns into an Event. An event or key bx-tui does not know is dropped.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `raw` | `Any` | yes | &mdash; | The event struct. |

- **Returns** An Event, or null.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any lookOf( required Any style, required string level )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any lookOf( required Any style, required string level )`

The escape codes and the tui.text() style of a Style, built once for each style and kept in styleCache.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `style` | `Any` | yes | &mdash; | The Style. |
| `level` | `string` | yes | &mdash; | The color level. |

- **Returns** A struct { codes, look }.


</div>


<div class="bx-filter-item" data-n="Any runsOf( required array cells, required string level )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any runsOf( required array cells, required string level )`

The tui.text() calls that draw one row: a run of cells with the same style ends at a blank, at a style change, or
after a gap.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `cells` | `array` | yes | &mdash; | The Cells of the row. |
| `level` | `string` | yes | &mdash; | The color level. |

- **Returns** An array of structs { x, text, look }.


</div>


<div class="bx-filter-item" data-n="Any shortcutOf( required Any raw )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any shortcutOf( required Any raw )`

The shortcut text of a key event, such as "ctrl+k" or "shift+tab".

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `raw` | `Any` | yes | &mdash; | The key event struct: key, ctrl, alt, shift. |

- **Returns** The shortcut.


</div>


<div class="bx-filter-item" data-n="Any realEnvironment()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any realEnvironment()`

The environment variables detection uses, as a struct.

- **Returns** A struct of strings.


</div>


<div class="bx-filter-item" data-n="Any shortcutOf( required Any raw )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any shortcutOf( required Any raw )`

The shortcut text of a key event, such as "ctrl+k" or "shift+tab".

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `raw` | `Any` | yes | &mdash; | The key event struct: key, ctrl, alt, shift. |

- **Returns** The shortcut.


</div>


<div class="bx-filter-item" data-n="Any realEnvironment()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any realEnvironment()`

The environment variables detection uses, as a struct.

- **Returns** A struct of strings.


</div>



</div>


</div>

