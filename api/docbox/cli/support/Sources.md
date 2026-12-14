---
title: "Sources"
summary: "Fetches an app from somewhere else than the built-in templates, for `bxtui new --repo` and `bxtui new --forgebox`: a GitHub repository (its archive, so no `git` program is needed) or a ForgeBox package."
tags: [api, docbox]
---

# Sources

`cli.support.Sources` &middot; Class

Fetches an app from somewhere else than the built-in templates, for `bxtui new --repo` and `bxtui new --forgebox`: a GitHub
repository (its archive, so no `git` program is needed) or a ForgeBox package. Both are unpacked into a temporary folder
first, checked, and only then copied into the target, so a bad source leaves nothing behind.

A source is accepted when it holds a bx-tui app: `config/Tui.bx`, `handlers/` or `views/` at its top, or in an `app` folder
(see `AppHost.find()`). A source that holds anything else is refused with a message.

The network can be replaced for a spec: `download` is a function( url, destPath ) -> { status } that writes the file, and
`forgeBox` is a `ForgeBoxClient`.

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `download` | `any` | &mdash; | A function that downloads an archive, or null to download for real. |
| `forgeBox` | `any` | &mdash; | The ForgeBox client. |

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

<div class="bx-filter-item" data-n="Any init( any download, any forgeBox )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( any download, any forgeBox )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `download` | `any` | no | &mdash; | A function( url, destPath ) that writes the archive and gives { status }, in place of a real download. |
| `forgeBox` | `any` | no | &mdash; | A ForgeBoxClient, in place of the real one. |

- **Returns** This object.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Struct parseRepo( required string spec )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct parseRepo( required string spec )`

The address of the archive of a GitHub repository.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `spec` | `string` | yes | &mdash; | `owner/repo`, `owner/repo@ref` or the address of the repository (`https://github.com/owner/repo`, with or without `.git`). |

- **Returns** A struct { owner, repo, ref, url }.
- **@throws** BxTui.BadRepo When the text is not one of those forms.


</div>


<div class="bx-filter-item" data-n="Struct fromRepo( required string spec, required string target, boolean force = false )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct fromRepo( required string spec, required string target, boolean force = false )`

Fetches a GitHub repository into a folder.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `spec` | `string` | yes | &mdash; | See parseRepo(). |
| `target` | `string` | yes | &mdash; | The project folder, as an absolute path. |
| `force` | `boolean` | no | `false` | Whether files that exist in the target may be replaced. |

- **Returns** A struct { folder, source }.


</div>


<div class="bx-filter-item" data-n="Struct fromForgeBox( required string slug, required string target, boolean force = false )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct fromForgeBox( required string slug, required string target, boolean force = false )`

Fetches a ForgeBox package into a folder.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `slug` | `string` | yes | &mdash; | The ForgeBox slug. |
| `target` | `string` | yes | &mdash; | The project folder, as an absolute path. |
| `force` | `boolean` | no | `false` | Whether files that exist in the target may be replaced. |

- **Returns** A struct { folder, source }.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Struct install( required string url, required string target, required boolean force, required string label, boolean viaForgeBox = false )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct install( required string url, required string target, required boolean force, required string label, boolean viaForgeBox = false )`

Downloads an archive, unpacks it in a temporary folder, checks that it holds an app and copies it into the target.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `url` | `string` | yes | &mdash; | The address of the archive. |
| `target` | `string` | yes | &mdash; | The project folder. |
| `force` | `boolean` | yes | &mdash; | Whether files that exist may be replaced. |
| `label` | `string` | yes | &mdash; | What the source is called in a message. |
| `viaForgeBox` | `boolean` | no | `false` | Whether the ForgeBox client downloads it. |

- **Returns** A struct { folder, source }.


</div>


<div class="bx-filter-item" data-n="Void fetch( required string url, required string destPath )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Void fetch( required string url, required string destPath )`

Downloads a file, through the replacement when there is one.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `url` | `string` | yes | &mdash; | The address. |
| `destPath` | `string` | yes | &mdash; | The file to write. |

- **@throws** BxTui.DownloadFailed When the answer is not a success.


</div>


<div class="bx-filter-item" data-n="Void unwrap( required string folder )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Void unwrap( required string folder )`

A GitHub archive keeps everything in one top folder (`repo-main/`). When the unpacked folder holds exactly one folder and
no app of its own, its content moves up one level.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `folder` | `string` | yes | &mdash; | The folder the archive was unpacked into. |


</div>



</div>


</div>

