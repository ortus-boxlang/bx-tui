---
title: "Golden"
summary: "Compares a screen with a golden file."
tags: [api, docbox]
---

# Golden

`cli.Golden` &middot; Class

Compares a screen with a golden file. A spec of your own app calls it, and `bxtui test --update-golden` makes it write the
file instead of comparing, the way `UPDATE_GOLDEN=1` does for the specs of this module.

  expect( Golden::check( "tests/golden/start.txt", app.terminal().engine().toText( true ) ) ).toBe( "" )

`check` gives an empty string when the screen is the golden screen, and otherwise a message that shows both, so the failing
spec says what changed.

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

<div class="bx-filter-item" data-n="Boolean updating()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Boolean updating()`

- **Returns** Whether goldens are being rewritten: `--update-golden` of `bxtui test`, or the environment variable UPDATE_GOLDEN set to 1


</div>


<div class="bx-filter-item" data-n="String check( required string path, required string shown )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String check( required string path, required string shown )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `path` | `string` | yes | &mdash; | The golden file, as an absolute path. |
| `shown` | `string` | yes | &mdash; | The text of the screen. |

- **Returns** An empty string when they match (or the file was written), otherwise a message with the screen and the golden text.


</div>


<div class="bx-filter-item" data-n="Boolean updating()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Boolean updating()`

- **Returns** Whether goldens are being rewritten: `--update-golden` of `bxtui test`, or the environment variable UPDATE_GOLDEN set to 1


</div>


<div class="bx-filter-item" data-n="String check( required string path, required string shown )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String check( required string path, required string shown )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `path` | `string` | yes | &mdash; | The golden file, as an absolute path. |
| `shown` | `string` | yes | &mdash; | The text of the screen. |

- **Returns** An empty string when they match (or the file was written), otherwise a message with the screen and the golden text.


</div>



</div>


</div>

