---
title: "Resources"
summary: "The files a native binary carries inside itself, read through the resource functions of MatchBox (resourceRead, resourceExists and resourceList)."
tags: [api, docbox]
---

# Resources

`mvc.Resources` &middot; Class

The files a native binary carries inside itself, read through the resource functions of MatchBox (resourceRead,
resourceExists and resourceList). This is the only class that calls them, so the rest of the module asks a
question and does not care where the answer comes from.

The JVM has no resource functions yet. There, available() is false and nothing here is called. A test, or a host
that serves resources in another way, passes its own object with the same methods (exists, read, names) to Assets.

  resources = new Resources();
  if ( resources.available() && resources.exists( "examples/bxtop/themes/night.json" ) ) {
      text = resources.read( "examples/bxtop/themes/night.json" );
  }

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `supported` | `boolean` | &mdash; | Whether this runtime has the resource functions, found out once. |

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

<div class="bx-filter-item" data-n="Any available()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any available()`

Whether this runtime has the resource functions. It calls one, never asks for the name of the runtime: a runtime
without the function throws, and getFunctionList() is not the same on every runtime.

- **Returns** True when resourceExists exists.


</div>


<div class="bx-filter-item" data-n="Any exists( required string path )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any exists( required string path )`

Whether a file or folder is among the resources.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `path` | `string` | yes | &mdash; | The resource path, such as examples/bxtop/themes. |

- **Returns** True when it exists, false when it does not or this runtime has no resources.


</div>


<div class="bx-filter-item" data-n="Any read( required string path )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any read( required string path )`

A resource as text.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `path` | `string` | yes | &mdash; | The resource path. |

- **Returns** The text, UTF-8.


</div>


<div class="bx-filter-item" data-n="Any names( required string path, string filter = &quot;*&quot; )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any names( required string path, string filter = "*" )`

The names of the files in a resource folder, sorted. It does not look in the folders below.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `path` | `string` | yes | &mdash; | The resource folder. |
| `filter` | `string` | no | `*` | A glob for the names, such as *.json. |

- **Returns** An array of file names, empty when the folder is not there or this runtime has no resources.


</div>



</div>


</div>

