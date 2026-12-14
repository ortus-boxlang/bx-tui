---
title: "Help"
summary: "Writes the help of the command line: the overview of every verb by group, and the page of one verb."
tags: [api, docbox]
---

# Help

`cli.support.Help` &middot; Class

Writes the help of the command line: the overview of every verb by group, and the page of one verb. Both are built from
what each verb says in `meta()`, so the help cannot disagree with the verbs.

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

<div class="bx-filter-item" data-n="String overview( required array definitions )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String overview( required array definitions )`

The overview of the command: its usage, every verb under its group and the global options.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `definitions` | `array` | yes | &mdash; | The definitions of every verb, in the order of BaseVerb::allDefinitions(). |

- **Returns** The text to print.


</div>


<div class="bx-filter-item" data-n="String command( required struct definition )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String command( required struct definition )`

The help page of one verb.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `definition` | `struct` | yes | &mdash; | What the verb says it is. |

- **Returns** The text to print.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="String padRight( required string text, required numeric width )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String padRight( required string text, required numeric width )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | What to show in a column. |
| `width` | `numeric` | yes | &mdash; | How wide the column is. |

- **Returns** The text padded or cut to the width.


</div>



</div>


</div>

