---
title: "ForgeBoxClient"
summary: "A small client of ForgeBox (https://www.forgebox.io), the package registry of CommandBox, for `bxtui new --forgebox=<slug>`."
tags: [api, docbox]
---

# ForgeBoxClient

`cli.support.ForgeBoxClient` &middot; Class

A small client of ForgeBox (https://www.forgebox.io), the package registry of CommandBox, for `bxtui new --forgebox=<slug>`.
It reads the public REST API with `bx:http`, so no `box` program is needed.

The two calls can be replaced for a spec, so no test touches the network: `setEntryCaller( function( slug ) ->
{ status, body } )` and `setDownloadCaller( function( url, destPath ) -> { status } )`. A fake download writes its own file
to `destPath`, as the real one does.

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `entryCaller` | `any` | &mdash; | A function that replaces the lookup of an entry. |
| `downloadCaller` | `any` | &mdash; | A function that replaces the download of an archive. |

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

<div class="bx-filter-item" data-n="Void setEntryCaller( required any caller )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Void setEntryCaller( required any caller )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `caller` | `any` | yes | &mdash; | function( slug ) that gives { status, body } instead of calling ForgeBox. |


</div>


<div class="bx-filter-item" data-n="Void setDownloadCaller( required any caller )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Void setDownloadCaller( required any caller )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `caller` | `any` | yes | &mdash; | function( url, destPath ) that writes the archive to destPath and gives { status } instead of downloading. |


</div>


<div class="bx-filter-item" data-n="Struct getEntry( required string slug )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct getEntry( required string slug )`

Looks up a package by its slug.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `slug` | `string` | yes | &mdash; | The slug, such as bx-tui-counter. |

- **Returns** The data of the entry (the `data` of the API answer).
- **@throws** BxTui.PackageNotFound When ForgeBox has no such package.


</div>


<div class="bx-filter-item" data-n="String resolveDownloadUrl( required struct entry )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String resolveDownloadUrl( required struct entry )`

The address of the archive of the latest version of an entry.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `entry` | `struct` | yes | &mdash; | The data of an entry, from getEntry(). |

- **Returns** The address of the zip.
- **@throws** BxTui.ForgeBoxFailed When the entry has no archive address.


</div>


<div class="bx-filter-item" data-n="Void downloadZip( required string url, required string destPath )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Void downloadZip( required string url, required string destPath )`

Downloads an archive to a file.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `url` | `string` | yes | &mdash; | The address of the archive. |
| `destPath` | `string` | yes | &mdash; | The file to write. |

- **@throws** BxTui.DownloadFailed When the answer is not a success.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Struct callEntryApi( required string slug )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct callEntryApi( required string slug )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `slug` | `string` | yes | &mdash; | The slug. |

- **Returns** { status, body }


</div>



</div>


</div>

