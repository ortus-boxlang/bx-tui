---
title: "Scaffolder"
summary: "Writes the folders of a new app."
tags: [api, docbox]
---

# Scaffolder

`cli.Scaffolder` &middot; Class

Writes the folders of a new app. Four of the five templates are built from the examples of this repository: the module
ships a copy of each example in `cli/bundle` (kept equal to `examples/` by `tools/sync-cli-bundle.bxs` and a spec), and the
scaffold is that copy with three changes:

- the app folders (`config`, `models`, `handlers`, `views`, `layouts`, `components`, `themes`) go into `app/`, next to the
  `run.bxs` that starts them, so the dotted path of the app is `app` on the JVM and on [MatchBox](https://matchbox.boxlang.io), and a native build can bake it
- the title in `config/Tui.bx` becomes the name of the app
- the trailing semicolons of the `.bx` and `.bxm` files are removed, because new code is written without them

`Example.bx`, the example's own `run.bxs`, its `tour.txt` and its readme are not copied: the scaffold has its own
`run.bxs`, a spec, a golden screen, a readme, a `.gitignore` and a `box.json`. The `blank` template is not an example:
it is the smallest app that has a model, a handler, a view and a key.

  var scaffolder = new Scaffolder()
  scaffolder.scaffold( "/work/habits", "habits", "counter", false )

`render()` gives the files without writing them, which is how a spec checks that a template still equals its example.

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

<div class="bx-filter-item" data-n="Array templates()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array templates()`

- **Returns** The templates as { name, example, description }, in the order they are offered


</div>


<div class="bx-filter-item" data-n="Array names()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array names()`

- **Returns** The names of the templates


</div>


<div class="bx-filter-item" data-n="Boolean has( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Boolean has( required string name )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | A template name. |

- **Returns** Whether it is a built-in template.


</div>


<div class="bx-filter-item" data-n="String bundleFolder()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String bundleFolder()`

- **Returns** The folder in the module that holds the copies of the examples


</div>


<div class="bx-filter-item" data-n="Struct sizeOf( required string template )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct sizeOf( required string template )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `template` | `string` | yes | &mdash; |  |

- **Returns** The size of the memory screen the spec and the golden screen of a template use


</div>


<div class="bx-filter-item" data-n="Struct render( required string template, required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct render( required string template, required string name )`

Gives the files of a scaffold without writing them.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `template` | `string` | yes | &mdash; | A template name. |
| `name` | `string` | yes | &mdash; | The name of the app. |

- **Returns** A struct of relative path to the text of the file, in the order they are written. The golden screen is not in it: it needs the app to run.


</div>


<div class="bx-filter-item" data-n="Struct scaffold( required string folder, required string name, required string template, boolean force = false )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct scaffold( required string folder, required string name, required string template, boolean force = false )`

Writes a scaffold, then draws the first screen of the new app on the memory engine and stores it as the golden
screen of the spec.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `folder` | `string` | yes | &mdash; | The project folder, as an absolute path. It is made when it is missing. |
| `name` | `string` | yes | &mdash; | The name of the app. |
| `template` | `string` | yes | &mdash; | A template name. |
| `force` | `boolean` | no | `false` | Whether to overwrite files that are already there. |

- **Returns** A struct { folder, files, golden } with the relative paths written and whether the golden screen was made.
- **@throws** BxTui.WouldOverwrite When a file exists and force is false.


</div>


<div class="bx-filter-item" data-n="Array bundleFiles( required string example )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array bundleFiles( required string example )`

The files of an example in the bundle that the scaffold keeps.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `example` | `string` | yes | &mdash; | The example name. |

- **Returns** Relative paths with forward slashes, sorted.


</div>


<div class="bx-filter-item" data-n="String withoutSemicolons( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String withoutSemicolons( required string text )`

Removes the semicolon that ends a line. Comment lines are kept as they are, and so is any semicolon that does not end
the line, such as the ones in a for header.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text of a .bx or .bxm file. |

- **Returns** The text without end of line semicolons.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Boolean writeGolden( required string root, required string template )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Boolean writeGolden( required string root, required string template )`

Draws the first screen of a scaffolded app and writes it to tests/golden/start.txt. A failure here is not an error of
`new`: the app is complete without it, and `bxtui test --update-golden` makes the file.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `root` | `string` | yes | &mdash; | The project folder. |
| `template` | `string` | yes | &mdash; | The template name. |

- **Returns** Whether the file was written.


</div>


<div class="bx-filter-item" data-n="String retitle( required string text, required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String retitle( required string text, required string name )`

Puts the name of the app in the title setting of config/Tui.bx.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text of the file. |
| `name` | `string` | yes | &mdash; | The name of the app. |

- **Returns** The text with the new title.


</div>


<div class="bx-filter-item" data-n="String startup( required string template, required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String startup( required string template, required string name )`

The lines that a template adds to run.bxs before the first screen: the dashboard starts its timer and the todo app reads
what it saved, as their examples do.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `template` | `string` | yes | &mdash; | The template name. |
| `name` | `string` | yes | &mdash; | The name of the app. |

- **Returns** The lines, or an empty string.


</div>


<div class="bx-filter-item" data-n="String nativeScript( required string template, required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String nativeScript( required string template, required string name )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `template` | `string` | yes | &mdash; | The template name. |
| `name` | `string` | yes | &mdash; | The name of the app. |

- **Returns** The text of run-native.bxs, the entry of the binary that `bxtui build` makes: the same start as run.bxs, with the classes and the compiled templates that `build` bakes into the binary


</div>


<div class="bx-filter-item" data-n="String runScript( required string template, required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String runScript( required string template, required string name )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `template` | `string` | yes | &mdash; | The template name. |
| `name` | `string` | yes | &mdash; | The name of the app. |

- **Returns** The text of run.bxs


</div>


<div class="bx-filter-item" data-n="String specText( required string template, required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String specText( required string template, required string name )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `template` | `string` | yes | &mdash; | The template name. |
| `name` | `string` | yes | &mdash; | The name of the app. |

- **Returns** The text of tests/specs/AppSpec.bx


</div>


<div class="bx-filter-item" data-n="String readmeText( required string template, required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String readmeText( required string template, required string name )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `template` | `string` | yes | &mdash; | The template name. |
| `name` | `string` | yes | &mdash; | The name of the app. |

- **Returns** The text of README.md


</div>


<div class="bx-filter-item" data-n="String gitignoreText()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String gitignoreText()`

- **Returns** The text of .gitignore


</div>


<div class="bx-filter-item" data-n="String boxJsonText( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String boxJsonText( required string name )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The name of the app. |

- **Returns** The text of box.json


</div>


<div class="bx-filter-item" data-n="String nl()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String nl()`

- **Returns** A line break


</div>


<div class="bx-filter-item" data-n="Array blankFiles( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array blankFiles( required string name )`

The files of the blank template that are in the app folder.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The name of the app. |

- **Returns** An array of { path, text }.


</div>



</div>


</div>

