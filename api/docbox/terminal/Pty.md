---
title: "Pty"
summary: "A child process running in a pseudo-terminal."
tags: [api, docbox]
---

# Pty

`terminal.Pty` &middot; Class

A child process running in a pseudo-terminal. This class is the front door: it tells whether a real pty can be opened
on this machine and opens one. What it returns follows the Pty contract below, which HelperPty, ScriptedPty and
RecordingPty all keep (MatchBox cannot resolve interfaces by module path yet, so they follow it without writing
implements, and the specs check that every method exists).

The contract:

  read()                 text that arrived since the last read. An empty string when there is none. Never blocks.
  write( text )          send text to the child, as if typed
  resize( cols, rows )   tell the child the terminal changed size (it gets SIGWINCH)
  alive()                false once the child has exited and all its output has been read
  exitCode()             the exit code, 128 plus the signal when it was killed, null while alive
  pid()                  the child's process id, 0 when unknown
  size()                 a struct { cols, rows }
  close()                stop the child and free everything. Safe to call twice

Neither BoxLang nor MatchBox has a pty API, so a real pty needs python3 on Linux or macOS. There are two transports:
StreamPty (the JVM: the helper runs under ProcessBuilder and the pipes carry the bytes, no polling delay) and HelperPty
(any runtime: the helper runs detached and numbered files in a spool folder carry the bytes). open() picks StreamPty on
the JVM and HelperPty on MatchBox. Windows has no live pty on either. See docs/m9.md and docs/deferred.md.

Example:

  if ( Pty::available() ) {
    pty = Pty::open( "sh", [ "-c", "echo hi" ] );
    // later, from a tick or a loop
    text = pty.read();
  }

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
</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any available()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any available()`

Whether a real pseudo-terminal can be opened here: Linux or macOS with python3 on the path.

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any unavailableReason()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any unavailableReason()`

Why a real pseudo-terminal cannot be opened here.

- **Returns** The reason, or an empty string when one can.


</div>


<div class="bx-filter-item" data-n="Any open( required string command, array args = [], struct options = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any open( required string command, array args = [], struct options = {} )`

Run a command in a new pseudo-terminal.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `command` | `string` | yes | &mdash; | The program to run, found on the PATH. |
| `args` | `array` | no | `[]` | Its arguments, an array of strings. |
| `options` | `struct` | no | `{}` | A struct: cols (default 80), rows (default 24), cwd (working folder), env (struct of extra variables),          transport ("auto", "stream" or "files"; auto streams on the JVM and uses files on MatchBox). |

- **Returns** A Pty.
- **@throws** PtyUnavailable When no pty can be opened here. The message says why.


</div>


<div class="bx-filter-item" data-n="Any transport()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any transport()`

Which transport open() uses here with the default option.

- **Returns** "stream" on the JVM, "files" on MatchBox.


</div>


<div class="bx-filter-item" data-n="Any available()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any available()`

Whether a real pseudo-terminal can be opened here: Linux or macOS with python3 on the path.

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any unavailableReason()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any unavailableReason()`

Why a real pseudo-terminal cannot be opened here.

- **Returns** The reason, or an empty string when one can.


</div>


<div class="bx-filter-item" data-n="Any transport()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any transport()`

Which transport open() uses here with the default option.

- **Returns** "stream" on the JVM, "files" on MatchBox.


</div>


<div class="bx-filter-item" data-n="Any open( required string command, array args = [], struct options = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any open( required string command, array args = [], struct options = {} )`

Run a command in a new pseudo-terminal.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `command` | `string` | yes | &mdash; | The program to run, found on the PATH. |
| `args` | `array` | no | `[]` | Its arguments, an array of strings. |
| `options` | `struct` | no | `{}` | A struct: cols (default 80), rows (default 24), cwd (working folder), env (struct of extra variables),          transport ("auto", "stream" or "files"; auto streams on the JVM and uses files on MatchBox). |

- **Returns** A Pty.
- **@throws** PtyUnavailable When no pty can be opened here. The message says why.


</div>



</div>


</div>

