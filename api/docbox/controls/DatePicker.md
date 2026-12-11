---
title: "DatePicker"
summary: "A month calendar."
tags: [api, docbox]
---

# DatePicker

`controls.DatePicker` &middot; Class

A month calendar. Attributes: value ("yyyy-mm-dd", the chosen date), today (the date shown as today, the app sets it
so the screen is stable, default none), min and max (the first and last date that can be chosen), weekstart ("sun" or
"mon"). The cursor day shows in brackets "[15]" and the chosen day in parentheses "(15)".

Keys: left and right move a day, up and down a week, page up and page down a month, shift with them a year, home and end the
first and last day of the month, "t" goes to today, enter or space chooses the day. Mouse: press a day to choose it,
press "<" or ">" in the header for the previous or next month. Actions: "change" (the cursor date as text), "select"
(the chosen date as text). Theme tokens: selected, title, muted, primary, calendar.today, calendar.off.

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

<div class="bx-filter-item" data-n="Any name()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any name()`

The element type of this control.

- **Returns** "datepicker".


</div>


<div class="bx-filter-item" data-n="Any focusable( required Any element )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any focusable( required Any element )`

Whether Tab can move focus to this element.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |

- **Returns** True.


</div>


<div class="bx-filter-item" data-n="Any draw( required Any element, required Any area, required Any scene )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any draw( required Any element, required Any area, required Any scene )`

Draw the element.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `area` | `Any` | yes | &mdash; | The Rect it may draw in. |
| `scene` | `Any` | yes | &mdash; | The Scene. |


</div>


<div class="bx-filter-item" data-n="Any key( required Any element, required Any event, required struct state )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any key( required Any element, required Any event, required struct state )`

Handle a key press while the element has the focus.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `event` | `Any` | yes | &mdash; | The key Event. |
| `state` | `struct` | yes | &mdash; | The state struct of the element. |

- **Returns** An action struct, or null when the key is not used.


</div>


<div class="bx-filter-item" data-n="Any mouse( required Any element, required Any event, required Any area, required struct state )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any mouse( required Any element, required Any event, required Any area, required struct state )`

Handle a mouse event inside the element.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `event` | `Any` | yes | &mdash; | The mouse Event. |
| `area` | `Any` | yes | &mdash; | The Rect the element was drawn in. |
| `state` | `struct` | yes | &mdash; | The state struct of the element. |

- **Returns** An action struct, or null when the event is not used.


</div>


<div class="bx-filter-item" data-n="Any tick( required Any element, required struct state )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any tick( required Any element, required struct state )`

Advance time by one tick.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `state` | `struct` | yes | &mdash; | The state struct of the element. |


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any prepare( required Any element, required struct state )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any prepare( required Any element, required struct state )`

Fill in the state the first time.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `state` | `struct` | yes | &mdash; | The state struct. |


</div>


<div class="bx-filter-item" data-n="Any moveTo( required Any element, required struct state, required Any next )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any moveTo( required Any element, required struct state, required Any next )`

Move the cursor, inside min and max.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `state` | `struct` | yes | &mdash; | The state struct. |
| `next` | `Any` | yes | &mdash; | The date to go to. |

- **Returns** The "change" action, or null when the cursor did not move.


</div>


<div class="bx-filter-item" data-n="Any choose( required Any element, required struct state, required Any date )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any choose( required Any element, required struct state, required Any date )`

Choose a day, when it is allowed.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `state` | `struct` | yes | &mdash; | The state struct. |
| `date` | `Any` | yes | &mdash; | The date. |

- **Returns** The "select" action, or null for a day outside min and max.


</div>


<div class="bx-filter-item" data-n="Any outside( required Any date, Any low, Any high )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any outside( required Any date, Any low, Any high )`

Whether a date is before min or after max.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `date` | `Any` | yes | &mdash; | The date. |
| `low` | `Any` | no | &mdash; | The min date or null. |
| `high` | `Any` | no | &mdash; | The max date or null. |

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any limit( required Any element, required string key )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any limit( required Any element, required string key )`

A date attribute as a date struct.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `key` | `string` | yes | &mdash; | The attribute: "min" or "max". |

- **Returns** A date struct or null.


</div>


<div class="bx-filter-item" data-n="Any todayOf( required Any element )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any todayOf( required Any element )`

The today attribute as a date struct.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |

- **Returns** A date struct or null.


</div>


<div class="bx-filter-item" data-n="Any firstColumn( required Any element, required Any date )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any firstColumn( required Any element, required Any date )`

The column of the first day of the month, 0 to 6.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `date` | `Any` | yes | &mdash; | Any date in the month. |

- **Returns** The column.


</div>


<div class="bx-filter-item" data-n="Any weekdays( required Any element )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any weekdays( required Any element )`

The weekday headings in the order of the week start.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |

- **Returns** An array of 7 two letter names.


</div>



</div>


</div>

