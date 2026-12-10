---
title: "Constraint"
summary: "How much of a line of cells one item asks for."
tags: [api, docbox]
---

# Constraint

`core.Constraint` &middot; Class

How much of a line of cells one item asks for. Constraints are the input of Layout.split().

A Constraint is immutable and is made with one of the static builders:

  Constraint::fixed( 20 )     exactly 20 cells
  Constraint::percent( 25 )   25 percent of the space left after the gaps
  Constraint::ratio( 1, 3 )   one third of the space left after the gaps
  Constraint::min( 10 )       at least 10 cells, and takes a share of the leftover space
  Constraint::max( 30 )       at most 30 cells, and takes a share of the leftover space
  Constraint::fill( 2 )       takes a share of the leftover space, weighted by 2

fixed, percent and ratio are sized first. min, max and fill are flexible: they share what is left.

Example:

  Layout::split( screen, "row", [ Constraint::fixed( 10 ), Constraint::fill() ] );

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `kind` | `string` | &mdash; | What kind of constraint this is: "fixed", "percent", "ratio", "min", "max" or "fill". |
| `value` | `numeric` | &mdash; | The size for fixed, min and max, the percentage for percent, the numerator for ratio, the weight for fill. |
| `divisor` | `numeric` | &mdash; | The denominator for ratio. 1 for every other kind. |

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

<div class="bx-filter-item" data-n="Any init( required string kind, required numeric value, numeric divisor = 1 )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( required string kind, required numeric value, numeric divisor = 1 )`

Create a Constraint. Use the static builders (fixed, percent, ratio, min, max, fill) instead of calling this.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `kind` | `string` | yes | &mdash; | One of "fixed", "percent", "ratio", "min", "max" or "fill". |
| `value` | `numeric` | yes | &mdash; | The number that goes with the kind. |
| `divisor` | `numeric` | no | `1` | The denominator, only used by ratio. |

- **Returns** The new Constraint.
- **@throws** InvalidArgument When the kind is unknown, a size is negative or the divisor is not above 0.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any kind()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any kind()`

The kind of constraint.

- **Returns** "fixed", "percent", "ratio", "min", "max" or "fill".


</div>


<div class="bx-filter-item" data-n="Any value()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any value()`

The number that goes with the kind.

- **Returns** The size, percentage, numerator or weight.


</div>


<div class="bx-filter-item" data-n="Any divisor()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any divisor()`

The denominator of a ratio.

- **Returns** The divisor, 1 for every kind except ratio.


</div>


<div class="bx-filter-item" data-n="Any isRigid()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any isRigid()`

Whether this constraint is sized before the leftover space is shared.

- **Returns** True for fixed, percent and ratio. False for min, max and fill.


</div>


<div class="bx-filter-item" data-n="Any equals( required Any other )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any equals( required Any other )`

Whether another Constraint is the same kind with the same numbers.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `other` | `Any` | yes | &mdash; | The Constraint to compare with. |

- **Returns** True when kind, value and divisor all match.


</div>


<div class="bx-filter-item" data-n="Any toString()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any toString()`

A short readable form such as fixed(20) or ratio(1/3).

- **Returns** The text.


</div>


<div class="bx-filter-item" data-n="Any fixed( required numeric size )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any fixed( required numeric size )`

Exactly this many cells.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `size` | `numeric` | yes | &mdash; | The number of cells, 0 or more. |

- **Returns** A fixed Constraint.


</div>


<div class="bx-filter-item" data-n="Any percent( required numeric percent )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any percent( required numeric percent )`

A percentage of the space left after the gaps are taken out.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `percent` | `numeric` | yes | &mdash; | The percentage, 0 or more. Rounded down to whole cells. |

- **Returns** A percent Constraint.


</div>


<div class="bx-filter-item" data-n="Any ratio( required numeric numerator, required numeric denominator )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any ratio( required numeric numerator, required numeric denominator )`

A fraction of the space left after the gaps are taken out.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `numerator` | `numeric` | yes | &mdash; | The top of the fraction, 0 or more. |
| `denominator` | `numeric` | yes | &mdash; | The bottom of the fraction, above 0. |

- **Returns** A ratio Constraint.


</div>


<div class="bx-filter-item" data-n="Any min( required numeric size )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any min( required numeric size )`

At least this many cells. It also takes a share of the leftover space, with a weight of 1.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `size` | `numeric` | yes | &mdash; | The smallest number of cells, 0 or more. |

- **Returns** A min Constraint.


</div>


<div class="bx-filter-item" data-n="Any max( required numeric size )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any max( required numeric size )`

At most this many cells. It takes a share of the leftover space, with a weight of 1, up to this size.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `size` | `numeric` | yes | &mdash; | The largest number of cells, 0 or more. |

- **Returns** A max Constraint.


</div>


<div class="bx-filter-item" data-n="Any fill( numeric weight = 1 )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any fill( numeric weight = 1 )`

A share of the leftover space, weighted. Two fills of weight 1 and 2 split it one third and two thirds.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `weight` | `numeric` | no | `1` | How big a share, above 0. Defaults to 1. |

- **Returns** A fill Constraint.


</div>


<div class="bx-filter-item" data-n="Any percent( required numeric percent )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any percent( required numeric percent )`

A percentage of the space left after the gaps are taken out.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `percent` | `numeric` | yes | &mdash; | The percentage, 0 or more. Rounded down to whole cells. |

- **Returns** A percent Constraint.


</div>


<div class="bx-filter-item" data-n="Any min( required numeric size )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any min( required numeric size )`

At least this many cells. It also takes a share of the leftover space, with a weight of 1.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `size` | `numeric` | yes | &mdash; | The smallest number of cells, 0 or more. |

- **Returns** A min Constraint.


</div>


<div class="bx-filter-item" data-n="Any max( required numeric size )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any max( required numeric size )`

At most this many cells. It takes a share of the leftover space, with a weight of 1, up to this size.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `size` | `numeric` | yes | &mdash; | The largest number of cells, 0 or more. |

- **Returns** A max Constraint.


</div>


<div class="bx-filter-item" data-n="Any fill( numeric weight = 1 )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any fill( numeric weight = 1 )`

A share of the leftover space, weighted. Two fills of weight 1 and 2 split it one third and two thirds.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `weight` | `numeric` | no | `1` | How big a share, above 0. Defaults to 1. |

- **Returns** A fill Constraint.


</div>


<div class="bx-filter-item" data-n="Any fixed( required numeric size )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any fixed( required numeric size )`

Exactly this many cells.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `size` | `numeric` | yes | &mdash; | The number of cells, 0 or more. |

- **Returns** A fixed Constraint.


</div>


<div class="bx-filter-item" data-n="Any ratio( required numeric numerator, required numeric denominator )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any ratio( required numeric numerator, required numeric denominator )`

A fraction of the space left after the gaps are taken out.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `numerator` | `numeric` | yes | &mdash; | The top of the fraction, 0 or more. |
| `denominator` | `numeric` | yes | &mdash; | The bottom of the fraction, above 0. |

- **Returns** A ratio Constraint.


</div>



</div>


</div>

