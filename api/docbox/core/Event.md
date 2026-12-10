---
title: "Event"
summary: "Something that happened that an app may react to: a key press, a mouse action, a resized terminal, pasted text, a focus change or a timer tick."
tags: [api, docbox]
---

# Event

`core.Event` &middot; Class

Something that happened that an app may react to: a key press, a mouse action, a resized terminal, pasted text,
a focus change or a timer tick. Engines produce events and the run loop hands them to the app.

An Event is immutable. Make one with a static builder:

  Event::key( "ctrl+k" )                       a key press, written as a shortcut string
  Event::mouse( "press", 12, 4, "left" )       a mouse action at a cell
  Event::resize( 120, 40 )                     the terminal changed size
  Event::paste( "hello" )                      text pasted in one go
  Event::focus( true )                         the terminal window gained (true) or lost (false) focus
  Event::tick( 250 )                           a timer fired after this many milliseconds

Every accessor works on every event. One that does not apply to the event's type returns an empty value
("" for text, 0 for numbers, false for a flag, an empty array for modifiers).

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `type` | `string` | &mdash; | What happened: "key", "mouse", "resize", "paste", "focus" or "tick". |
| `key` | `string` | &mdash; | For a key: its canonical name such as "k", "enter", "f5" or "up". |
| `modifiers` | `array` | &mdash; | For a key or a mouse event: the held modifiers, in the order ctrl, alt, shift, meta. |
| `mouseType` | `string` | &mdash; | For a mouse event: "press", "release", "move", "drag", "scrollup" or "scrolldown". |
| `button` | `string` | &mdash; | For a mouse event: "left", "middle", "right" or "none". |
| `x` | `numeric` | &mdash; | For a mouse event: the column, counted from 0. |
| `y` | `numeric` | &mdash; | For a mouse event: the row, counted from 0. |
| `width` | `numeric` | &mdash; | For a resize: the new number of columns. |
| `height` | `numeric` | &mdash; | For a resize: the new number of rows. |
| `text` | `string` | &mdash; | For a paste: the pasted text. |
| `gained` | `boolean` | &mdash; | For a focus change: true when focus was gained. |
| `milliseconds` | `numeric` | &mdash; | For a tick: the milliseconds that passed. |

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

<div class="bx-filter-item" data-n="Any init( required string type, struct fields = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( required string type, struct fields = {} )`

Create an Event. Use the static builders (key, mouse, resize, paste, focus, tick) instead of calling this.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `type` | `string` | yes | &mdash; | One of "key", "mouse", "resize", "paste", "focus" or "tick". |
| `fields` | `struct` | no | `{}` | The values for that type, by property name. Properties that are left out take their empty value. |

- **Returns** The new Event.
- **@throws** InvalidArgument When the type is unknown.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any type()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any type()`

What happened.

- **Returns** "key", "mouse", "resize", "paste", "focus" or "tick".


</div>


<div class="bx-filter-item" data-n="Any keyName()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any keyName()`

The key name of a key press. It is called keyName because key is the builder: Event::key( "ctrl+k" ).

- **Returns** The canonical key name such as "k", "enter" or "f5", or "" for other types.


</div>


<div class="bx-filter-item" data-n="Any modifiers()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any modifiers()`

The held modifiers.

- **Returns** An array of "ctrl", "alt", "shift" and "meta", in that order. Empty when none are held.


</div>


<div class="bx-filter-item" data-n="Any has( required string modifier )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any has( required string modifier )`

Whether a modifier is held.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `modifier` | `string` | yes | &mdash; | "ctrl", "alt", "shift" or "meta". |

- **Returns** True when it is held.


</div>


<div class="bx-filter-item" data-n="Any mouseType()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any mouseType()`

The kind of mouse action.

- **Returns** "press", "release", "move", "drag", "scrollup" or "scrolldown", or "" for other types.


</div>


<div class="bx-filter-item" data-n="Any button()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any button()`

The mouse button.

- **Returns** "left", "middle", "right" or "none", or "" for other types.


</div>


<div class="bx-filter-item" data-n="Any x()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any x()`

The column of a mouse event.

- **Returns** The column, 0 for other types.


</div>


<div class="bx-filter-item" data-n="Any y()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any y()`

The row of a mouse event.

- **Returns** The row, 0 for other types.


</div>


<div class="bx-filter-item" data-n="Any width()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any width()`

The columns of a resize.

- **Returns** The width, 0 for other types.


</div>


<div class="bx-filter-item" data-n="Any height()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any height()`

The rows of a resize.

- **Returns** The height, 0 for other types.


</div>


<div class="bx-filter-item" data-n="Any text()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any text()`

The text of a paste.

- **Returns** The pasted text, "" for other types.


</div>


<div class="bx-filter-item" data-n="Any gained()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any gained()`

Whether a focus event gained focus.

- **Returns** True when focus was gained, false for lost focus and for other types.


</div>


<div class="bx-filter-item" data-n="Any milliseconds()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any milliseconds()`

The milliseconds of a tick.

- **Returns** The milliseconds, 0 for other types.


</div>


<div class="bx-filter-item" data-n="Any equals( required Any other )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any equals( required Any other )`

Whether another Event is the same type with the same values.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `other` | `Any` | yes | &mdash; | The Event to compare with. |

- **Returns** True when every value matches.


</div>


<div class="bx-filter-item" data-n="Any toString()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any toString()`

A short readable form, for logs and failing tests: key(ctrl+k), mouse(press left 12,4), resize(80x24),
paste(hello), focus(gained), tick(250).

- **Returns** The text.


</div>


<div class="bx-filter-item" data-n="Any key( required string shortcut )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any key( required string shortcut )`

A key press, written as a shortcut string such as "ctrl+k", "enter" or "shift+f5".

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `shortcut` | `string` | yes | &mdash; | One key press. A chord such as "g g" is several presses: use Key::parse for those. |

- **Returns** A key Event.
- **@throws** InvalidArgument When the text is not exactly one valid key press.


</div>


<div class="bx-filter-item" data-n="Any mouse( required string type, required numeric x, required numeric y, string button = &quot;none&quot;, array modifiers = [] )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any mouse( required string type, required numeric x, required numeric y, string button = "none", array modifiers = [] )`

A mouse action at a cell.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `type` | `string` | yes | &mdash; | "press", "release", "move", "drag", "scrollup" or "scrolldown". |
| `x` | `numeric` | yes | &mdash; | The column, counted from 0. |
| `y` | `numeric` | yes | &mdash; | The row, counted from 0. |
| `button` | `string` | no | `none` | "left", "middle", "right" or "none". Defaults to "none". |
| `modifiers` | `array` | no | `[]` | The held modifiers as an array of names such as [ "ctrl" ]. Defaults to none. |

- **Returns** A mouse Event.
- **@throws** InvalidArgument When the type, button or a modifier is not one of the allowed words.


</div>


<div class="bx-filter-item" data-n="Any resize( required numeric width, required numeric height )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any resize( required numeric width, required numeric height )`

The terminal changed size.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `width` | `numeric` | yes | &mdash; | The new number of columns. |
| `height` | `numeric` | yes | &mdash; | The new number of rows. |

- **Returns** A resize Event.


</div>


<div class="bx-filter-item" data-n="Any paste( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any paste( required string text )`

Text pasted in one go.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The pasted text. |

- **Returns** A paste Event.


</div>


<div class="bx-filter-item" data-n="Any focus( required boolean gained )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any focus( required boolean gained )`

The terminal window gained or lost focus.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `gained` | `boolean` | yes | &mdash; | True when focus was gained, false when it was lost. |

- **Returns** A focus Event.


</div>


<div class="bx-filter-item" data-n="Any tick( required numeric milliseconds )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any tick( required numeric milliseconds )`

A timer fired.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `milliseconds` | `numeric` | yes | &mdash; | How many milliseconds passed since the last tick. |

- **Returns** A tick Event.


</div>


<div class="bx-filter-item" data-n="Any focus( required boolean gained )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any focus( required boolean gained )`

The terminal window gained or lost focus.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `gained` | `boolean` | yes | &mdash; | True when focus was gained, false when it was lost. |

- **Returns** A focus Event.


</div>


<div class="bx-filter-item" data-n="Any paste( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any paste( required string text )`

Text pasted in one go.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The pasted text. |

- **Returns** A paste Event.


</div>


<div class="bx-filter-item" data-n="Any mouse( required string type, required numeric x, required numeric y, string button = &quot;none&quot;, array modifiers = [] )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any mouse( required string type, required numeric x, required numeric y, string button = "none", array modifiers = [] )`

A mouse action at a cell.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `type` | `string` | yes | &mdash; | "press", "release", "move", "drag", "scrollup" or "scrolldown". |
| `x` | `numeric` | yes | &mdash; | The column, counted from 0. |
| `y` | `numeric` | yes | &mdash; | The row, counted from 0. |
| `button` | `string` | no | `none` | "left", "middle", "right" or "none". Defaults to "none". |
| `modifiers` | `array` | no | `[]` | The held modifiers as an array of names such as [ "ctrl" ]. Defaults to none. |

- **Returns** A mouse Event.
- **@throws** InvalidArgument When the type, button or a modifier is not one of the allowed words.


</div>


<div class="bx-filter-item" data-n="Any key( required string shortcut )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any key( required string shortcut )`

A key press, written as a shortcut string such as "ctrl+k", "enter" or "shift+f5".

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `shortcut` | `string` | yes | &mdash; | One key press. A chord such as "g g" is several presses: use Key::parse for those. |

- **Returns** A key Event.
- **@throws** InvalidArgument When the text is not exactly one valid key press.


</div>


<div class="bx-filter-item" data-n="Any tick( required numeric milliseconds )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any tick( required numeric milliseconds )`

A timer fired.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `milliseconds` | `numeric` | yes | &mdash; | How many milliseconds passed since the last tick. |

- **Returns** A tick Event.


</div>


<div class="bx-filter-item" data-n="Any resize( required numeric width, required numeric height )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any resize( required numeric width, required numeric height )`

The terminal changed size.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `width` | `numeric` | yes | &mdash; | The new number of columns. |
| `height` | `numeric` | yes | &mdash; | The new number of rows. |

- **Returns** A resize Event.


</div>



</div>


</div>

