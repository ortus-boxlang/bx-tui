---
title: "RecordingPty"
summary: "A Pty that wraps another one and records what passes through it."
tags: [api, docbox]
---

# RecordingPty

`terminal.RecordingPty` &middot; Class

A Pty that wraps another one and records what passes through it. Use it in place of the Pty it wraps: it keeps the same
contract and adds nothing to what the app sees.

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `inner` | `any` | &mdash; | The Pty that does the work. |
| `recorder` | `any` | &mdash; | The Recorder that logs. |
| `exitLogged` | `boolean` | &mdash; | True once the exit was recorded. |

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

<div class="bx-filter-item" data-n="Any init( required Any pty, required Any recorder )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( required Any pty, required Any recorder )`

Wrap a Pty.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `pty` | `Any` | yes | &mdash; | The Pty. |
| `recorder` | `Any` | yes | &mdash; | The Recorder. |

- **Returns** The new RecordingPty.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any read()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any read()`

Read from the wrapped Pty and record it.

- **Returns** The text.


</div>


<div class="bx-filter-item" data-n="Any write( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any write( required string text )`

Write to the wrapped Pty and record it.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |

- **Returns** This Pty.


</div>


<div class="bx-filter-item" data-n="Any resize( required numeric cols, required numeric rows )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any resize( required numeric cols, required numeric rows )`

Resize the wrapped Pty and record it.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `cols` | `numeric` | yes | &mdash; | The columns. |
| `rows` | `numeric` | yes | &mdash; | The rows. |

- **Returns** This Pty.


</div>


<div class="bx-filter-item" data-n="Any alive()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any alive()`

Whether the wrapped Pty is alive.

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any exitCode()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any exitCode()`

The exit code of the wrapped Pty.

- **Returns** The code or null.


</div>


<div class="bx-filter-item" data-n="Any pid()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any pid()`

The process id of the wrapped Pty.

- **Returns** The id.


</div>


<div class="bx-filter-item" data-n="Any size()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any size()`

The size of the wrapped Pty.

- **Returns** A struct { cols, rows }.


</div>


<div class="bx-filter-item" data-n="Any close()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any close()`

Close the wrapped Pty.


</div>



</div>


</div>

