---
title: "Build"
summary: "`build` makes a native binary of an app with MatchBox (https://matchbox.boxlang.io): it bakes the app (the views, layouts and components are compiled once, the theme files become resources and `Baked.bx` names the classes, see Baker), copies the module into a folder named `bxtui` (MatchBox names a module after its folder) and runs matchbox --target native --module <staged module> --resources app/baked/resources --output <name> run-native.bxs in the project folder."
tags: [api, docbox]
---

# Build

`cli.Build` &middot; Class

`build` makes a native binary of an app with MatchBox (https://matchbox.boxlang.io): it bakes the app (the views, layouts and
components are compiled once, the theme files become resources and `Baked.bx` names the classes, see Baker), copies the module
into a folder named `bxtui` (MatchBox names a module after its folder) and runs

  matchbox --target native --module <staged module> --resources app/baked/resources --output <name> run-native.bxs

in the project folder. It is the same recipe as `bin/build-native.sh` of the repository, for a project made by `new`: the app
is in an `app` folder next to `run-native.bxs`, the entry of the binary. Only the native target exists. The JVM folder, module
and jar targets are not part of the command yet, so there is no option for them.

Without `matchbox` on the PATH the command stops with exit code 2 and says where to get it.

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

<div class="bx-filter-item" data-n="String moduleFolder()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String moduleFolder()`

- **Returns** The folder of the module that is running: the parent of the cli folder


</div>



</div>


</div>

