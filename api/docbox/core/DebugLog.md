---
title: "DebugLog"
summary: "The debug log: one class writes tui.log, and nothing is ever printed to the terminal."
tags: [api, docbox]
---

# DebugLog

`core.DebugLog` &middot; Class

The debug log: one class writes tui.log, and nothing is ever printed to the terminal. A message has a level, and the
log keeps only the messages at or below its own level:

  off    nothing is written
  error  failures with their stack traces
  info   the engine and its capabilities, actions, run start and end
  debug  input events, state changes with their source, window and focus changes, dirty reasons
  trace  frame timings and every redraw

Secrets are redacted before anything is written: in a struct, a key that has KEY, TOKEN, SECRET or PASSWORD in its name
gets the value ***, and in a text a word such as api_key=abc or password: abc gets its value replaced.

Example:

  log = new DebugLog( "tui.log", "debug" );
  log.info( "started", { engine : "memory", apiKey : "abc" } );   // the key is written as ***
  log.entries();                                                     // the last lines, for the debug overlay

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `file` | `string` | &mdash; | The path of the log file, or an empty string for a log that is only kept in memory. |
| `levelName` | `string` | &mdash; | The level: off, error, info, debug or trace. |
| `lines` | `array` | &mdash; | The lines written so far, newest last, up to the keep limit. |
| `keep` | `numeric` | &mdash; | How many lines are kept in memory. |
| `clock` | `any` | &mdash; | A function that gives the time stamp text. Tests give a fixed one. |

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

<div class="bx-filter-item" data-n="Any init( string file, string level = &quot;info&quot;, struct options = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( string file, string level = "info", struct options = {} )`

Create a log.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `file` | `string` | no | &mdash; | The log file. Lines are appended. Leave empty to keep lines in memory only. |
| `level` | `string` | no | `info` | off, error, info, debug or trace. |
| `options` | `struct` | no | `{}` | keep (lines kept in memory, 200) and clock (a function that gives the time stamp text). |

- **Returns** The log.
- **@throws** InvalidArgument When the level is not one of the words.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any setClock( required Any clock )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any setClock( required Any clock )`

Replaces the clock that stamps each line. A test or an example that draws the overlay gives a fixed one.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `clock` | `Any` | yes | &mdash; | A function that takes no arguments and gives the time stamp text. |

- **Returns** This log, to chain.


</div>


<div class="bx-filter-item" data-n="Any setLevel( required string level )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any setLevel( required string level )`

Change the level.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `level` | `string` | yes | &mdash; | off, error, info, debug or trace. |

- **@throws** InvalidArgument When the level is not one of the words.


</div>


<div class="bx-filter-item" data-n="Any level()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any level()`

The level.

- **Returns** off, error, info, debug or trace.


</div>


<div class="bx-filter-item" data-n="Any writes( required string level )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any writes( required string level )`

Whether a message of a level is written.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `level` | `string` | yes | &mdash; | The level of the message. |

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any write( required string level, required string message, struct data = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any write( required string level, required string message, struct data = {} )`

Write a message.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `level` | `string` | yes | &mdash; | error, info, debug or trace. |
| `message` | `string` | yes | &mdash; | The text. Secrets in it are redacted. |
| `data` | `struct` | no | `{}` | More facts, as a struct. Secrets in it are redacted. |


</div>


<div class="bx-filter-item" data-n="Any error( required string message, struct data = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any error( required string message, struct data = {} )`

Write an error. The stack trace of a caught error is part of the data.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `message` | `string` | yes | &mdash; | The text. |
| `data` | `struct` | no | `{}` | More facts. |


</div>


<div class="bx-filter-item" data-n="Any info( required string message, struct data = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any info( required string message, struct data = {} )`

Write an information message.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `message` | `string` | yes | &mdash; | The text. |
| `data` | `struct` | no | `{}` | More facts. |


</div>


<div class="bx-filter-item" data-n="Any debug( required string message, struct data = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any debug( required string message, struct data = {} )`

Write a debug message.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `message` | `string` | yes | &mdash; | The text. |
| `data` | `struct` | no | `{}` | More facts. |


</div>


<div class="bx-filter-item" data-n="Any trace( required string message, struct data = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any trace( required string message, struct data = {} )`

Write a trace message.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `message` | `string` | yes | &mdash; | The text. |
| `data` | `struct` | no | `{}` | More facts. |


</div>


<div class="bx-filter-item" data-n="Any failure( required string where, required Any problem )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any failure( required string where, required Any problem )`

Write a caught error with its message, type and stack trace.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `where` | `string` | yes | &mdash; | What was running. |
| `problem` | `Any` | yes | &mdash; | The caught error. |


</div>


<div class="bx-filter-item" data-n="Any entries()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any entries()`

The lines kept in memory, oldest first.

- **Returns** A copy of the array.


</div>


<div class="bx-filter-item" data-n="Any path()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any path()`

The log file path, or an empty string.


</div>


<div class="bx-filter-item" data-n="Any disabled()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any disabled()`

A log that writes nothing.

- **Returns** A log with the level off.


</div>


<div class="bx-filter-item" data-n="Any secret( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any secret( required string name )`

Whether a name is the name of a secret: it has key, token, secret or password in it.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | A struct key or a word. |

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any redact( required Any value )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any redact( required Any value )`

A copy of a value with the values of secret names replaced by ***, deep in structs and arrays.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `value` | `Any` | yes | &mdash; | Any value. |

- **Returns** The redacted copy.


</div>


<div class="bx-filter-item" data-n="Any mask( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any mask( required string text )`

A text with the values of secret words replaced. In name=value and name:value the value goes, and in "name: value"
(a word that ends in a colon) the next word goes.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |

- **Returns** The text with *** for each secret value.


</div>


<div class="bx-filter-item" data-n="Any secret( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any secret( required string name )`

Whether a name is the name of a secret: it has key, token, secret or password in it.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | A struct key or a word. |

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any disabled()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any disabled()`

A log that writes nothing.

- **Returns** A log with the level off.


</div>


<div class="bx-filter-item" data-n="Any mask( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any mask( required string text )`

A text with the values of secret words replaced. In name=value and name:value the value goes, and in "name: value"
(a word that ends in a colon) the next word goes.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |

- **Returns** The text with *** for each secret value.


</div>


<div class="bx-filter-item" data-n="Any redact( required Any value )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any redact( required Any value )`

A copy of a value with the values of secret names replaced by ***, deep in structs and arrays.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `value` | `Any` | yes | &mdash; | Any value. |

- **Returns** The redacted copy.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any rank( required string level )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any rank( required string level )`

The number of a level, where a higher number means more detail. Off and unknown words are 0.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `level` | `string` | yes | &mdash; | A level word. |


</div>



</div>


</div>

