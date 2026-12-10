---
title: "Row"
summary: "The <bx:row> tag: places its children side by side."
tags: [api, docbox]
---

# Row

`components.Row` &middot; Class

The <bx:row> tag: places its children side by side. The gap attribute sets the cells between them. Each child can carry width, fill, min or max.

  <bx:row gap="1"><bx:panel title="A" width="10" /><bx:panel title="B" /></bx:row>

It adds its element to the closest container tag around it.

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
| `attributes` | `Any` | no | &mdash; | The tag attributes. |
| `body` | `Any` | no | &mdash; | The tag body. |
| `executionState` | `Any` | no | &mdash; | The execution state of this tag. |


</div>



</div>


</div>

