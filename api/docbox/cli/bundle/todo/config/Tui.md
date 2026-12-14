---
title: "Tui"
summary: "The configuration of the todo example: settings, the theme, the keys and the palette labels."
tags: [api, docbox]
---

# Tui

`cli.bundle.todo.config.Tui` &middot; Class

The configuration of the todo example: settings, the theme, the keys and the palette labels. In the test
environment the tasks and the keys are saved in a folder under the temp folder, so a spec never touches your home.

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

<div class="bx-filter-item" data-n="Any configure()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any configure()`

Settings, theme, keymap, palette labels and environments.

- **Returns** A struct the app loader reads.


</div>


<div class="bx-filter-item" data-n="Any test( Any app )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any test( Any app )`

Overrides for the test environment: a folder in the temp folder and toasts that stay.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `app` | `Any` | no | &mdash; | The loaded app struct. |

- **Returns** Settings to merge.


</div>



</div>


</div>

