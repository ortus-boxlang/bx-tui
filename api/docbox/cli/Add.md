---
title: "Add"
summary: "`add` writes one new file into the app of a project, with the conventions of the module, so you start from code that works: | Kind | File | What it is | | --- | --- | --- | | `model` | `models/Name.bx` | A class that extends `bxModules.bxtui.mvc.Model` and calls `super.init()`."
tags: [api, docbox]
---

# Add

`cli.Add` &middot; Class

`add` writes one new file into the app of a project, with the conventions of the module, so you start from code that works:

| Kind | File | What it is |
| --- | --- | --- |
| `model` | `models/Name.bx` | A class that extends `bxModules.bxtui.mvc.Model` and calls `super.init()`. Read it in a view as `models.name`. |
| `handler` | `handlers/Name.bx` | A class whose public methods take the context. Each is an action `name.method`. |
| `view` | `views/name.bxm` | A template; `main` is the one the app starts with. |
| `layout` | `layouts/name.bxm` | A frame around a view, with a `<bx:slot />`. Name it in `config/Tui.bx` (`layout` setting). |
| `component` | `components/name.bxm` | A template that views use with `<bx:use component="name">`; it reads its attributes as `properties`. |
| `theme` | `themes/name.json` | A theme file that extends `default`. Name it in `config/Tui.bx` or switch to it by its name. |

A file that exists is never replaced unless you give `--force`. The command writes no semicolons and no config: it prints the
line to add to `config/Tui.bx` when a new action or theme needs one.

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

- **Returns** { exitCode, message, file }


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Struct render( required string kind, required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct render( required string kind, required string name )`

Makes the text of a file.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `kind` | `string` | yes | &mdash; | One of the kinds. |
| `name` | `string` | yes | &mdash; | The name that was typed. |

- **Returns** A struct { path, text, hint } with the path inside the app folder.


</div>



</div>


</div>

