---
title: "Themes"
summary: "The registry of themes."
tags: [api, docbox]
---

# Themes

`core.Themes` &middot; Class

The registry of themes. A new registry holds the shipped "default" theme. The app picks one by name and controls ask
the chosen Theme for styles.

Example:

  themes = new Themes();
  themes.register( "midnight", { primary : "#7aa2f7", danger : "#f7768e" } );
  themes.extend( "tokyo", "midnight", { accent : "#bb9af7" } );
  themes.get( "tokyo" ).style( "accent" );

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `registry` | `struct` | &mdash; | The themes by lowercase name. |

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

<div class="bx-filter-item" data-n="Any init()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init()`

Create the registry with the default theme.

- **Returns** The registry.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any register( required string name, required Any tokens )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any register( required string name, required Any tokens )`

Add or replace a theme.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The theme name. |
| `tokens` | `Any` | yes | &mdash; | A struct of tokens, or a Theme. |

- **Returns** This registry, to chain.


</div>


<div class="bx-filter-item" data-n="Any extend( required string name, required string parent, required struct changes )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any extend( required string name, required string parent, required struct changes )`

Add a theme that builds on another.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The new theme name. |
| `parent` | `string` | yes | &mdash; | The name of the theme to start from. |
| `changes` | `struct` | yes | &mdash; | The tokens to change or add. |

- **Returns** This registry, to chain.
- **@throws** UnknownTheme When the parent is not registered.


</div>


<div class="bx-filter-item" data-n="Any load( required string file, any assets )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any load( required string file, any assets )`

Register the theme of a JSON file: { "name", "extends" (optional, a registered theme), "tokens" }. The name in the
file wins over the file name. A file that does not parse changes nothing.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `file` | `string` | yes | &mdash; | The path of the file. With assets it is relative to the app folder, such as themes/night.json. |
| `assets` | `any` | no | &mdash; | The Assets that hold the file, so a native binary reads it from its resources. Without it the file is read from disk. |

- **Returns** The theme name.
- **@throws** UnknownTheme  When the file extends a theme that is not registered.


</div>


<div class="bx-filter-item" data-n="Any loadFolder( required string folder )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any loadFolder( required string folder )`

Register every *.json file of a folder, in name order. A missing folder registers nothing.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `folder` | `string` | yes | &mdash; | The folder. |

- **Returns** The theme names that were registered.


</div>


<div class="bx-filter-item" data-n="Any get( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any get( required string name )`

A registered theme.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The theme name. |

- **Returns** The Theme.
- **@throws** UnknownTheme When no theme has that name.


</div>


<div class="bx-filter-item" data-n="Any names()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any names()`

The registered theme names, sorted.

- **Returns** An array of names.


</div>


<div class="bx-filter-item" data-n="Any defaults()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any defaults()`

The tokens of the shipped default theme. Plain colors, so it reads on a dark or a light terminal.

- **Returns** A struct of tokens.


</div>


<div class="bx-filter-item" data-n="Any defaults()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any defaults()`

The tokens of the shipped default theme. Plain colors, so it reads on a dark or a light terminal.

- **Returns** A struct of tokens.


</div>



</div>


</div>

