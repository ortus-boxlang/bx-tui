---
title: "Targets"
summary: "The targets of `bxtui new` and `bxtui build`: what kind of thing a project becomes."
tags: [api, docbox]
---

# Targets

`cli.Targets` &middot; Class

The targets of `bxtui new` and `bxtui build`: what kind of thing a project becomes.

- `native`: a program that [MatchBox](https://matchbox.boxlang.io) (RUST) compiles from `Launcher.bx`, with no BoxLang and no app folder at run time
- `module`: a BoxLang module that carries the app: the same `Launcher.bx` and app folders, plus a `ModuleConfig.bx` whose
  `main( args )` calls the Launcher, so `boxlang module:<name>` runs it (see ModuleApp)

This class is the one place that knows which targets exist and which of them are ready, so the verbs, the help text and the
specs ask it. A target has one generator for `new` (see Scaffolder) and one builder for `build` (see Build).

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

<div class="bx-filter-item" data-n="Array names()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array names()`

- **Returns** The names of the targets, in the order they are offered


</div>


<div class="bx-filter-item" data-n="String defaultName()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String defaultName()`

- **Returns** The target that is used when `--target` is not given


</div>


<div class="bx-filter-item" data-n="Boolean has( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Boolean has( required string name )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | A target name. |

- **Returns** Whether it is a target.


</div>


<div class="bx-filter-item" data-n="Boolean isReady( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Boolean isReady( required string name )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | A target name. |

- **Returns** Whether the command line can make it yet.


</div>


<div class="bx-filter-item" data-n="String problem( string value )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String problem( string value )`

Checks the value of `--target` for a verb.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `value` | `string` | no | &mdash; | What was typed, or an empty string when the flag was not given. |

- **Returns** An empty string when the target is fine, else the sentence that tells the person what is wrong.


</div>


<div class="bx-filter-item" data-n="String pick( string value )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String pick( string value )`

The target of a verb: the flag, or the default.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `value` | `string` | no | &mdash; | What was typed, or an empty string. |

- **Returns** The target name.


</div>



</div>


</div>

