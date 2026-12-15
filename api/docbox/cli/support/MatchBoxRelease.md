---
title: "MatchBoxRelease"
summary: "Finds the [MatchBox](https://matchbox.boxlang.io) (RUST) that a `.bvmrc` asks for, and downloads it when this machine does not have it."
tags: [api, docbox]
---

# MatchBoxRelease

`cli.support.MatchBoxRelease` &middot; Class

Finds the [MatchBox](https://matchbox.boxlang.io) (RUST) that a `.bvmrc` asks for, and downloads it when this machine does not have it.

MatchBox publishes its command line programs at

```text
https://downloads.ortussolutions.com/ortussolutions/matchbox/<version>/matchbox-<os>-<arch>   and SHA256SUMS next to it
https://downloads.ortussolutions.com/ortussolutions/matchbox/latest/                           the newest stable release
https://downloads.ortussolutions.com/ortussolutions/matchbox/snapshot/                         the newest development build
```

The moving names are resolved to a version first, so the answer is the same however long the build takes:

- `snapshot` reads `version-snapshot.properties`
- `latest` reads `version-latest.properties`, and, because MatchBox has not published that file for a stable release yet,
  falls back to `latest/version.json`

A version that is already installed (the `matchbox` on the PATH answers `--version`) is used as it is. Any other is downloaded
once into the cache (`~/.bxtui/matchbox/<version>/<download name>/`, or `BXTUI_HOME`), checked against the `SHA256SUMS` of the same folder
and made executable. A download that does not match its checksum is deleted and the build stops.

Specs replace the two network calls, so no spec touches the network: `setTextCaller( function( url ) -> { status, body } )`
and `setDownloadCaller( function( url, destPath ) -> { status } )`. A fake download writes its own file to `destPath`.

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `textCaller` | `any` | &mdash; | A function that replaces the reading of a small text file. |
| `downloadCaller` | `any` | &mdash; | A function that replaces the download of a program. |
| `cacheFolder` | `string` | &mdash; | The folder the downloaded programs are kept in. |
| `platforms` | `any` | &mdash; | The Platforms of the machine: which download is for it. |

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

<div class="bx-filter-item" data-n="Any init( any platforms, string cache )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( any platforms, string cache )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `platforms` | `any` | no | &mdash; | A Platforms. Defaults to this machine. |
| `cache` | `string` | no | &mdash; | The cache folder. Defaults to BXTUI_HOME or ~/.bxtui, plus /matchbox. |


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Void setTextCaller( required any caller )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Void setTextCaller( required any caller )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `caller` | `any` | yes | &mdash; | function( url ) that gives { status, body } instead of reading the address. |


</div>


<div class="bx-filter-item" data-n="Void setDownloadCaller( required any caller )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Void setDownloadCaller( required any caller )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `caller` | `any` | yes | &mdash; | function( url, destPath ) that writes the program to destPath and gives { status } instead of downloading. |


</div>


<div class="bx-filter-item" data-n="String cache()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String cache()`

- **Returns** The folder downloads are kept in


</div>


<div class="bx-filter-item" data-n="Struct resolve( required struct pin )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct resolve( required struct pin )`

Says which MatchBox a pin means, and where it comes from. It reads the network only for `latest` and `snapshot`.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `pin` | `struct` | yes | &mdash; | What VersionPin.read() found: { kind, value }. |

- **Returns** { version, base, dir, asset, url, sumsUrl, via }. version is the full version (`1.0.0-snapshot+355`), base is the version without the build number (`1.0.0-snapshot`), via says how it was found.
- **@throws** BxTui.MatchBoxVersion When the platform has no MatchBox download, or a moving name cannot be resolved.


</div>


<div class="bx-filter-item" data-n="String installedVersion( required string program, required any programs )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String installedVersion( required string program, required any programs )`

Asks a program for its version.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `program` | `string` | yes | &mdash; | The path of a matchbox. |
| `programs` | `any` | yes | &mdash; | A Programs. |

- **Returns** The version it prints (`1.0.0-snapshot+331`), or an empty string when it does not say.


</div>


<div class="bx-filter-item" data-n="Boolean satisfies( required struct pin, required struct resolved, required string installed )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Boolean satisfies( required struct pin, required struct resolved, required string installed )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `pin` | `struct` | yes | &mdash; | What VersionPin.read() found. |
| `resolved` | `struct` | yes | &mdash; | What resolve() gave for it. |
| `installed` | `string` | yes | &mdash; | The version of the installed matchbox, or an empty string. |

- **Returns** Whether the installed matchbox is the one the pin means. `snapshot` means the exact build; `latest` and a version mean the version, whatever its build number.


</div>


<div class="bx-filter-item" data-n="Struct locate( required struct pin, required struct resolved, required string installedPath, required any programs )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct locate( required struct pin, required struct resolved, required string installedPath, required any programs )`

Finds the program for a pin: the one on the PATH when it is that version, else the one in the cache. It does not download.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `pin` | `struct` | yes | &mdash; | What VersionPin.read() found. |
| `resolved` | `struct` | yes | &mdash; | What resolve() gave for it. |
| `installedPath` | `string` | yes | &mdash; | The matchbox on the PATH, or an empty string. |
| `programs` | `any` | yes | &mdash; | A Programs. |

- **Returns** { path, source, installed }. source is `path`, `cache` or `download` (not there yet; path is empty).


</div>


<div class="bx-filter-item" data-n="String fetch( required struct resolved )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String fetch( required struct resolved )`

Downloads a MatchBox, checks it against SHA256SUMS and keeps it in the cache.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `resolved` | `struct` | yes | &mdash; | What resolve() gave. |

- **Returns** The path of the program in the cache.
- **@throws** BxTui.MatchBoxVersion When there is no such download, or it does not match its checksum.


</div>


<div class="bx-filter-item" data-n="String checksumOf( required string text, required string file )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String checksumOf( required string text, required string file )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text of a SHA256SUMS file: lines of `<hash>  <file>`. |
| `file` | `string` | yes | &mdash; | The file to look for. |

- **Returns** The hash in lower case, or an empty string


</div>


<div class="bx-filter-item" data-n="String cachedPath( required struct resolved )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String cachedPath( required struct resolved )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `resolved` | `struct` | yes | &mdash; | What resolve() gave. |

- **Returns** Where the program of that version is kept. The download name (matchbox-macos-aarch64, matchbox-macos-x64...) is part of it, so a program for one processor is never taken for another.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Boolean sameVersion( required struct resolved, required string reported )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Boolean sameVersion( required struct resolved, required string reported )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `resolved` | `struct` | yes | &mdash; | What resolve() gave. |
| `reported` | `string` | yes | &mdash; | The version a downloaded program prints. |

- **Returns** Whether it is the resolved one. A moving name (via is not the .bvmrc) must match the exact build, a pinned version matches whatever its build number.


</div>


<div class="bx-filter-item" data-n="Void publish( required string from, required string to )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Void publish( required string from, required string to )`

Puts a verified download in the cache. fileMove replaces a file that is already there, so a build that runs at the same time never sees half a file and never loses a good one.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `from` | `string` | yes | &mdash; | The verified download. |
| `to` | `string` | yes | &mdash; | Where it is kept. |


</div>


<div class="bx-filter-item" data-n="Struct channelVersion( required string channel )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct channelVersion( required string channel )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `channel` | `string` | yes | &mdash; | latest or snapshot. |

- **Returns** { version, via }


</div>


<div class="bx-filter-item" data-n="Struct callText( required string url )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct callText( required string url )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `url` | `string` | yes | &mdash; | An address. |

- **Returns** { status, body }


</div>


<div class="bx-filter-item" data-n="Numeric callDownload( required string url, required string destPath )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Numeric callDownload( required string url, required string destPath )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `url` | `string` | yes | &mdash; | An address. |
| `destPath` | `string` | yes | &mdash; | The file to write. |

- **Returns** The status


</div>


<div class="bx-filter-item" data-n="String defaultCache()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String defaultCache()`

- **Returns** BXTUI_HOME (or ~/.bxtui) plus /matchbox


</div>



</div>


</div>

