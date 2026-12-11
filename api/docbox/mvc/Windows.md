---
title: "Windows"
summary: "The in-app window manager."
tags: [api, docbox]
---

# Windows

`mvc.Windows` &middot; Class

The in-app window manager. Windows stack in z order, a modal traps focus, a window can be moved and resized by the
mouse or the keyboard, and a toast goes away by itself.

A window is a struct kept here: id, kind, title, rect, content and scope. content is an element tree (see Elements::make)
or a function( context ) that gives one. The kinds are modal, popover, toast, palette and drawer.

<pre>
windows = new Windows( new Size( 80, 24 ) );
id = windows.open( { kind : "modal", title : "Quit?", width : 30, height : 5, content : element } );
windows.draw( frame, context );
</pre>

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `items` | `array` | &mdash; | The open windows, bottom first. |
| `screen` | `any` | &mdash; | The size of the screen, which keeps windows inside it. |
| `counter` | `numeric` | &mdash; | The number that makes the next window id. |
| `gesture` | `struct` | &mdash; | The move or resize in progress, or an empty struct. |
| `interactions` | `struct` | &mdash; | The Interaction of each window that has content, by window id. |
| `pending` | `array` | &mdash; | The actions that window content answered with and nobody took yet: structs { window, action, interaction }. |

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

<div class="bx-filter-item" data-n="Any init( required Any screen )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( required Any screen )`

Starts with no windows.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `screen` | `Any` | yes | &mdash; | A Size: the area windows may use. |


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any setScreen( required Any screen )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any setScreen( required Any screen )`

Tells the manager the screen changed size. Windows are pulled back inside it.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `screen` | `Any` | yes | &mdash; | A Size. |


</div>


<div class="bx-filter-item" data-n="Any open( required struct definition )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any open( required struct definition )`

Opens a window and puts it on top.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `definition` | `struct` | yes | &mdash; | kind, title, width, height, x, y, content, duration (a toast only, milliseconds) and level (a toast only).             Without x and y the window is placed by its kind: centered, or bottom right for a toast, or against the right edge for a drawer. |

- **Returns** The window id.
- **@throws** InvalidArgument When the kind is not one of the allowed words.


</div>


<div class="bx-filter-item" data-n="Any close( required string id )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any close( required string id )`

Closes a window. A window that is not there is ignored.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `id` | `string` | yes | &mdash; | The window id. |

- **Returns** True when a window was closed.


</div>


<div class="bx-filter-item" data-n="Any closeTop()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any closeTop()`

Closes the top window that is not a toast.

- **Returns** True when a window was closed.


</div>


<div class="bx-filter-item" data-n="Any has( required string id )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any has( required string id )`

Whether a window with this id is open.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `id` | `string` | yes | &mdash; | The window id. |


</div>


<div class="bx-filter-item" data-n="Any get( required string id )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any get( required string id )`

A copy of one window.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `id` | `string` | yes | &mdash; | The window id. |

- **@throws** UnknownWindow When there is no such window.


</div>


<div class="bx-filter-item" data-n="Any list()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any list()`

The ids from the bottom window to the top one.


</div>


<div class="bx-filter-item" data-n="Any top()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any top()`

The id of the top window that is not a toast, or an empty string.


</div>


<div class="bx-filter-item" data-n="Any focus( required string id )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any focus( required string id )`

Raises a window to the top. A modal stays above the windows that are not modal.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `id` | `string` | yes | &mdash; | The window id. |


</div>


<div class="bx-filter-item" data-n="Any trapped()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any trapped()`

Whether a modal or palette is open. Input outside it is dropped while it is.


</div>


<div class="bx-filter-item" data-n="Any scopes()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any scopes()`

The key scopes that are active, most specific first: the top window, then global.


</div>


<div class="bx-filter-item" data-n="Any move( required string id, required numeric x, required numeric y )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any move( required string id, required numeric x, required numeric y )`

Moves a window so its top left corner is at a cell. The window stays on screen.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `id` | `string` | yes | &mdash; | The window id. |
| `x` | `numeric` | yes | &mdash; | The column. |
| `y` | `numeric` | yes | &mdash; | The row. |


</div>


<div class="bx-filter-item" data-n="Any resize( required string id, required numeric width, required numeric height )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any resize( required string id, required numeric width, required numeric height )`

Changes the size of a window. The smallest size is 8 by 3.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `id` | `string` | yes | &mdash; | The window id. |
| `width` | `numeric` | yes | &mdash; | The new width. |
| `height` | `numeric` | yes | &mdash; | The new height. |


</div>


<div class="bx-filter-item" data-n="Any hitTest( required numeric x, required numeric y )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any hitTest( required numeric x, required numeric y )`

What is at a cell: the top window there and which part of it.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `x` | `numeric` | yes | &mdash; | The column. |
| `y` | `numeric` | yes | &mdash; | The row. |

- **Returns** { id, part } where part is close, title, resize or body, or an empty id when no window is there.


</div>


<div class="bx-filter-item" data-n="Any handleMouse( required Any event )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any handleMouse( required Any event )`

Gives a mouse event to the windows. A press raises a window, a press on the close mark closes it, a press on the
title starts a move, a press on the corner starts a resize, and a drag carries the move or resize on.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `event` | `Any` | yes | &mdash; | A mouse Event. |

- **Returns** True when a window took the event. While a modal is open every mouse event is taken.


</div>


<div class="bx-filter-item" data-n="Any handleKey( required Any event )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any handleKey( required Any event )`

Moves or resizes the top window from the keyboard: ctrl+arrows move it, ctrl+shift+arrows resize it.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `event` | `Any` | yes | &mdash; | A key Event. |

- **Returns** True when a window changed.


</div>


<div class="bx-filter-item" data-n="Any interactionOf( required string id )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any interactionOf( required string id )`

The Interaction of a window that has been drawn, which holds the focus and the state of its controls.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `id` | `string` | yes | &mdash; | The window id. |

- **Returns** The Interaction, or null when the window has no content or was not drawn yet.


</div>


<div class="bx-filter-item" data-n="Any handleContentKey( required Any event )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any handleContentKey( required Any event )`

Gives a key to the content of the top window that is not a toast.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `event` | `Any` | yes | &mdash; | A key Event. |

- **Returns** True when the window has controls that can take it (a focus ring), whether or not they used the key. The
        action they answered with is kept for takeAction().


</div>


<div class="bx-filter-item" data-n="Any capturing()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any capturing()`

Whether the focused control of the top window takes typed text.


</div>


<div class="bx-filter-item" data-n="Any takeAction()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any takeAction()`

The next action that a window's content answered with, which is then forgotten. Call it until it gives null.

- **Returns** A struct { window, action, interaction }, or null.


</div>


<div class="bx-filter-item" data-n="Any advance( required numeric milliseconds )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any advance( required numeric milliseconds )`

Moves time forward. A toast closes when it is older than its duration.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `milliseconds` | `numeric` | yes | &mdash; | How much time passed. |


</div>


<div class="bx-filter-item" data-n="Any draw( required Any frame, required Any context, any theme )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any draw( required Any frame, required Any context, any theme )`

Draws every window into the frame, bottom first.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `frame` | `Any` | yes | &mdash; | The frame Buffer. |
| `context` | `Any` | yes | &mdash; | The context given to content functions. |
| `theme` | `any` | no | &mdash; | A Theme. Defaults to the default theme. |


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any forward( required string id, required Any event )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any forward( required string id, required Any event )`

Gives an event to the Interaction of a window and keeps the action it answered with.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `id` | `string` | yes | &mdash; | The window id. |
| `event` | `Any` | yes | &mdash; | A key or mouse Event. |


</div>


<div class="bx-filter-item" data-n="Any place( required Any item )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any place( required Any item )`

Puts a window on top of the stack. A window that is not a modal goes just below the lowest modal, so modals stay above.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `item` | `Any` | yes | &mdash; | The window struct. |


</div>


<div class="bx-filter-item" data-n="Any clamp( required Any item )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any clamp( required Any item )`

Keeps a window inside the screen.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `item` | `Any` | yes | &mdash; | The window struct. |


</div>


<div class="bx-filter-item" data-n="Any isTrapper( required string id )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any isTrapper( required string id )`

Whether a window is the one that traps input: the top modal or palette.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `id` | `string` | yes | &mdash; | The window id. |


</div>


<div class="bx-filter-item" data-n="Any indexOf( required string id )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any indexOf( required string id )`

The position of a window in the stack, or zero.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `id` | `string` | yes | &mdash; | The window id. |


</div>


<div class="bx-filter-item" data-n="Any requireIndex( required string id )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any requireIndex( required string id )`

The position of a window, or an error.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `id` | `string` | yes | &mdash; | The window id. |


</div>



</div>


</div>

