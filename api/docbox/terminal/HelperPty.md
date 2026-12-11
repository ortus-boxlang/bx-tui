---
title: "HelperPty"
summary: "A Pty that runs the child through a small Python 3 helper and talks to it through a spool folder of numbered files."
tags: [api, docbox]
---

# HelperPty

`terminal.HelperPty` &middot; Class

A Pty that runs the child through a small Python 3 helper and talks to it through a spool folder of numbered files.
The helper opens the pseudo-terminal, which neither runtime can do itself. The same code runs on BoxLang and on
MatchBox because it only needs systemExecute and the file functions. See PtyHelper for the file protocol.

Latency is the polling interval of the caller (a frame or a tick) plus about 15 ms in the helper.

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `readCap` | `numeric` | &mdash; | The most text one read() returns, so a chatty child cannot stall a frame. |
| `folder` | `string` | &mdash; | The spool folder. |
| `cols` | `numeric` | &mdash; | Columns. |
| `rows` | `numeric` | &mdash; | Rows. |
| `outNumber` | `numeric` | &mdash; | The next output file to read, a number. |
| `inNumber` | `numeric` | &mdash; | The number of the last input file written. |
| `code` | `any` | &mdash; | The exit code once known, else null. |
| `childPid` | `numeric` | &mdash; | The child's process id once the helper wrote it, else 0. |
| `startedAt` | `numeric` | &mdash; | getTickCount() when the helper was started. |
| `touchedAt` | `numeric` | &mdash; | getTickCount() of the last touch of the alive file. |
| `closed` | `boolean` | &mdash; | True after close(). |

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

<div class="bx-filter-item" data-n="Any init( required string command, array args = [], struct options = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( required string command, array args = [], struct options = {} )`

Start the helper and the child.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `command` | `string` | yes | &mdash; | The program to run. |
| `args` | `array` | no | `[]` | Its arguments. |
| `options` | `struct` | no | `{}` | cols, rows, cwd and env. See Pty::open(). |

- **Returns** This Pty.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any read()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any read()`

The text that arrived since the last read, at most readCap characters. Never blocks.

- **Returns** The text, or an empty string.


</div>


<div class="bx-filter-item" data-n="Any write( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any write( required string text )`

Send text to the child, as if typed.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |

- **Returns** This Pty.


</div>


<div class="bx-filter-item" data-n="Any resize( required numeric cols, required numeric rows )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any resize( required numeric cols, required numeric rows )`

Change the terminal size. The child gets SIGWINCH.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `cols` | `numeric` | yes | &mdash; | The columns. |
| `rows` | `numeric` | yes | &mdash; | The rows. |

- **Returns** This Pty.


</div>


<div class="bx-filter-item" data-n="Any alive()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any alive()`

Whether the child is still running or has output that was not read yet.

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any exitCode()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any exitCode()`

The exit code of the child.

- **Returns** The code, 128 plus the signal when it was killed, or null while it runs.


</div>


<div class="bx-filter-item" data-n="Any pid()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any pid()`

The child's process id.

- **Returns** The id, 0 until the helper has started it.


</div>


<div class="bx-filter-item" data-n="Any size()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any size()`

The terminal size.

- **Returns** A struct { cols, rows }.


</div>


<div class="bx-filter-item" data-n="Any folder()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any folder()`

The spool folder, for tests and for debugging a helper.

- **Returns** The path.


</div>


<div class="bx-filter-item" data-n="Any signal( required numeric signal )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any signal( required numeric signal )`

Send a signal to the child, for example 2 for an interrupt.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `signal` | `numeric` | yes | &mdash; | The signal number. |

- **Returns** This Pty.


</div>


<div class="bx-filter-item" data-n="Any close()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any close()`

Stop the child and remove the spool folder. Safe to call twice.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any send( required string message )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any send( required string message )`

Write one message for the helper, under a temporary name and then renamed.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `message` | `string` | yes | &mdash; | The message, a type letter followed by its body. |


</div>


<div class="bx-filter-item" data-n="Any touch( required boolean force )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any touch( required boolean force )`

Tell the helper its owner is still there. At most once a second.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `force` | `boolean` | yes | &mdash; | Touch even when it was done recently. |


</div>



</div>


</div>

