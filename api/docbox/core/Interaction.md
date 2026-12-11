---
title: "Interaction"
summary: "Brings a tree of elements to life."
tags: [api, docbox]
---

# Interaction

`core.Interaction` &middot; Class

Brings a tree of elements to life. It draws the tree with the controls, keeps the state of each element, owns the
focus ring, and sends keys and mouse events to the right control.

Keys: Tab and Shift+Tab move the focus. Every other key goes to the focused control.
Mouse: a press focuses the control under it (if it takes focus) and goes to it. Scroll goes to the innermost control
under the pointer that uses it. A move goes to every control that was drawn, so a tooltip can show and hide.
A control that is disabled takes neither focus nor input.

Every handler returns an action struct { name, value, target } or null, and keeps it in lastAction().

Example:

  ui = new Interaction( root, theme );
  ui.draw( frame );
  action = ui.handle( Event::key( "tab" ) );
  ui.draw( frame );

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `root` | `any` | &mdash; | The root element, with ids. |
| `themeObject` | `any` | &mdash; | The Theme. |
| `controls` | `any` | &mdash; | The Controls registry. |
| `states` | `struct` | &mdash; | State structs by element id. |
| `hitList` | `array` | &mdash; | The hit map of the last draw. |
| `focusId` | `string` | &mdash; | The id of the focused element, or "". |
| `last` | `any` | &mdash; | The last action, or null. |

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

<div class="bx-filter-item" data-n="Any init( required Any root, any theme, any controls )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( required Any root, any theme, any controls )`

Create the interaction.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `root` | `Any` | yes | &mdash; | The root element. |
| `theme` | `any` | no | &mdash; | The Theme. The default theme when left out. |
| `controls` | `any` | no | &mdash; | The Controls registry. The standard controls when left out. |

- **Returns** The interaction.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any draw( required Any frame )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any draw( required Any frame )`

Clear a Buffer, draw the tree over all of it and refresh the hit map and the focus.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `frame` | `Any` | yes | &mdash; | The Buffer. |

- **Returns** This interaction.


</div>


<div class="bx-filter-item" data-n="Any drawIn( required Any frame, required Any area )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any drawIn( required Any frame, required Any area )`

Draw the tree in an area of a Buffer and refresh the hit map and the focus. Nothing is cleared, so a window can
draw its content over a frame. Mouse events must carry the coordinates of that frame.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `frame` | `Any` | yes | &mdash; | The Buffer. |
| `area` | `Any` | yes | &mdash; | The Rect to draw in. |

- **Returns** This interaction.


</div>


<div class="bx-filter-item" data-n="Any setRoot( required Any root )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any setRoot( required Any root )`

Replace the tree, for a view that is built again. The state and the focus of an element are kept by its id, so give
the elements that hold state (inputs, lists, tables) an id attribute when the shape of the tree can change.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `root` | `Any` | yes | &mdash; | The new root element. |

- **Returns** This interaction.


</div>


<div class="bx-filter-item" data-n="Any setTheme( required Any theme )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any setTheme( required Any theme )`

Use another Theme from the next draw on.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `theme` | `Any` | yes | &mdash; | The Theme. |

- **Returns** This interaction.


</div>


<div class="bx-filter-item" data-n="Any capturing()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any capturing()`

Whether the focused control takes typed text, so a letter must reach it before a key binding. That is a text input,
or any element with the capture attribute.

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any focusable()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any focusable()`

Whether anything in the tree can take focus, as of the last draw.

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any elementOf( required string id )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any elementOf( required string id )`

The element with an id, as of the last draw.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `id` | `string` | yes | &mdash; | The element id. |

- **Returns** The element, or null when it was not drawn.


</div>


<div class="bx-filter-item" data-n="Any handle( required Any event )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any handle( required Any event )`

Handle one event.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `event` | `Any` | yes | &mdash; | A key, mouse or tick Event. |

- **Returns** An action struct, or null.


</div>


<div class="bx-filter-item" data-n="Any tick()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any tick()`

Advance time for every control that was drawn.


</div>


<div class="bx-filter-item" data-n="Any focus()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any focus()`

The id of the focused element.

- **Returns** The id, or "" when nothing can take focus.


</div>


<div class="bx-filter-item" data-n="Any setFocus( required string id )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any setFocus( required string id )`

Move the focus to an element by id.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `id` | `string` | yes | &mdash; | The element id. |

- **@throws** InvalidArgument When no focusable element has that id.


</div>


<div class="bx-filter-item" data-n="Any focusOrder()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any focusOrder()`

The ids that Tab visits, in drawing order.

- **Returns** An array of ids.


</div>


<div class="bx-filter-item" data-n="Any stateOf( required Any which )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any stateOf( required Any which )`

The state struct of an element, by id or element.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `which` | `Any` | yes | &mdash; | An element, or an element id. |

- **Returns** The struct.


</div>


<div class="bx-filter-item" data-n="Any lastAction()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any lastAction()`

The last action returned by handle().

- **Returns** An action struct, or null.


</div>


<div class="bx-filter-item" data-n="Any areaOf( required string id )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any areaOf( required string id )`

Where an element was drawn last.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `id` | `string` | yes | &mdash; | The element id. |

- **Returns** A Rect, or null when it was not drawn.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any handleKey( required Any event )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any handleKey( required Any event )`

Handle a key.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `event` | `Any` | yes | &mdash; | The key Event. |

- **Returns** An action or null.


</div>


<div class="bx-filter-item" data-n="Any handleMouse( required Any event )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any handleMouse( required Any event )`

Handle a mouse event.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `event` | `Any` | yes | &mdash; | The mouse Event. |

- **Returns** An action or null.


</div>



</div>


</div>

