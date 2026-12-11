---
title: "Tour"
summary: "Reads a tour: the text file that says what to do in an example so it can be recorded."
tags: [api, docbox]
---

# Tour

`terminal.Tour` &middot; Class

Reads a tour: the text file that says what to do in an example so it can be recorded. A tour has one step on each line,
and a line that starts with a hash sign is a comment.

  title Counter
  size 100 30
  pace 450
  wait 800
  key up up up
  type count up
  press 22 19
  set toast 3000
  action dashboard.start
  live on 400

| Line | Does |
| --- | --- |
| `title TEXT` | The title in the header of the cast |
| `size COLS ROWS` | The size of the screen, 100 by 30 by default |
| `pace MS` | The pause after each key, 450 by default |
| `gap MS` | The time between the letters of `type`, 90 by default |
| `live on [MS]` or `live off` | On marks the view as changed every MS milliseconds (100 by default), for views that read more on every frame, such as terminal panes |
| `wait MS` | Lets the time of the app (timers, toasts) move on without a key |
| `key NAME ...` | One or more keys, each followed by the pace: `up`, `enter`, `ctrl+p`, `escape`, `f2`, a letter |
| `type TEXT` | One key for each letter of the rest of the line, then the pace |
| `press X Y` | A left mouse press at a column and a row, counted from 0 |
| `set NAME VALUE` | A setting of the app, for example `set toast 3500`; a number or true or false is converted |
| `action NAME` | Runs an action of the app |

`pace`, `gap` and `live` are steps too, so a tour can change them half way. Settings and actions go first, before the first key. TourPlayer plays the steps.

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

<div class="bx-filter-item" data-n="Any parse( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any parse( required string text )`

Parses the text of a tour.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |

- **Returns** A struct { title, cols, rows, pace, gap, live, steps } where a step is a struct with an op ( wait, key, type, press, set, action, live, pace, gap ) and its values.


</div>


<div class="bx-filter-item" data-n="Any load( required string path )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any load( required string path )`

Reads a tour from a file.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `path` | `string` | yes | &mdash; | The path of the file. |

- **Returns** The tour, as parse() gives it.


</div>


<div class="bx-filter-item" data-n="Any load( required string path )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any load( required string path )`

Reads a tour from a file.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `path` | `string` | yes | &mdash; | The path of the file. |

- **Returns** The tour, as parse() gives it.


</div>


<div class="bx-filter-item" data-n="Any parse( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any parse( required string text )`

Parses the text of a tour.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |

- **Returns** A struct { title, cols, rows, pace, gap, live, steps } where a step is a struct with an op ( wait, key, type, press, set, action, live, pace, gap ) and its values.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any need( required boolean condition, required numeric line, required string message )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any need( required boolean condition, required numeric line, required string message )`

Throws when a condition is false.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `condition` | `boolean` | yes | &mdash; | What must be true. |
| `line` | `numeric` | yes | &mdash; | The line number, for the message. |
| `message` | `string` | yes | &mdash; | What is wrong. |


</div>


<div class="bx-filter-item" data-n="Any need( required boolean condition, required numeric line, required string message )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any need( required boolean condition, required numeric line, required string message )`

Throws when a condition is false.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `condition` | `boolean` | yes | &mdash; | What must be true. |
| `line` | `numeric` | yes | &mdash; | The line number, for the message. |
| `message` | `string` | yes | &mdash; | What is wrong. |


</div>



</div>


</div>

