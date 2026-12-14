---
title: "Actions"
summary: "`actions` prints every handler action of an app (`handler.method`) with what is bound to it: the keys of the keymap, the buttons and other tags of the views that name it in `x-on`, and its entry in the command palette."
tags: [api, docbox]
---

# Actions

`cli.Actions` &middot; Class

`actions` prints every handler action of an app (`handler.method`) with what is bound to it: the keys of the keymap, the
buttons and other tags of the views that name it in `x-on`, and its entry in the command palette. It answers "what runs when
I press this" and "which actions has nothing bound to them". The built in `app.*` actions are not listed.

## Annotations

- `@extends` BaseVerb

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

<div class="bx-filter-item" data-n="Struct meta()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct meta()`

What this verb is: read by the dispatcher, the help, the completions and the reference page.


</div>


<div class="bx-filter-item" data-n="Any handle()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any handle()`

- **Returns** { exitCode, message, actions }


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Array viewTags( required string appFolder )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array viewTags( required string appFolder )`

Reads the tags of the views that have an x-on target.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `appFolder` | `string` | yes | &mdash; | The folder of the app. |

- **Returns** An array of { tag, id, label, event, target }.


</div>


<div class="bx-filter-item" data-n="String attributeOf( required string tag, required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String attributeOf( required string tag, required string name )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `tag` | `string` | yes | &mdash; | The text of a tag. |
| `name` | `string` | yes | &mdash; | An attribute name. |

- **Returns** The value of the attribute, or an empty string.


</div>



</div>


</div>

