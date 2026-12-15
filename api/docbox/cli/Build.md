---
title: "Build"
summary: "`build` makes the project of a folder into the kind of thing `--target` names."
tags: [api, docbox]
---

# Build

`cli.Build` &middot; Class

`build` makes the project of a folder into the kind of thing `--target` names. Only `native` is ready: a native binary that
[MatchBox](https://matchbox.boxlang.io) (RUST) compiles from `Launcher.bx`. `--target=module` is accepted by the command line and
says that it arrives in a follow up (see Targets): its builder takes the place of `buildModule` next to `buildNative`.

The native build works on a copy of the project, so the folder of the person is never filled with generated files, and `bxtui run`
never finds a stale `baked/` folder next to the `Launcher.bx`. In the copy it

1. bakes the app (the views, layouts and components are compiled once, the theme files become resources and `baked/Baked.bx`
   names the classes, see Baker)
2. copies the module into a folder named `bxtui` (MatchBox names a module after its folder)
3. runs `matchbox --target native --module <staged module> --resources baked/resources --output <name> Launcher.bx` in the copy

The entry is the `Launcher.bx` class itself: a `.bxs` shim that instantiates it does not compile (MatchBox says "Can only
instantiate classes"). `bin/build-native.sh` is the same recipe for the examples of this repository.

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

<div class="bx-filter-item" data-n="Struct buildNative( required string folder )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct buildNative( required string folder )`

Builds a native binary from the Launcher.bx of a project with MatchBox.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `folder` | `string` | yes | &mdash; | The project folder. |

- **Returns** { exitCode, message }


</div>


<div class="bx-filter-item" data-n="Any copyProject( required string from, required string to )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any copyProject( required string from, required string to )`

Copies the files a build needs: the project without the folders it generates or does not ship (build, baked, tests,
testbox, and every folder that starts with a dot).

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `from` | `string` | yes | &mdash; | The project folder. |
| `to` | `string` | yes | &mdash; | The folder to write. |


</div>


<div class="bx-filter-item" data-n="String moduleFolder()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String moduleFolder()`

- **Returns** The folder of the module that is running: the parent of the cli folder


</div>



</div>


</div>

