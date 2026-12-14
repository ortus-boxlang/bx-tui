---
title: "AgentsFile"
summary: "Writes and refreshes the instruction files that AI coding agents read (`AGENTS.md`, `CLAUDE.md`, `.cursorrules`) at the root of a project, for `bxtui agents sync`."
tags: [api, docbox]
---

# AgentsFile

`cli.support.AgentsFile` &middot; Class

Writes and refreshes the instruction files that AI coding agents read (`AGENTS.md`, `CLAUDE.md`, `.cursorrules`) at the root of a
project, for `bxtui agents sync`. The text is a short guide to this app and to the conventions of bx-tui, made from what the
project really has (its handlers and actions, its views, its themes).

The generated text sits between two markers:

  <!-- bxtui:agents:start -->
  ...
  <!-- bxtui:agents:end -->

so a later sync replaces only that block and keeps what a person wrote above or below it. A file that exists without the
markers is left alone and reported as skipped.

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

<div class="bx-filter-item" data-n="Array resolveTargets( required any raw )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array resolveTargets( required any raw )`

Turns the value of `--agents` into a list of target names.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `raw` | `any` | yes | &mdash; | The text typed, such as agents,claude. Empty means agents only. |

- **Returns** An array of target names.
- **@throws** BxTui.UnknownAgentTarget When a name is not one of agents, claude and cursor.


</div>


<div class="bx-filter-item" data-n="Struct sync( required string folder, required array targets )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct sync( required string folder, required array targets )`

Creates or refreshes the files.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `folder` | `string` | yes | &mdash; | The project folder. |
| `targets` | `array` | yes | &mdash; | Target names from resolveTargets(). |

- **Returns** A struct { created, updated, skipped, unchanged } of file names relative to the folder.


</div>


<div class="bx-filter-item" data-n="String render( required string folder )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String render( required string folder )`

Makes the text between the markers, from the project.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `folder` | `string` | yes | &mdash; | The project folder. |

- **Returns** The text, ending in a new line.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Array classNames( required string folder )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array classNames( required string folder )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `folder` | `string` | yes | &mdash; | A folder. |

- **Returns** The names of the .bx files in it, without the extension, sorted.


</div>


<div class="bx-filter-item" data-n="Array templateNames( required string folder, string filter = &quot;*.bxm&quot; )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array templateNames( required string folder, string filter = "*.bxm" )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `folder` | `string` | yes | &mdash; | A folder. |
| `filter` | `string` | no | `*.bxm` | The file pattern. |

- **Returns** The names of the matching files without the extension, sorted.


</div>



</div>


</div>

