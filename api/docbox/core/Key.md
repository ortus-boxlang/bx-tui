---
title: "Key"
summary: "Reads and writes shortcut strings such as \"ctrl+k\", \"shift+tab\" and the chord \"g g\"."
tags: [api, docbox]
---

# Key

`core.Key` &middot; Class

Reads and writes shortcut strings such as "ctrl+k", "shift+tab" and the chord "g g".

A shortcut is one or more key presses separated by spaces. A key press is zero or more modifiers and then
a key, joined by "+":

  "k"            the k key
  "ctrl+k"       k with control held
  "ctrl+alt+up"  the up arrow with control and alt held
  "g g"          a chord: g, then g again
  "ctrl+k ctrl+s"

Modifiers are ctrl, alt, shift and meta. These aliases are accepted: control (ctrl), option and opt (alt),
cmd, command, super and win (meta). A single uppercase letter means shift plus that letter, so "K" is "shift+k".

Key names are one character ("a", "1", "?", "+"), or one of: enter, tab, escape, backspace, delete, insert,
home, end, pageup, pagedown, up, down, left, right, space, and f1 to f24. These aliases are accepted: esc (escape),
return (enter), del (delete), ins (insert), pgup (pageup), pgdn and pgdown (pagedown).

Names are not case sensitive. format() always writes the same canonical text, so a keymap can be compared as text.

Example:

  Key::parse( "Ctrl+K" )[ 1 ].keyName();   // "k"
  Key::format( Event::key( "esc" ) );      // "escape"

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

<div class="bx-filter-item" data-n="Any parse( required string shortcut )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any parse( required string shortcut )`

Read a shortcut string into one key Event per key press.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `shortcut` | `string` | yes | &mdash; | The text, such as "ctrl+k" or "g g". |

- **Returns** An array of key Events, in order. One element for a single key press.
- **@throws** InvalidArgument When the text is empty, or a modifier or key name is unknown, or a modifier is repeated.


</div>


<div class="bx-filter-item" data-n="Any format( required Any events )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any format( required Any events )`

Write key Events as canonical shortcut text. This is the inverse of parse().

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `events` | `Any` | yes | &mdash; | One key Event, or an array of them for a chord. |

- **Returns** The text, such as "ctrl+k" or "g g". Steps are separated by one space.
- **@throws** InvalidArgument When an Event is not a key Event.


</div>


<div class="bx-filter-item" data-n="Any normalizeModifiers( required array modifiers )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any normalizeModifiers( required array modifiers )`

Check a list of modifier names and put them in the canonical order ctrl, alt, shift, meta.
Aliases are turned into their canonical name and repeats are removed.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `modifiers` | `array` | yes | &mdash; | An array of names such as [ "shift", "control" ]. |

- **Returns** The array in canonical order, for example [ "ctrl", "shift" ].
- **@throws** InvalidArgument When a name is not a modifier.


</div>


<div class="bx-filter-item" data-n="Any normalizeModifiers( required array modifiers )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any normalizeModifiers( required array modifiers )`

Check a list of modifier names and put them in the canonical order ctrl, alt, shift, meta.
Aliases are turned into their canonical name and repeats are removed.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `modifiers` | `array` | yes | &mdash; | An array of names such as [ "shift", "control" ]. |

- **Returns** The array in canonical order, for example [ "ctrl", "shift" ].
- **@throws** InvalidArgument When a name is not a modifier.


</div>


<div class="bx-filter-item" data-n="Any format( required Any events )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any format( required Any events )`

Write key Events as canonical shortcut text. This is the inverse of parse().

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `events` | `Any` | yes | &mdash; | One key Event, or an array of them for a chord. |

- **Returns** The text, such as "ctrl+k" or "g g". Steps are separated by one space.
- **@throws** InvalidArgument When an Event is not a key Event.


</div>


<div class="bx-filter-item" data-n="Any parse( required string shortcut )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any parse( required string shortcut )`

Read a shortcut string into one key Event per key press.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `shortcut` | `string` | yes | &mdash; | The text, such as "ctrl+k" or "g g". |

- **Returns** An array of key Events, in order. One element for a single key press.
- **@throws** InvalidArgument When the text is empty, or a modifier or key name is unknown, or a modifier is repeated.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any parseStep( required string step )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any parseStep( required string step )`

Read one key press such as "ctrl+k".

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `step` | `string` | yes | &mdash; | The text of one press, with no spaces. |

- **Returns** A key Event.


</div>


<div class="bx-filter-item" data-n="Any canonicalModifier( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any canonicalModifier( required string name )`

The canonical name of a modifier.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | A modifier or one of its aliases. |

- **Returns** "ctrl", "alt", "shift" or "meta".
- **@throws** InvalidArgument When the name is not a modifier.


</div>


<div class="bx-filter-item" data-n="Any canonicalKey( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any canonicalKey( required string name )`

The canonical name of a key.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | A key name or one of its aliases, or a single character. |

- **Returns** The canonical name: a single character in lower case, or a name such as "enter" or "f5".
- **@throws** InvalidArgument When the name is not a known key.


</div>


<div class="bx-filter-item" data-n="Any canonicalModifier( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any canonicalModifier( required string name )`

The canonical name of a modifier.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | A modifier or one of its aliases. |

- **Returns** "ctrl", "alt", "shift" or "meta".
- **@throws** InvalidArgument When the name is not a modifier.


</div>


<div class="bx-filter-item" data-n="Any canonicalKey( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any canonicalKey( required string name )`

The canonical name of a key.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | A key name or one of its aliases, or a single character. |

- **Returns** The canonical name: a single character in lower case, or a name such as "enter" or "f5".
- **@throws** InvalidArgument When the name is not a known key.


</div>


<div class="bx-filter-item" data-n="Any parseStep( required string step )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any parseStep( required string step )`

Read one key press such as "ctrl+k".

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `step` | `string` | yes | &mdash; | The text of one press, with no spaces. |

- **Returns** A key Event.


</div>



</div>


</div>

