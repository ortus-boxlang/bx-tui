---
title: "Window"
summary: "The <bx:window> tag: the root box of a screen."
tags: [api, docbox]
---

# Window

`components.Window` &middot; Class

The <bx:window> tag: the root box of a screen. It runs its body to collect the child elements. Outside a view it
draws them into a Buffer and writes the screen as text, with the size from the width and height attributes, 40 by 10
when left out. Inside a view that an app renders it only adds its element to the view, and the app draws it.

  <bx:window title="Monitor" width="40" height="8">
    <bx:panel title="Hello" text="world" />
  </bx:window>

## Annotations

- `@AllowsBody` true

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

<div class="bx-filter-item" data-n="Any invoke( Any context, Any attributes, Any body, Any executionState )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any invoke( Any context, Any attributes, Any body, Any executionState )`

Run the tag.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `context` | `Any` | no | &mdash; | The component context. |
| `attributes` | `Any` | no | &mdash; | The tag attributes: title, width, height. |
| `body` | `Any` | no | &mdash; | The tag body. |
| `executionState` | `Any` | no | &mdash; | The execution state of this tag. |


</div>



</div>


</div>

