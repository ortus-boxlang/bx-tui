---
title: "Renderer"
summary: "Draws an element tree into a Buffer, once, with no input."
tags: [api, docbox]
---

# Renderer

`core.Renderer` &middot; Class

Draws an element tree into a Buffer, once, with no input. It gives every element an id, builds a Scene with the
standard controls and the default theme, and lets the control of each element draw itself. For a tree you also want
to click and type into, use Interaction, which does the same and keeps the state.

Layout hints on any element inside a row, window or panel (attributes):

  width / height   a fixed size along the split direction (width in a row, height in a column)
  fill             a share of the leftover space, weighted. This is the default, with weight 1
  min / max        at least or at most this many cells

What each element draws is up to its control, listed by Controls::catalog() and described in the element reference.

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

<div class="bx-filter-item" data-n="Any render( required Any element, required Any area, required Any frame, any theme )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any render( required Any element, required Any area, required Any frame, any theme )`

Draw an element and everything under it.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element to draw. |
| `area` | `Any` | yes | &mdash; | The Rect it may draw in. |
| `frame` | `Any` | yes | &mdash; | The Buffer to draw into. |
| `theme` | `any` | no | &mdash; | The Theme. The default theme when left out. |


</div>


<div class="bx-filter-item" data-n="Any render( required Any element, required Any area, required Any frame, any theme )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any render( required Any element, required Any area, required Any frame, any theme )`

Draw an element and everything under it.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element to draw. |
| `area` | `Any` | yes | &mdash; | The Rect it may draw in. |
| `frame` | `Any` | yes | &mdash; | The Buffer to draw into. |
| `theme` | `any` | no | &mdash; | The Theme. The default theme when left out. |


</div>



</div>


</div>

