---
title: "Doctor"
summary: "`doctor` checks the environment the command line and the apps need, and says how to fix what is missing."
tags: [api, docbox]
---

# Doctor

`cli.Doctor` &middot; Class

`doctor` checks the environment the command line and the apps need, and says how to fix what is missing. It changes nothing.

- BoxLang: the module declares 1.20 as the oldest version it supports
- the module: the classes load and the memory engine starts
- MatchBox: `matchbox` on the PATH, which `build` needs to make a native binary (a warning, because running apps does not need it)
- the `.bvmrc` of the folder, when there is one: the MatchBox version it pins, and what `build` will do about it (see VersionPin)
- the terminal: whether there is one, its size, and 24 bit color (COLORTERM)

A check is `ok`, `warn` or `fail`. Only a `fail` makes the exit code 2.

## Annotations

- `@extends` BaseVerb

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

<div class="bx-filter-item" data-n="Struct meta()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct meta()`

What this verb is: read by the dispatcher, the help, the completions and the reference page.


</div>


<div class="bx-filter-item" data-n="Any handle()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any handle()`

- **Returns** { exitCode, message, checks }


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Void checkBoxLang( required array checks )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Void checkBoxLang( required array checks )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `checks` | `array` | yes | &mdash; | The checks to add to. |


</div>


<div class="bx-filter-item" data-n="Void checkModule( required array checks )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Void checkModule( required array checks )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `checks` | `array` | yes | &mdash; | The checks to add to. |


</div>


<div class="bx-filter-item" data-n="Void checkMatchBox( required array checks )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Void checkMatchBox( required array checks )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `checks` | `array` | yes | &mdash; | The checks to add to. |


</div>


<div class="bx-filter-item" data-n="Void checkVersionPin( required array checks )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Void checkVersionPin( required array checks )`

Reads the `.bvmrc` of the folder the command was typed in. A folder without one adds no check: a project is not required.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `checks` | `array` | yes | &mdash; | The checks to add to. |


</div>


<div class="bx-filter-item" data-n="Void checkTerminal( required array checks )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Void checkTerminal( required array checks )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `checks` | `array` | yes | &mdash; | The checks to add to. |


</div>


<div class="bx-filter-item" data-n="String render( required array checks )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String render( required array checks )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `checks` | `array` | yes | &mdash; | The checks. |

- **Returns** The text form.


</div>


<div class="bx-filter-item" data-n="Numeric compareVersions( required string a, required string b )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Numeric compareVersions( required string a, required string b )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `a` | `string` | yes | &mdash; | A version such as 1.19.0. |
| `b` | `string` | yes | &mdash; | A version such as 1.20.0. |

- **Returns** -1, 0 or 1.


</div>



</div>


</div>

