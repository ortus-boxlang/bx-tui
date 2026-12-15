---
title: "Platforms"
summary: "The operating systems and processor architectures a native binary can be built for, and which one this machine is."
tags: [api, docbox]
---

# Platforms

`cli.support.Platforms` &middot; Class

The operating systems and processor architectures a native binary can be built for, and which one this machine is.

[MatchBox](https://matchbox.boxlang.io) (RUST) ships a runner for five platforms, and these are the five this class knows. Every other
part of the command line asks it, so the names, the Rust target triples (what `matchbox --target` takes) and the names of
the MatchBox downloads are written once:

| os | arch | Rust target | MatchBox download |
| --- | --- | --- | --- |
| linux | x86_64 | x86_64-unknown-linux-gnu | matchbox-linux-x64 |
| linux | aarch64 | aarch64-unknown-linux-gnu | matchbox-linux-arm64 |
| macos | x86_64 | x86_64-apple-darwin | matchbox-macos-x64 |
| macos | aarch64 | aarch64-apple-darwin | matchbox-macos-arm64 |
| windows | x86_64 | x86_64-pc-windows-msvc | matchbox-windows-x64.exe |

`plan()` turns what a person typed (`--os` and `--arch`) into the pairs to build. A value that is left out means the same as this
machine, so `bxtui build --os=all` builds every operating system for the architecture of this machine, and `--os=all --arch=all`
builds every supported pair. `outputName()` names the file of a pair: `<app>-<os>-<arch>`, with `.exe` on Windows.

A spec gives the constructor a host such as `macos-aarch64`, so no spec depends on the machine it runs on.

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `hostPair` | `struct` | &mdash; | The machine this runs on, as { os, arch }. |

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

<div class="bx-filter-item" data-n="Any init( string host )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( string host )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `host` | `string` | no | &mdash; | The host to assume, written os-arch (for example linux-aarch64). Empty means this machine. |


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Array osNames()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array osNames()`

- **Returns** The operating system names, in order: linux, macos, windows


</div>


<div class="bx-filter-item" data-n="Array archNames()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array archNames()`

- **Returns** The architecture names, in order: x86_64, aarch64


</div>


<div class="bx-filter-item" data-n="Array pairs()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array pairs()`

- **Returns** Every supported pair


</div>


<div class="bx-filter-item" data-n="Struct pairOf( required string os, required string arch )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct pairOf( required string os, required string arch )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `os` | `string` | yes | &mdash; | An operating system name. |
| `arch` | `string` | yes | &mdash; | An architecture name. |

- **Returns** The pair, or an empty struct when MatchBox has no runner for that combination.


</div>


<div class="bx-filter-item" data-n="Struct host()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct host()`

- **Returns** The machine this runs on: { os, arch }


</div>


<div class="bx-filter-item" data-n="Struct hostTarget()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct hostTarget()`

- **Returns** The pair of this machine, or an empty struct when MatchBox has no runner for it


</div>


<div class="bx-filter-item" data-n="Boolean isHost( required struct pair )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Boolean isHost( required struct pair )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `pair` | `struct` | yes | &mdash; | A pair from pairs(). |

- **Returns** Whether it is this machine


</div>


<div class="bx-filter-item" data-n="String label( required struct pair )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String label( required struct pair )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `pair` | `struct` | yes | &mdash; | A pair from pairs(). |

- **Returns** How a person says it: linux x86_64


</div>


<div class="bx-filter-item" data-n="Struct plan( string os, string arch )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct plan( string os, string arch )`

Turns `--os` and `--arch` into the pairs to build.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `os` | `string` | no | &mdash; | The value of `--os`: linux, macos, windows, all, or an empty string for this machine. |
| `arch` | `string` | no | &mdash; | The value of `--arch`: x86_64, aarch64, all, or an empty string for this machine. |

- **Returns** { problem, explicit, targets }. problem is an empty string when the request is fine, else a sentence. explicit is true when
either flag was given. targets are the pairs, in the order of pairs(). Without a problem there is always at least one.


</div>


<div class="bx-filter-item" data-n="String outputName( required struct pair, required string app )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String outputName( required struct pair, required string app )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `pair` | `struct` | yes | &mdash; | A pair from pairs(). |
| `app` | `string` | yes | &mdash; | The name of the app. |

- **Returns** The file name of the binary: `<app>-<os>-<arch>`, with `.exe` for Windows


</div>


<div class="bx-filter-item" data-n="String supported()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String supported()`

- **Returns** The supported pairs as a sentence: linux x86_64, linux aarch64 ...


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="String checkName( required string flag, required string value, required array names )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String checkName( required string flag, required string value, required array names )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `flag` | `string` | yes | &mdash; | The flag, for the sentence. |
| `value` | `string` | yes | &mdash; | What was typed, in lower case. Empty is fine. |
| `names` | `array` | yes | &mdash; | The names it may be, besides all. |

- **Returns** An empty string, or a sentence that says what is wrong


</div>


<div class="bx-filter-item" data-n="Struct detect()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct detect()`

- **Returns** The machine as the runtime reports it, in the names of this class


</div>



</div>


</div>

