---
title: "Recorder"
summary: "Records a terminal session so it can be saved, replayed and checked against golden screens without a process."
tags: [api, docbox]
---

# Recorder

`terminal.Recorder` &middot; Class

Records a terminal session so it can be saved, replayed and checked against golden screens without a process. It
replaces the recorders in the tools/ folder of BxRig.

A Recorder collects events: output of the child, input the app sent, resizes and the exit. wrap() puts a Recorder
between an app and a Pty, so a real session is recorded as it runs. save() writes the events as JSON lines, load()
reads them back as a Recording, and a Recording replays through a ScriptedPty or an Emulator.

The file format is one JSON object per line. The first line is the header, then one line for each event:

  {"v":1,"cols":80,"rows":24}
  {"t":0,"k":"out","d":"hello\r\n"}
  {"t":120,"k":"in","d":"ls\r"}
  {"t":300,"k":"size","cols":100,"rows":30}
  {"t":900,"k":"exit","code":0}

t is the milliseconds since the start. Replay ignores time and plays one output chunk for each read, which makes golden
screens deterministic.

Example:

  recorder = new Recorder( 80, 24 );
  pty = recorder.wrap( Pty::open( "sh" ) );
  // ... run the app, then
  recorder.save( "session.rec" );
  // later, in a spec
  recording = Recorder::load( "session.rec" );
  recording.finalScreen();

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `cols` | `numeric` | &mdash; | The columns of the terminal at the start. |
| `rows` | `numeric` | &mdash; | The rows of the terminal at the start. |
| `log` | `array` | &mdash; | The events so far, in order. |
| `startedAt` | `numeric` | &mdash; | getTickCount() at the start. |
| `step` | `numeric` | &mdash; | When set, every event gets this many milliseconds more than the one before, instead of the clock. |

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

<div class="bx-filter-item" data-n="Any init( required numeric cols, required numeric rows, numeric step = 0 )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( required numeric cols, required numeric rows, numeric step = 0 )`

Start a recording.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `cols` | `numeric` | yes | &mdash; | The columns. |
| `rows` | `numeric` | yes | &mdash; | The rows. |
| `step` | `numeric` | no | `0` | Fixed milliseconds between events, for a recording that does not depend on the clock. 0 uses the clock. |

- **Returns** The new Recorder.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any output( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any output( required string text )`

Record output of the child.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |

- **Returns** This Recorder.


</div>


<div class="bx-filter-item" data-n="Any input( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any input( required string text )`

Record input the app sent to the child.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |

- **Returns** This Recorder.


</div>


<div class="bx-filter-item" data-n="Any resize( required numeric cols, required numeric rows )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any resize( required numeric cols, required numeric rows )`

Record a resize.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `cols` | `numeric` | yes | &mdash; | The new columns. |
| `rows` | `numeric` | yes | &mdash; | The new rows. |

- **Returns** This Recorder.


</div>


<div class="bx-filter-item" data-n="Any exit( required numeric code )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any exit( required numeric code )`

Record that the child exited.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `code` | `numeric` | yes | &mdash; | The exit code. |

- **Returns** This Recorder.


</div>


<div class="bx-filter-item" data-n="Any wrap( required Any pty )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any wrap( required Any pty )`

Put a Pty behind a recording one. Use the result in place of the Pty.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `pty` | `Any` | yes | &mdash; | The Pty to record. |

- **Returns** A RecordingPty.


</div>


<div class="bx-filter-item" data-n="Any events()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any events()`

The events so far.

- **Returns** An array of structs.


</div>


<div class="bx-filter-item" data-n="Any recording()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any recording()`

What was recorded, as a Recording.

- **Returns** A Recording.


</div>


<div class="bx-filter-item" data-n="Any save( required string path )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any save( required string path )`

Write the recording to a file as JSON lines.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `path` | `string` | yes | &mdash; | The file. |

- **Returns** This Recorder.


</div>


<div class="bx-filter-item" data-n="Any load( required string path )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any load( required string path )`

Read a recording from a file.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `path` | `string` | yes | &mdash; | The file. |

- **Returns** A Recording.
- **@throws** InvalidRecording When the file is not a recording.


</div>


<div class="bx-filter-item" data-n="Any parse( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any parse( required string text )`

Read a recording from its text.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The JSON lines. |

- **Returns** A Recording.
- **@throws** InvalidRecording When the text is not a recording.


</div>


<div class="bx-filter-item" data-n="Any fromChunks( required numeric cols, required numeric rows, required array chunks )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any fromChunks( required numeric cols, required numeric rows, required array chunks )`

Build a recording from output chunks, for specs and goldens written by hand.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `cols` | `numeric` | yes | &mdash; | The columns. |
| `rows` | `numeric` | yes | &mdash; | The rows. |
| `chunks` | `array` | yes | &mdash; | An array of strings, played one for each read. |

- **Returns** A Recording.


</div>


<div class="bx-filter-item" data-n="Any load( required string path )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any load( required string path )`

Read a recording from a file.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `path` | `string` | yes | &mdash; | The file. |

- **Returns** A Recording.
- **@throws** InvalidRecording When the file is not a recording.


</div>


<div class="bx-filter-item" data-n="Any fromChunks( required numeric cols, required numeric rows, required array chunks )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any fromChunks( required numeric cols, required numeric rows, required array chunks )`

Build a recording from output chunks, for specs and goldens written by hand.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `cols` | `numeric` | yes | &mdash; | The columns. |
| `rows` | `numeric` | yes | &mdash; | The rows. |
| `chunks` | `array` | yes | &mdash; | An array of strings, played one for each read. |

- **Returns** A Recording.


</div>


<div class="bx-filter-item" data-n="Any parse( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any parse( required string text )`

Read a recording from its text.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The JSON lines. |

- **Returns** A Recording.
- **@throws** InvalidRecording When the text is not a recording.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any add( required struct event )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any add( required struct event )`

Add an event with its time.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `event` | `struct` | yes | &mdash; | The event without t. |

- **Returns** This Recorder.


</div>



</div>


</div>

