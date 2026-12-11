---
title: "Recording"
summary: "A finished recording of a terminal session: the size at the start and the events in order."
tags: [api, docbox]
---

# Recording

`terminal.Recording` &middot; Class

A finished recording of a terminal session: the size at the start and the events in order. A Recorder makes one and a
file loads into one. It replays without a process, either as a ScriptedPty that an app or a terminal control reads,
or straight through an Emulator to get the screens.

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `cols` | `numeric` | &mdash; | Columns at the start. |
| `rows` | `numeric` | &mdash; | Rows at the start. |
| `log` | `array` | &mdash; | The events: structs with t, k (out, in, size or exit) and the data of the kind. |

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

<div class="bx-filter-item" data-n="Any init( required numeric cols, required numeric rows, required array events )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( required numeric cols, required numeric rows, required array events )`

Create a Recording. Use Recorder::load(), Recorder::fromChunks() or Recorder.recording() instead.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `cols` | `numeric` | yes | &mdash; | Columns. |
| `rows` | `numeric` | yes | &mdash; | Rows. |
| `events` | `array` | yes | &mdash; | The events. |

- **Returns** The Recording.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any size()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any size()`

The size at the start.

- **Returns** A struct { cols, rows }.


</div>


<div class="bx-filter-item" data-n="Any events()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any events()`

Every event.

- **Returns** An array of structs.


</div>


<div class="bx-filter-item" data-n="Any outputs()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any outputs()`

The output chunks, in order.

- **Returns** An array of strings.


</div>


<div class="bx-filter-item" data-n="Any inputs()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any inputs()`

What the app sent, in order.

- **Returns** An array of strings.


</div>


<div class="bx-filter-item" data-n="Any exitCode()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any exitCode()`

The exit code, if the child exited during the recording.

- **Returns** The code, or null.


</div>


<div class="bx-filter-item" data-n="Any replay( struct options = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any replay( struct options = {} )`

A ScriptedPty that plays the output chunks, in the size of the recording.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `options` | `struct` | no | `{}` | keepOpen to leave the child alive after the last chunk. exitCode is taken from the recording. |

- **Returns** A ScriptedPty.


</div>


<div class="bx-filter-item" data-n="Any emulator()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any emulator()`

Play the whole recording through an Emulator. Resizes in the recording resize the emulator.

- **Returns** The Emulator, at the end of the session.


</div>


<div class="bx-filter-item" data-n="Any duration()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any duration()`

The time of the last event.

- **Returns** Milliseconds, 0 for an empty recording.


</div>


<div class="bx-filter-item" data-n="Any emulatorAt( required numeric milliseconds )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any emulatorAt( required numeric milliseconds )`

Play the events up to a time through an Emulator.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `milliseconds` | `numeric` | yes | &mdash; | The time since the start. Every event with a time up to and including it is played. |

- **Returns** The Emulator, as it was at that time.


</div>


<div class="bx-filter-item" data-n="Any screens()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any screens()`

The screen as text after each output chunk.

- **Returns** An array of strings, one for each output chunk.


</div>


<div class="bx-filter-item" data-n="Any finalScreen()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any finalScreen()`

The screen as text at the end of the session.

- **Returns** The text, trailing spaces and empty lines trimmed.


</div>


<div class="bx-filter-item" data-n="Any toText()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any toText()`

The recording as JSON lines, the text of a file.

- **Returns** The text.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any shown( required Any emu )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any shown( required Any emu )`

The screen as text with trailing spaces and trailing empty lines removed.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `emu` | `Any` | yes | &mdash; | The Emulator. |

- **Returns** The text.


</div>


<div class="bx-filter-item" data-n="Any quote( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any quote( required string text )`

A JSON string, written the same way on every runtime: control characters as lower case \u00xx.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |

- **Returns** The quoted text.


</div>


<div class="bx-filter-item" data-n="Any applyTo( required Any emu, required struct event )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any applyTo( required Any emu, required struct event )`

Feed one event to an emulator.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `emu` | `Any` | yes | &mdash; | The Emulator. |
| `event` | `struct` | yes | &mdash; | The event. |


</div>


<div class="bx-filter-item" data-n="Any ofKind( required string kind )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any ofKind( required string kind )`

The data of the events of one kind.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `kind` | `string` | yes | &mdash; | out or in. |

- **Returns** An array of strings.


</div>



</div>


</div>

