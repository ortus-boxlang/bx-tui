---
title: "VersionPin"
summary: "The `.bvmrc` file of a native project: one line that says which [MatchBox](https://matchbox.boxlang.io) (RUST) builds it."
tags: [api, docbox]
---

# VersionPin

`cli.support.VersionPin` &middot; Class

The `.bvmrc` file of a native project: one line that says which [MatchBox](https://matchbox.boxlang.io) (RUST) builds it.

```text
snapshot
```

The line is one of:

- a version, `1.0.0` (or a snapshot of one, `1.0.0-snapshot`): exactly that MatchBox
- `latest`: the newest stable MatchBox
- `snapshot`: the newest development MatchBox

Blank lines and lines that start with `#` are ignored, a leading `v` on a version is ignored, and the words are not case
sensitive. This class reads, checks and writes the file. It does not know where MatchBox is downloaded from (that is
MatchBoxRelease) and it does not run anything.

A module project has no `.bvmrc`: it is built by BoxLang, and the version it needs is the minimum version in its `box.json`.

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

<div class="bx-filter-item" data-n="String fileName()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String fileName()`

- **Returns** The name of the file


</div>


<div class="bx-filter-item" data-n="String defaultValue()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String defaultValue()`

- **Returns** What a new native project is pinned to


</div>


<div class="bx-filter-item" data-n="String accepted()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String accepted()`

- **Returns** What a line can say, as the sentence an error shows


</div>


<div class="bx-filter-item" data-n="Struct parse( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct parse( required string text )`

Reads the text of a `.bvmrc`.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text of the file. |

- **Returns** { valid, kind, value, problem }. kind is `version`, `channel` or `none` (when the text has no line). value is the
version without a leading v, or the channel word in lower case. problem is empty when valid.


</div>


<div class="bx-filter-item" data-n="Struct read( required string folder )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct read( required string folder )`

Reads the `.bvmrc` of a project.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `folder` | `string` | yes | &mdash; | The project folder. |

- **Returns** { exists, valid, kind, value, problem, path }. A folder with no file is { exists: false }.


</div>


<div class="bx-filter-item" data-n="String render( required string value )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String render( required string value )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `value` | `string` | yes | &mdash; | What to pin: a version or a channel word. |

- **Returns** The text of the file: the value and a line break
- **@throws** BxTui.BadPin When the value is not one a `.bvmrc` can hold.


</div>



</div>


</div>

