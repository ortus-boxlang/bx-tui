---
title: "Programs"
summary: "Finds programs on the PATH and runs them."
tags: [api, docbox]
---

# Programs

`cli.support.Programs` &middot; Class

Finds programs on the PATH and runs them. The command line uses it to look for `matchbox` and to run it. The path to search can
be given (a spec passes a folder of fake programs), and the output of a run can be captured instead of shown.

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

<div class="bx-filter-item" data-n="String find( required string name, string path )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String find( required string name, string path )`

Finds a program on the PATH.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The program name, such as matchbox. On Windows `.exe`, `.cmd` and `.bat` are tried as well. |
| `path` | `string` | no | &mdash; | The PATH to search. Defaults to the PATH of this process. |

- **Returns** The absolute path of the program, or an empty string when it is not there.


</div>


<div class="bx-filter-item" data-n="Struct run( required array command, required string folder, boolean capture = false, struct environment = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct run( required array command, required string folder, boolean capture = false, struct environment = {} )`

Runs a program and waits for it.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `command` | `array` | yes | &mdash; | The program and its arguments, as an array. |
| `folder` | `string` | yes | &mdash; | The folder to run in. |
| `capture` | `boolean` | no | `false` | True collects the output in the result instead of showing it. False hands the terminal to the program. |
| `environment` | `struct` | no | `{}` | Extra environment variables, as a struct. |

- **Returns** A struct { exitCode, output }; output is empty unless capture is true.


</div>


<div class="bx-filter-item" data-n="Array boxlang()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array boxlang()`

The command that starts the BoxLang that is running now, so a child process uses the same runtime and the same modules.

- **Returns** An array: the java program, then the arguments up to the script name.
- **@throws** BxTui.NoRuntime When the BoxLang jar cannot be found.


</div>



</div>


</div>

