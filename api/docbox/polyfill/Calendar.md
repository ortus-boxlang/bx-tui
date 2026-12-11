---
title: "Calendar"
summary: "Date arithmetic without the runtime date functions, so every runtime gives the same answer."
tags: [api, docbox]
---

# Calendar

`polyfill.Calendar` &middot; Class

Date arithmetic without the runtime date functions, so every runtime gives the same answer. A date is a struct
{ year, month, day }. Dates are written "yyyy-mm-dd". The calendar is the Gregorian one.

Example:

  date = Calendar::parse( "2024-02-28" );
  Calendar::format( Calendar::addDays( date, 2 ) );   // "2024-03-01"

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

<div class="bx-filter-item" data-n="Any isLeap( required numeric year )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any isLeap( required numeric year )`

Whether a year is a leap year.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `year` | `numeric` | yes | &mdash; | The year. |

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any daysIn( required numeric year, required numeric month )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any daysIn( required numeric year, required numeric month )`

The number of days in a month.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `year` | `numeric` | yes | &mdash; | The year. |
| `month` | `numeric` | yes | &mdash; | The month, 1 to 12. |

- **Returns** 28 to 31.


</div>


<div class="bx-filter-item" data-n="Any weekday( required numeric year, required numeric month, required numeric day )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any weekday( required numeric year, required numeric month, required numeric day )`

The day of the week.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `year` | `numeric` | yes | &mdash; | The year. |
| `month` | `numeric` | yes | &mdash; | The month. |
| `day` | `numeric` | yes | &mdash; | The day. |

- **Returns** 0 for Sunday to 6 for Saturday.


</div>


<div class="bx-filter-item" data-n="Any make( required numeric year, required numeric month, required numeric day )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any make( required numeric year, required numeric month, required numeric day )`

Make a date.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `year` | `numeric` | yes | &mdash; | The year. |
| `month` | `numeric` | yes | &mdash; | The month. |
| `day` | `numeric` | yes | &mdash; | The day. |

- **Returns** A struct { year, month, day }.


</div>


<div class="bx-filter-item" data-n="Any parse( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any parse( required string text )`

Read "yyyy-mm-dd".

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |

- **Returns** A date struct, or null when the text is not a real date.


</div>


<div class="bx-filter-item" data-n="Any format( required Any date )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any format( required Any date )`

Write a date as "yyyy-mm-dd".

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `date` | `Any` | yes | &mdash; | The date struct. |

- **Returns** The text.


</div>


<div class="bx-filter-item" data-n="Any toDays( required Any date )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any toDays( required Any date )`

The count of days since 1970-01-01.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `date` | `Any` | yes | &mdash; | The date struct. |

- **Returns** A whole number, negative before 1970.


</div>


<div class="bx-filter-item" data-n="Any fromDays( required numeric days )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any fromDays( required numeric days )`

The date of a count of days since 1970-01-01.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `days` | `numeric` | yes | &mdash; | The count. |

- **Returns** A date struct.


</div>


<div class="bx-filter-item" data-n="Any addDays( required Any date, required numeric days )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any addDays( required Any date, required numeric days )`

Add days to a date.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `date` | `Any` | yes | &mdash; | The date struct. |
| `days` | `numeric` | yes | &mdash; | The days to add, may be negative. |

- **Returns** A new date struct.


</div>


<div class="bx-filter-item" data-n="Any addMonths( required Any date, required numeric months )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any addMonths( required Any date, required numeric months )`

Add months to a date. The day stays inside the new month (31 Jan plus one month is 28 or 29 Feb).

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `date` | `Any` | yes | &mdash; | The date struct. |
| `months` | `numeric` | yes | &mdash; | The months to add, may be negative. |

- **Returns** A new date struct.


</div>


<div class="bx-filter-item" data-n="Any compare( required Any a, required Any b )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any compare( required Any a, required Any b )`

Compare two dates.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `a` | `Any` | yes | &mdash; | The first date struct. |
| `b` | `Any` | yes | &mdash; | The second date struct. |

- **Returns** -1, 0 or 1.


</div>


<div class="bx-filter-item" data-n="Any monthName( required numeric month )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any monthName( required numeric month )`

The name of a month.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `month` | `numeric` | yes | &mdash; | The month, 1 to 12. |

- **Returns** The English name.


</div>


<div class="bx-filter-item" data-n="Any compare( required Any a, required Any b )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any compare( required Any a, required Any b )`

Compare two dates.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `a` | `Any` | yes | &mdash; | The first date struct. |
| `b` | `Any` | yes | &mdash; | The second date struct. |

- **Returns** -1, 0 or 1.


</div>


<div class="bx-filter-item" data-n="Any daysIn( required numeric year, required numeric month )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any daysIn( required numeric year, required numeric month )`

The number of days in a month.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `year` | `numeric` | yes | &mdash; | The year. |
| `month` | `numeric` | yes | &mdash; | The month, 1 to 12. |

- **Returns** 28 to 31.


</div>


<div class="bx-filter-item" data-n="Any weekday( required numeric year, required numeric month, required numeric day )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any weekday( required numeric year, required numeric month, required numeric day )`

The day of the week.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `year` | `numeric` | yes | &mdash; | The year. |
| `month` | `numeric` | yes | &mdash; | The month. |
| `day` | `numeric` | yes | &mdash; | The day. |

- **Returns** 0 for Sunday to 6 for Saturday.


</div>


<div class="bx-filter-item" data-n="Any fromDays( required numeric days )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any fromDays( required numeric days )`

The date of a count of days since 1970-01-01.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `days` | `numeric` | yes | &mdash; | The count. |

- **Returns** A date struct.


</div>


<div class="bx-filter-item" data-n="Any monthName( required numeric month )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any monthName( required numeric month )`

The name of a month.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `month` | `numeric` | yes | &mdash; | The month, 1 to 12. |

- **Returns** The English name.


</div>


<div class="bx-filter-item" data-n="Any make( required numeric year, required numeric month, required numeric day )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any make( required numeric year, required numeric month, required numeric day )`

Make a date.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `year` | `numeric` | yes | &mdash; | The year. |
| `month` | `numeric` | yes | &mdash; | The month. |
| `day` | `numeric` | yes | &mdash; | The day. |

- **Returns** A struct { year, month, day }.


</div>


<div class="bx-filter-item" data-n="Any isLeap( required numeric year )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any isLeap( required numeric year )`

Whether a year is a leap year.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `year` | `numeric` | yes | &mdash; | The year. |

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any format( required Any date )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any format( required Any date )`

Write a date as "yyyy-mm-dd".

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `date` | `Any` | yes | &mdash; | The date struct. |

- **Returns** The text.


</div>


<div class="bx-filter-item" data-n="Any addDays( required Any date, required numeric days )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any addDays( required Any date, required numeric days )`

Add days to a date.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `date` | `Any` | yes | &mdash; | The date struct. |
| `days` | `numeric` | yes | &mdash; | The days to add, may be negative. |

- **Returns** A new date struct.


</div>


<div class="bx-filter-item" data-n="Any parse( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any parse( required string text )`

Read "yyyy-mm-dd".

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |

- **Returns** A date struct, or null when the text is not a real date.


</div>


<div class="bx-filter-item" data-n="Any toDays( required Any date )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any toDays( required Any date )`

The count of days since 1970-01-01.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `date` | `Any` | yes | &mdash; | The date struct. |

- **Returns** A whole number, negative before 1970.


</div>


<div class="bx-filter-item" data-n="Any addMonths( required Any date, required numeric months )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any addMonths( required Any date, required numeric months )`

Add months to a date. The day stays inside the new month (31 Jan plus one month is 28 or 29 Feb).

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `date` | `Any` | yes | &mdash; | The date struct. |
| `months` | `numeric` | yes | &mdash; | The months to add, may be negative. |

- **Returns** A new date struct.


</div>



</div>


</div>

