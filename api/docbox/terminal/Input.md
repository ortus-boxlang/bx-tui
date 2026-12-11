---
title: "Input"
summary: "Turns key, mouse and paste Events into the bytes a terminal sends to a program, following xterm."
tags: [api, docbox]
---

# Input

`terminal.Input` &middot; Class

Turns key, mouse and paste Events into the bytes a terminal sends to a program, following xterm. The terminal control
uses it to forward input to the child, and the specs use it to check the codes.

The modes of the Emulator decide some of the bytes: application cursor keys (arrows send ESC O A instead of ESC [ A),
bracketed paste, and the mouse mode and format.

Example:

  Input::key( Event::key( "ctrl+c" ), {} );      // char( 3 )
  Input::key( Event::key( "up" ), emu.modes() ); // ESC [ A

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

<div class="bx-filter-item" data-n="Any key( required Any event, struct modes = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any key( required Any event, struct modes = {} )`

The bytes for a key press.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `event` | `Any` | yes | &mdash; | The key Event. |
| `modes` | `struct` | no | `{}` | The modes struct of the Emulator (appCursor is the one that matters). A missing key counts as off. |

- **Returns** The text to write to the child. An empty string for a key a terminal does not send.


</div>


<div class="bx-filter-item" data-n="Any mouse( required Any event, required struct modes )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any mouse( required Any event, required struct modes )`

The bytes for a mouse event, or nothing when the child did not ask for that kind of event.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `event` | `Any` | yes | &mdash; | The mouse Event, in the coordinates of the pane (0 is the top left cell). |
| `modes` | `struct` | yes | &mdash; | The modes struct of the Emulator: mouse (none, click, drag, any) and mouseSgr. |

- **Returns** The text to write to the child, or an empty string.


</div>


<div class="bx-filter-item" data-n="Any paste( required string text, struct modes = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any paste( required string text, struct modes = {} )`

The bytes for pasted text.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |
| `modes` | `struct` | no | `{}` | The modes struct of the Emulator. With bracketedPaste on the text is wrapped so the program knows it was pasted. |

- **Returns** The text to write to the child.


</div>


<div class="bx-filter-item" data-n="Any paste( required string text, struct modes = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any paste( required string text, struct modes = {} )`

The bytes for pasted text.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |
| `modes` | `struct` | no | `{}` | The modes struct of the Emulator. With bracketedPaste on the text is wrapped so the program knows it was pasted. |

- **Returns** The text to write to the child.


</div>


<div class="bx-filter-item" data-n="Any mouse( required Any event, required struct modes )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any mouse( required Any event, required struct modes )`

The bytes for a mouse event, or nothing when the child did not ask for that kind of event.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `event` | `Any` | yes | &mdash; | The mouse Event, in the coordinates of the pane (0 is the top left cell). |
| `modes` | `struct` | yes | &mdash; | The modes struct of the Emulator: mouse (none, click, drag, any) and mouseSgr. |

- **Returns** The text to write to the child, or an empty string.


</div>


<div class="bx-filter-item" data-n="Any key( required Any event, struct modes = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any key( required Any event, struct modes = {} )`

The bytes for a key press.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `event` | `Any` | yes | &mdash; | The key Event. |
| `modes` | `struct` | no | `{}` | The modes struct of the Emulator (appCursor is the one that matters). A missing key counts as off. |

- **Returns** The text to write to the child. An empty string for a key a terminal does not send.


</div>



</div>


</div>

