---
title: "Actions"
summary: "The registry of named actions."
tags: [api, docbox]
---

# Actions

`mvc.Actions` &middot; Class

The registry of named actions. An action has a label, a group, an optional when condition and a run function.
Shortcuts, the command palette and the key help all read this registry.

<pre>
actions.register( "counter.reset", { label : "Reset", group : "Counter", when : ( context ) => true, run : ( context ) => ... } );
actions.run( "counter.reset", context );
</pre>

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `items` | `struct` | &mdash; | The actions by lower case name, each with its handler, label, group and condition. |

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

Starts with no actions.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any register( required string name, required struct definition )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any register( required string name, required struct definition )`

Adds an action, or replaces one with the same name.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The action name, such as counter.reset. Names are not case sensitive. |
| `definition` | `struct` | yes | &mdash; | A struct with run (required), and label, group, when. |

- **@throws** InvalidAction When run is missing.


</div>


<div class="bx-filter-item" data-n="Any describe( required string name, required string label, string group )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any describe( required string name, required string label, string group )`

Changes the label, and optionally the group, of an action that is already registered. An unknown name is ignored,
so a config can label actions of handlers that were removed.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The action name. |
| `label` | `string` | yes | &mdash; | The text the palette shows. |
| `group` | `string` | no | &mdash; | The new group. Empty keeps the old one. |


</div>


<div class="bx-filter-item" data-n="Any unregister( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any unregister( required string name )`

Removes an action. One that is not there is ignored.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The action name. |


</div>


<div class="bx-filter-item" data-n="Any has( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any has( required string name )`

Whether an action is registered.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The action name. |


</div>


<div class="bx-filter-item" data-n="Any get( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any get( required string name )`

One action as a struct with name, label and group.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The action name. |

- **@throws** UnknownAction When there is no such action.


</div>


<div class="bx-filter-item" data-n="Any list()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any list()`

All actions sorted by group then label, as name, label and group structs.


</div>


<div class="bx-filter-item" data-n="Any enabled( required string name, required Any context )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any enabled( required string name, required Any context )`

Whether an action may run now. A when that throws counts as disabled.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The action name. |
| `context` | `Any` | yes | &mdash; | The context given to when. |


</div>


<div class="bx-filter-item" data-n="Any run( required string name, required Any context )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any run( required string name, required Any context )`

Runs an action when it is enabled.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The action name. |
| `context` | `Any` | yes | &mdash; | The context given to run. |

- **Returns** True when it ran, false when its when condition said no.
- **@throws** UnknownAction When there is no such action.


</div>



</div>


</div>

