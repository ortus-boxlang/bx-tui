---
title: "Todo"
summary: "The actions of the todo example: a form in a window to add tasks, a list that is checked off, a confirm prompt before a delete, and save and load."
tags: [api, docbox]
---

# Todo

`cli.bundle.todo.handlers.Todo` &middot; Class

The actions of the todo example: a form in a window to add tasks, a list that is checked off, a confirm prompt before
a delete, and save and load.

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

<div class="bx-filter-item" data-n="Any cursor( Any context )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any cursor( Any context )`

Remembers which task the list cursor is on. The list answers with the id of the task.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `context` | `Any` | no | &mdash; | The call context. |


</div>


<div class="bx-filter-item" data-n="Any toggle( Any context )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any toggle( Any context )`

Checks or unchecks the task under the cursor. The list answers an activate with enter or a double press.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `context` | `Any` | no | &mdash; | The call context. |


</div>


<div class="bx-filter-item" data-n="Any hide( Any context )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any hide( Any context )`

Hides or shows the finished tasks.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `context` | `Any` | no | &mdash; | The call context. |


</div>


<div class="bx-filter-item" data-n="Any add( Any context )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any add( Any context )`

Opens a window with a form: a title, a priority and a submit button. The form checks the title before it submits.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `context` | `Any` | no | &mdash; | The call context. |


</div>


<div class="bx-filter-item" data-n="Any create( Any context )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any create( Any context )`

Adds the task of the form and closes the window.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `context` | `Any` | no | &mdash; | The call context. |


</div>


<div class="bx-filter-item" data-n="Any remove( Any context )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any remove( Any context )`

Asks before it deletes the task under the cursor.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `context` | `Any` | no | &mdash; | The call context. |


</div>


<div class="bx-filter-item" data-n="Any save( Any context )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any save( Any context )`

Saves the tasks and the app keys and theme in the folder of the settings, or the config folder of the app.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `context` | `Any` | no | &mdash; | The call context. |


</div>


<div class="bx-filter-item" data-n="Any load( Any context )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any load( Any context )`

Loads what save wrote. Nothing changes when there is no file.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `context` | `Any` | no | &mdash; | The call context. |


</div>



</div>


</div>

