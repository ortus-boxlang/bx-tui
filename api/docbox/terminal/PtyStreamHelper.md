---
title: "PtyStreamHelper"
summary: "The source of the Python 3 program that StreamPty starts with ProcessBuilder."
tags: [api, docbox]
---

# PtyStreamHelper

`terminal.PtyStreamHelper` &middot; Class

The source of the Python 3 program that StreamPty starts with ProcessBuilder. It opens the pseudo-terminal like
PtyHelper does, but talks through its standard streams instead of a spool folder, so there is no polling delay:

  stdout   the bytes the child writes, as they come
  stderr   one line "pid N" when the child has started
  stdin    lines from StreamPty: "D" plus base64 text to write to the child, "R rows cols" to resize, "K n" to send signal n
  exit     the exit code of the helper is the exit code of the child, 128 plus the signal when it was killed

The arguments are columns, rows, working folder (or -) and the command with its arguments. When stdin reaches its end
(the owner closed it, or died) the helper kills the child and ends, so nothing is left behind.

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

