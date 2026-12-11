---
title: "Terminal"
summary: "A terminal pane: shows a child process that runs in a pseudo-terminal."
tags: [api, docbox]
---

# Terminal

`controls.Terminal` &middot; Class

A terminal pane: shows a child process that runs in a pseudo-terminal. The control reads the output of a Pty, feeds
it to an Emulator, and draws the emulator's grid. It sends keys and the mouse back to the child as the bytes a
terminal sends, and it resizes the Emulator and the Pty to the area it is drawn in, so the program inside follows the
layout.

Attributes (the first of pty, recording and command that is given decides the source):
  pty         a Pty object, for example Pty::open( "sh" ) or a ScriptedPty
  recording   a Recording: it replays through a ScriptedPty that stays open, so the pane shows the session without a process
  command     a program to run in a new Pty on the first draw, with args (an array) and cwd or env (structs) as options
  scrollback  lines kept for the scrollback view, 1000 by default
  cursor      draw the cursor while the pane has the focus, true by default
  chunks      how many reads one frame or tick may take, 8 by default. Goldens use 1 to step through a recording

Output is read on every tick. An app that never ticks still gets it, because until the first tick the control reads on
every draw instead.

Keys: every key goes to the child. Shift+page up and shift+page down scroll back through the lines that left the
screen, and any other key returns to the live screen. Tab is taken by focus movement before a control sees it, so use
shift+tab or a click to leave the pane.

Mouse: when the child asked for the mouse (modes ?1000, ?1002, ?1003, with ?1006 for the SGR format) the events go
to it. Otherwise the wheel scrolls back, and on the alternate screen it sends arrow keys, like xterm.

Actions: "input" (value is the text sent) and "mouse" (value is the report sent), target is the element id.

Once the child has ended the pane shows " [exited N] " on its last row and ignores keys and the mouse.

State, for apps and specs: emulator, pty, back (lines scrolled back), exited (true once the child ended) and
exitCode. The app closes the pty when it is done, with state.pty.close().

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

<div class="bx-filter-item" data-n="Any name()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any name()`

The element type of this control.

- **Returns** "terminal".


</div>


<div class="bx-filter-item" data-n="Any focusable( required Any element )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any focusable( required Any element )`

Whether Tab can move focus to this element.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |

- **Returns** True.


</div>


<div class="bx-filter-item" data-n="Any draw( required Any element, required Any area, required Any scene )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any draw( required Any element, required Any area, required Any scene )`

Draw the element.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `area` | `Any` | yes | &mdash; | The Rect it may draw in. |
| `scene` | `Any` | yes | &mdash; | The Scene. |


</div>


<div class="bx-filter-item" data-n="Any key( required Any element, required Any event, required struct state )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any key( required Any element, required Any event, required struct state )`

Handle a key press while the element has the focus.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `event` | `Any` | yes | &mdash; | The key Event. |
| `state` | `struct` | yes | &mdash; | The state struct of the element. |

- **Returns** An action struct, or null when the key is not used.


</div>


<div class="bx-filter-item" data-n="Any mouse( required Any element, required Any event, required Any area, required struct state )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any mouse( required Any element, required Any event, required Any area, required struct state )`

Handle a mouse event inside the element.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `event` | `Any` | yes | &mdash; | The mouse Event. |
| `area` | `Any` | yes | &mdash; | The Rect the element was drawn in. |
| `state` | `struct` | yes | &mdash; | The state struct of the element. |

- **Returns** An action struct, or null when the event is not used.


</div>


<div class="bx-filter-item" data-n="Any tick( required Any element, required struct state )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any tick( required Any element, required struct state )`

Advance time by one tick: read what the child wrote.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `state` | `struct` | yes | &mdash; | The state struct of the element. |


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any ready( required Any element, required struct state, required Any area )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any ready( required Any element, required struct state, required Any area )`

Create the emulator and the pty the first time, from the attributes.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `state` | `struct` | yes | &mdash; | The state struct. |
| `area` | `Any` | yes | &mdash; | The Rect, for the first size. |


</div>


<div class="bx-filter-item" data-n="Any pump( required struct state )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any pump( required struct state )`

Read the child's output into the emulator, answer its requests, and notice when it ends. At most a few chunks, so a
busy child cannot stall a frame.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `state` | `struct` | yes | &mdash; | The state struct. |


</div>



</div>


</div>

