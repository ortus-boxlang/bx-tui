---
title: "PtyHelper"
summary: "The source of the helper program that opens a pseudo-terminal."
tags: [api, docbox]
---

# PtyHelper

`terminal.PtyHelper` &middot; Class

The source of the helper program that opens a pseudo-terminal. Neither BoxLang nor MatchBox can open a pty, so
HelperPty writes this Python 3 program to its spool folder and starts it detached. It uses only the standard library
(os, pty system calls, select, fcntl, termios).

The program takes: folder, columns, rows, working folder (or - for none) and the command with its arguments. It
runs the command as a session leader with the pty as its terminal, then relays bytes through numbered files in the
folder:

  out.NNNNNN  text the child wrote (UTF-8), written by the helper, read and deleted by HelperPty
  in.NNNNNN   one message from HelperPty: D plus text to write, R plus "rows cols" to resize, K plus a signal number
  pid         the child's process id
  exit        the exit code, written last. 128 plus the signal when the child was killed
  close       created by HelperPty to stop the helper, which kills the child
  alive       touched by HelperPty now and then. The helper stops after 120 seconds without a touch, so it never leaks
  env.json    optional struct of extra environment variables

Every file is written under a temporary name and renamed, so a reader never sees half a file.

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

<div class="bx-filter-item" data-n="Any source()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any source()`

The program text. It holds no double quote and no hash character, so it is safe in a BoxLang string.

- **Returns** The Python source.


</div>


<div class="bx-filter-item" data-n="Any source()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any source()`

The program text. It holds no double quote and no hash character, so it is safe in a BoxLang string.

- **Returns** The Python source.


</div>



</div>


</div>

