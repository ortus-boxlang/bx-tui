---
title: "ModuleApp"
summary: "What the `module` target knows about a project: how a module is named, how to tell a module project from a native one, and what a module must have before `bxtui build --target=module` zips it."
tags: [api, docbox]
---

# ModuleApp

`cli.ModuleApp` &middot; Class

What the `module` target knows about a project: how a module is named, how to tell a module project from a native one, and
what a module must have before `bxtui build --target=module` zips it.

A module project is a native project (the app folders and a `Launcher.bx` in the root) plus two files that make BoxLang load
it as a module:

```text
ModuleConfig.bx   this.mapping, this.dependencies = [ "bxtui" ] and main( args ), which calls the Launcher
box.json          type boxlang-modules, the slug, boxlang.moduleName (the same as this.mapping), boxlang.executable
```

The name of the module is its mapping: lower case letters and digits, starting with a letter, because BoxLang makes the module
reachable as `bxModules.<mapping>` and `boxlang module:<mapping>` looks it up by that name. The classes of the app are reached
through that mapping (`bxModules.habits.models.Habit`), so the mapping is the dotted root the Launcher gives to `Launch`.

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

<div class="bx-filter-item" data-n="Struct mappingFor( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct mappingFor( required string name )`

Turns the name of an app into the mapping of its module: lower case, with everything that is not a letter or a digit
removed (`My-Habits` becomes `myhabits`).

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The name of the app. |

- **Returns** A struct { mapping, problem }. problem is an empty string when the mapping is fine, else the sentence that says why not.


</div>


<div class="bx-filter-item" data-n="String slugFor( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String slugFor( required string name )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The name of the app. |

- **Returns** The slug of the package: lower case, with dashes where the name has underscores (`My_Habits` is `my-habits`).


</div>


<div class="bx-filter-item" data-n="Boolean isModule( required string folder )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Boolean isModule( required string folder )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `folder` | `string` | yes | &mdash; | A project folder. |

- **Returns** Whether it is a module project: it has a ModuleConfig.bx.


</div>


<div class="bx-filter-item" data-n="Struct inspect( required string folder )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct inspect( required string folder )`

Reads what the module says about itself and checks that it can be zipped.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `folder` | `string` | yes | &mdash; | A project folder. |

- **Returns** A struct { problems, mapping, slug, version, executable }. problems is an array of sentences; it is empty when the module is complete.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="String valueOf( required string text, required string key )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String valueOf( required string text, required string key )`

The text of a `this.<name> = "value"` line of a ModuleConfig.bx.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The file. |
| `key` | `string` | yes | &mdash; | The property, as a regular expression such as this\.mapping. |

- **Returns** The value, or an empty string.


</div>



</div>


</div>

