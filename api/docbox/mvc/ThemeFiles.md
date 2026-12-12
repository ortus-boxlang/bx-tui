---
title: "ThemeFiles"
summary: "The theme files of an app: the *.json files in its themes/ folder."
tags: [api, docbox]
---

# ThemeFiles

`mvc.ThemeFiles` &middot; Class

The theme files of an app: the *.json files in its themes/ folder. It registers them in a Themes registry and tells the
Reloader which files exist and when each was saved, so a theme can change while the app runs.

The files come from Assets: the folder on disk, or the resources of a native binary, which never change.

  files = new ThemeFiles( themes, new Assets( "/path/to/app" ) );
  files.loadAll();          // register every file
  files.files();            // themes/ember.json, themes/night.json

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `themes` | `any` | &mdash; | The Themes registry to fill. |
| `assets` | `any` | &mdash; | Where the files are read from. |
| `folder` | `string` | &mdash; | The folder, relative to the app folder. |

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
<button type="button" class="bx-filter-chip" :class="{ 'bx-filter-chip-on': k==='constructor' }" @click="k='constructor'">Constructor</button>
<button type="button" class="bx-filter-chip" :class="{ 'bx-filter-chip-on': k==='public' }" @click="k='public'">Public</button>
</div>


<div x-show="(k==='all'||k==='constructor')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Constructor

<div class="bx-filter-item" data-n="Any init( required Any themes, required Any assets, string folder = &quot;themes&quot; )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( required Any themes, required Any assets, string folder = "themes" )`

Create the theme files.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `themes` | `Any` | yes | &mdash; | The Themes registry. |
| `assets` | `Any` | yes | &mdash; | The Assets of the app. |
| `folder` | `string` | no | `themes` | The themes folder, relative to the app folder. It does not have to exist. |

- **Returns** The theme files.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any files()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any files()`

The theme files that exist now, sorted.

- **Returns** An array of paths relative to the app folder, empty when the folder is missing.


</div>


<div class="bx-filter-item" data-n="Any stampOf( required string file )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any stampOf( required string file )`

A value that changes when a file is saved: its modified time and size.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `file` | `string` | yes | &mdash; | The path from files(). |

- **Returns** Text, empty when the file is gone or is a resource.


</div>


<div class="bx-filter-item" data-n="Any loadAll()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any loadAll()`

Register every theme file. A file that is not valid is skipped and its problem is collected.

- **Returns** A struct { names, problems }.


</div>


<div class="bx-filter-item" data-n="Any reload( required string file )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any reload( required string file )`

Register one file again.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `file` | `string` | yes | &mdash; | The path from files(). |

- **Returns** The theme name.


</div>



</div>


</div>

