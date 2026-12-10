---
title: "Layout"
summary: "Splits a Rect into smaller Rects along one direction."
tags: [api, docbox]
---

# Layout

`core.Layout` &middot; Class

Splits a Rect into smaller Rects along one direction. This is the layout solver: it turns a list of
Constraint values into the exact position and size of each item, in whole cells.

The rules are fixed so that every runtime gives the same answer:

  1. The area is the Rect with the padding taken off. The gaps between items are taken off its length.
  2. fixed, percent and ratio are sized first. When they do not all fit, the later ones shrink first.
  3. min, max and fill share what is left, by weight (fill uses its weight, min and max use 1).
     min never goes below its size and max never goes above its size.
  4. A share is rounded down. The cells left over go one each to the earliest items that can still grow,
     so the sizes always add up to the space that was shared.
  5. Space nobody can use, such as a layout of only fixed items, is placed by the align option.

Example:

  rects = Layout::split(
      new Rect( 0, 0, 80, 24 ),
      "row",
      [ Constraint::fixed( 20 ), Constraint::fill(), Constraint::percent( 25 ) ],
      { gap : 1 }
  );
  // three Rects: 20, 39 and 19 cells wide, with one cell between them (78 cells are shared)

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

<div class="bx-filter-item" data-n="Any split( required Any rect, required string direction, required array constraints, struct options = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any split( required Any rect, required string direction, required array constraints, struct options = {} )`

Split a Rect into one Rect per constraint.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `rect` | `Any` | yes | &mdash; | The Rect to split. |
| `direction` | `string` | yes | &mdash; | "row" puts the items side by side and splits the width. "column" stacks them and splits the height. |
| `constraints` | `array` | yes | &mdash; | An array of Constraint, one per item. An empty array gives an empty array. |
| `options` | `struct` | no | `{}` | A struct. gap: cells between items, default 0. padding: a number or { top, right, bottom, left }              taken off the Rect first, default 0. align: "start", "center" or "end", where to put space nobody              can use, default "start". flex: false stops min, max and fill from growing, default true. |

- **Returns** An array of Rect in the order of the constraints. Each one lies inside the Rect and none overlap.
- **@throws** InvalidArgument When the direction or the align option is not one of the allowed words.


</div>


<div class="bx-filter-item" data-n="Any split( required Any rect, required string direction, required array constraints, struct options = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any split( required Any rect, required string direction, required array constraints, struct options = {} )`

Split a Rect into one Rect per constraint.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `rect` | `Any` | yes | &mdash; | The Rect to split. |
| `direction` | `string` | yes | &mdash; | "row" puts the items side by side and splits the width. "column" stacks them and splits the height. |
| `constraints` | `array` | yes | &mdash; | An array of Constraint, one per item. An empty array gives an empty array. |
| `options` | `struct` | no | `{}` | A struct. gap: cells between items, default 0. padding: a number or { top, right, bottom, left }              taken off the Rect first, default 0. align: "start", "center" or "end", where to put space nobody              can use, default "start". flex: false stops min, max and fill from growing, default true. |

- **Returns** An array of Rect in the order of the constraints. Each one lies inside the Rect and none overlap.
- **@throws** InvalidArgument When the direction or the align option is not one of the allowed words.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any shrinkLast( required array sizes, required array indexes, required numeric amount )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any shrinkLast( required array sizes, required array indexes, required numeric amount )`

Take cells away from the later items first.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `sizes` | `array` | yes | &mdash; | The current sizes. |
| `indexes` | `array` | yes | &mdash; | The positions in sizes that may shrink, in order. |
| `amount` | `numeric` | yes | &mdash; | How many cells to take away in total. |

- **Returns** The new sizes.


</div>


<div class="bx-filter-item" data-n="Any share( required array sizes, required array constraints, required array flexible, required numeric leftover )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any share( required array sizes, required array constraints, required array flexible, required numeric leftover )`

Share the leftover cells among the flexible items by weight. An item with a cap (max) stops growing at
the cap and the cells it cannot take go to the others.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `sizes` | `array` | yes | &mdash; | The current sizes. |
| `constraints` | `array` | yes | &mdash; | All the constraints. |
| `flexible` | `array` | yes | &mdash; | The positions of the min, max and fill items, in order. |
| `leftover` | `numeric` | yes | &mdash; | The cells to share. |

- **Returns** The new sizes.


</div>


<div class="bx-filter-item" data-n="Any weightOf( required Any constraint )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any weightOf( required Any constraint )`

How big a share a flexible constraint takes.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `constraint` | `Any` | yes | &mdash; | A min, max or fill Constraint. |

- **Returns** The weight of a fill, and 1 for min and max.


</div>


<div class="bx-filter-item" data-n="Any weightOf( required Any constraint )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any weightOf( required Any constraint )`

How big a share a flexible constraint takes.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `constraint` | `Any` | yes | &mdash; | A min, max or fill Constraint. |

- **Returns** The weight of a fill, and 1 for min and max.


</div>


<div class="bx-filter-item" data-n="Any shrinkLast( required array sizes, required array indexes, required numeric amount )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any shrinkLast( required array sizes, required array indexes, required numeric amount )`

Take cells away from the later items first.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `sizes` | `array` | yes | &mdash; | The current sizes. |
| `indexes` | `array` | yes | &mdash; | The positions in sizes that may shrink, in order. |
| `amount` | `numeric` | yes | &mdash; | How many cells to take away in total. |

- **Returns** The new sizes.


</div>


<div class="bx-filter-item" data-n="Any share( required array sizes, required array constraints, required array flexible, required numeric leftover )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any share( required array sizes, required array constraints, required array flexible, required numeric leftover )`

Share the leftover cells among the flexible items by weight. An item with a cap (max) stops growing at
the cap and the cells it cannot take go to the others.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `sizes` | `array` | yes | &mdash; | The current sizes. |
| `constraints` | `array` | yes | &mdash; | All the constraints. |
| `flexible` | `array` | yes | &mdash; | The positions of the min, max and fill items, in order. |
| `leftover` | `numeric` | yes | &mdash; | The cells to share. |

- **Returns** The new sizes.


</div>



</div>


</div>

