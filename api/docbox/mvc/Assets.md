---
title: "Assets"
summary: "The small files an app reads at run time (its theme files today)."
tags: [api, docbox]
---

# Assets

`mvc.Assets` &middot; Class

The small files an app reads at run time (its theme files today). One question, where do they come from, has one
answer here:

  + the app folder, when it exists on disk. This is the JVM, a MatchBox script run from source, and a binary started
    in the source tree. Files can change while the app runs.
  + the resources of the binary otherwise. A native build packs them (matchbox --resources), so the binary needs no folder.

Paths are relative to the app folder, such as themes/night.json. A resource path is the same path under a prefix,
the dotted root of the app as a path (examples/bxtop).

  assets = new Assets( "/path/to/examples/bxtop", "examples/bxtop" );
  assets.names( "themes", "*.json" );   // [ "ember.json", "night.json" ]
  assets.read( "themes/night.json" );

Code that is not data (classes, views) is never read through here: classes are instantiated and views are included.

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `directory` | `string` | &mdash; | The app folder on disk. |
| `prefix` | `string` | &mdash; | The folder the same files have among the resources. |
| `resources` | `any` | &mdash; | The object that answers for the resources: exists( path ), read( path ), names( path, filter ). |
| `diskMode` | `boolean` | &mdash; | True when the app folder exists, so files are read from disk. |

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
<button type="button" class="bx-filter-chip" :class="{ 'bx-filter-chip-on': k==='private' }" @click="k='private'">Private</button>
</div>


<div x-show="(k==='all'||k==='constructor')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Constructor

<div class="bx-filter-item" data-n="Any init( required string directory, string prefix, any resources )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( required string directory, string prefix, any resources )`

Create the assets of an app.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `directory` | `string` | yes | &mdash; | The app folder. It does not have to exist: then the resources answer. |
| `prefix` | `string` | no | &mdash; | The resource folder of the app. Empty for resources at the top. |
| `resources` | `any` | no | &mdash; | An object with exists, read and names. Defaults to a Resources, which calls the resource functions. |

- **Returns** The assets.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any onDisk()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any onDisk()`

Whether the files are read from disk (the folder exists) and not from resources.

- **Returns** True for disk.


</div>


<div class="bx-filter-item" data-n="Any exists( required string path )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any exists( required string path )`

Whether a file or folder exists.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `path` | `string` | yes | &mdash; | The path relative to the app folder. |

- **Returns** True when it does.


</div>


<div class="bx-filter-item" data-n="Any read( required string path )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any read( required string path )`

A file as text.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `path` | `string` | yes | &mdash; | The path relative to the app folder. |

- **Returns** The text, UTF-8.


</div>


<div class="bx-filter-item" data-n="Any names( required string path, string filter = &quot;*&quot; )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any names( required string path, string filter = "*" )`

The names of the files in a folder, sorted. The folders below are not listed.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `path` | `string` | yes | &mdash; | The folder relative to the app folder. |
| `filter` | `string` | no | `*` | A glob for the names, such as *.json. |

- **Returns** An array of file names, empty when the folder is not there.


</div>


<div class="bx-filter-item" data-n="Any stamp( required string path )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any stamp( required string path )`

A value that changes when a file is saved. Resources never change while a program runs, so they have none.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `path` | `string` | yes | &mdash; | The path relative to the app folder. |

- **Returns** Text, empty for a resource or a file that is gone.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any onDiskPath( required string path )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any onDiskPath( required string path )`

The path of a file on disk.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `path` | `string` | yes | &mdash; | The path relative to the app folder. |


</div>


<div class="bx-filter-item" data-n="Any inResources( required string path )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any inResources( required string path )`

The path of a file among the resources.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `path` | `string` | yes | &mdash; | The path relative to the app folder. |


</div>



</div>


</div>

