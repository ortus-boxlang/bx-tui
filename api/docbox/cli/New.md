---
title: "New"
summary: "`new` creates an app in a folder, one of three ways that exclude each other: 1."
tags: [api, docbox]
---

# New

`cli.New` &middot; Class

`new` creates an app in a folder, one of three ways that exclude each other:

1. a built-in template (`--template`): blank, counter, dashboard, todo or wizard (see Scaffolder)
2. a GitHub repository (`--repo=owner/repo`): its archive is downloaded and unpacked (no `git` program is needed)
3. a ForgeBox package (`--forgebox=<slug>`)

The last two are checked to hold a bx-tui app before anything is written (see Sources).

In a terminal, with no flag that says what to make, `new` asks two plain questions: the app name and the template. Any of
`--template`, `--repo`, `--forgebox` or `--yes` skips them. With no terminal to answer, it never guesses: it stops with exit
code 1 and says which flag to pass. It never overwrites a file without `--force`.

`--target` says what the project becomes (see Targets): `native` (the default) is a `Launcher.bx` that `bxtui build` compiles with
[MatchBox](https://matchbox.boxlang.io) (RUST). `module` is the same app as a BoxLang module (a `ModuleConfig.bx` and a `box.json`
of type boxlang-modules next to the `Launcher.bx`) that `bxtui build --target=module` zips for ForgeBox. The name of a module is
its mapping, so the name is checked and turned into lower case letters and digits (see ModuleApp).

Specs reach the network and the questions through the `_download` and `_forgeBox` options and the terminal options of
`Terminal`.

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

- **Returns** { exitCode, message }


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="String nextSteps( required string dir )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String nextSteps( required string dir )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `dir` | `string` | yes | &mdash; | The folder as typed. |

- **Returns** The lines that say what to do next.


</div>



</div>


</div>

