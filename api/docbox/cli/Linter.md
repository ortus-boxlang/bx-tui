---
title: "Linter"
summary: "Checks an app without drawing it, for `bxtui lint` and for the spec of a scaffolded app."
tags: [api, docbox]
---

# Linter

`cli.Linter` &middot; Class

Checks an app without drawing it, for `bxtui lint` and for the spec of a scaffolded app. It reports a problem as a file,
a line and a message when:

- a `.bxm` view, layout or component does not compile with `ViewCompiler`, or a view fails to build
- an `x-on:` (or `@`) target of a tag names an action that no handler has (`counter.incrment`)
- a key of the keymap runs an action that no handler has
- a label of the command palette is for an action that no handler has
- a theme file cannot be read

An action is `handler.method` for every public method of every class in `handlers/`, plus the built in `app.*` actions. A
handler written as a function (`x-on:change="( e ) => ..."`) is code, not an action name, so it is not checked.

  var report = new Linter().check( "/work/habits" )
  report.problems   // [ { file : "app/views/main.bxm", line : 4, message : "..." } ]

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

<div class="bx-filter-item" data-n="Struct check( required string folder )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct check( required string folder )`

Checks the app of a project folder.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `folder` | `string` | yes | &mdash; | A project folder, as an absolute path. |

- **Returns** A struct { appFolder, views, targets, keys, problems } where views counts the templates, targets the x-on targets and keys the key bindings that were checked, and problems is an array of { file, line, message } with the file relative to the project folder.
- **@throws** BxTui.NoApp When the folder holds no app.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Void checkTemplates( required struct report, required string base, required string appFolder, required Any app, required struct known )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Void checkTemplates( required struct report, required string base, required string appFolder, required Any app, required struct known )`

Compiles every template, builds every view and checks the action targets in the tags.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `report` | `struct` | yes | &mdash; | The report to add to. |
| `base` | `string` | yes | &mdash; | The project folder. |
| `appFolder` | `string` | yes | &mdash; | The folder of the app. |
| `app` | `Any` | yes | &mdash; | The App. |
| `known` | `struct` | yes | &mdash; | The action names that exist, in lower case, as keys. |


</div>


<div class="bx-filter-item" data-n="Void scanTargets( required struct report, required string base, required string path, required string text, required struct known )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Void scanTargets( required struct report, required string base, required string path, required string text, required struct known )`

Finds the x-on targets of a template and checks each one.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `report` | `struct` | yes | &mdash; | The report to add to. |
| `base` | `string` | yes | &mdash; | The project folder. |
| `path` | `string` | yes | &mdash; | The template file. |
| `text` | `string` | yes | &mdash; | The text of the template. |
| `known` | `struct` | yes | &mdash; | The action names that exist, as keys. |


</div>


<div class="bx-filter-item" data-n="Void checkKeys( required struct report, required string base, required string appFolder, required Any app, required struct known )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Void checkKeys( required struct report, required string base, required string appFolder, required Any app, required struct known )`

Checks the actions of the keymap and of the palette labels.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `report` | `struct` | yes | &mdash; | The report to add to. |
| `base` | `string` | yes | &mdash; | The project folder. |
| `appFolder` | `string` | yes | &mdash; | The folder of the app. |
| `app` | `Any` | yes | &mdash; | The App. |
| `known` | `struct` | yes | &mdash; | The action names that exist, as keys. |


</div>


<div class="bx-filter-item" data-n="Array labelNames( required array configLines )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array labelNames( required array configLines )`

The action names that the labels of config/Tui.bx are written for, read from the source: the keys of the `labels` struct.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `configLines` | `array` | yes | &mdash; | The lines of config/Tui.bx. |

- **Returns** An array of action names.


</div>


<div class="bx-filter-item" data-n="Numeric lineOf( required array lines, required string needle )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Numeric lineOf( required array lines, required string needle )`

The number of the first line that holds a text, or 1.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `lines` | `array` | yes | &mdash; | The lines of a file. |
| `needle` | `string` | yes | &mdash; | The text to look for. |

- **Returns** A line number.


</div>


<div class="bx-filter-item" data-n="String relative( required string base, required string path )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String relative( required string base, required string path )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `base` | `string` | yes | &mdash; | The project folder. |
| `path` | `string` | yes | &mdash; | A file inside it. |

- **Returns** The path of the file relative to the project folder.


</div>


<div class="bx-filter-item" data-n="String cleanMessage( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String cleanMessage( required string text )`

Makes the message of a compile error short: the path of the temporary file the template was compiled to is removed, and
only the first line of the message is kept.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The message of the exception. |

- **Returns** The message on one line.


</div>



</div>


</div>

