---
title: "Scaffolder"
summary: "Writes the folders of a new app."
tags: [api, docbox]
---

# Scaffolder

`cli.Scaffolder` &middot; Class

Writes the folders of a new app. Four of the five templates are built from the examples of this repository: the module
ships a copy of each example in `cli/bundle` (kept equal to `examples/` by `tools/sync-cli-bundle.bxs` and a spec), and the
scaffold is that copy with two changes:

- the title in `config/Tui.bx` becomes the name of the app
- the trailing semicolons of the `.bx` and `.bxm` files are removed, because new code is written without them

The app folders (`config`, `models`, `handlers`, `views`, `layouts`, `components`, `themes`) go in the root of the project, next
to the two files that start it: `Application.bx` (the settings of the application) and `Launcher.bx` (the entry, a class with
a `main( args )` method that `bxtui run` runs and `bxtui build` compiles). The scaffold has its own `Application.bx` and
`Launcher.bx`, a spec, a golden screen, a readme, a `.gitignore` and a `box.json`; the `Example.bx`, `tour.txt` and readme of the
example are not copied. The `blank` template is not an example: it is the smallest app that has a model, a handler, a view and a key.

What a project is made of depends on the target (see Targets). `render()` asks `renderNative()` or `renderModule()`. Both write the
same app folders, spec and `Launcher.bx` shape. The module target adds `ModuleConfig.bx` (whose `main( args )` calls the Launcher)
and a `box.json` of type `boxlang-modules`, leaves out `Application.bx` (a module has a `ModuleConfig.bx` instead) and names the app
classes through the module mapping, `bxModules.<name>`, instead of by relative paths (see ModuleApp).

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


<div class="bx-filter-item" data-n="Struct render( required string template, required string name, string target = &quot;native&quot; )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct render( required string template, required string name, string target = "native" )`

Gives the files of a scaffold without writing them.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `template` | `string` | yes | &mdash; | A template name. |
| `name` | `string` | yes | &mdash; | The name of the app. |
| `target` | `string` | no | `native` | The target of the project: native (the default) or module. |

- **Returns** A struct of relative path to the text of the file, in the order they are written. The golden screen is not in it: it needs the app to run.
- **@throws** BxTui.TargetNotReady When the target has no generator, or the name cannot name a module.


</div>


<div class="bx-filter-item" data-n="Struct scaffold( required string folder, required string name, required string template, boolean force = false, string target = &quot;native&quot; )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct scaffold( required string folder, required string name, required string template, boolean force = false, string target = "native" )`

Writes a scaffold, then draws the first screen of the new app on the memory engine and stores it as the golden
screen of the spec.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `folder` | `string` | yes | &mdash; | The project folder, as an absolute path. It is made when it is missing. |
| `name` | `string` | yes | &mdash; | The name of the app. |
| `template` | `string` | yes | &mdash; | A template name. |
| `force` | `boolean` | no | `false` | Whether to overwrite files that are already there. |
| `target` | `string` | no | `native` | The target of the project: native (the default) or module. |

- **Returns** A struct { folder, files, golden } with the relative paths written and whether the golden screen was made.
- **@throws** BxTui.TargetNotReady When the target has no generator yet.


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

<div class="bx-filter-item" data-n="Struct renderNative( required string template, required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct renderNative( required string template, required string name )`

The files of a project for the native target: the app folders in the root, `Application.bx` and `Launcher.bx` next to them, and
the `.bvmrc` that pins the MatchBox that builds it (see VersionPin).

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `template` | `string` | yes | &mdash; | A template name that exists. |
| `name` | `string` | yes | &mdash; | The name of the app. |

- **Returns** A struct of relative path to the text of the file.


</div>


<div class="bx-filter-item" data-n="Struct renderModule( required string template, required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct renderModule( required string template, required string name )`

The files of a project for the module target: the app folders in the root as in a native project, a `Launcher.bx` that reaches
the app through the module mapping, a `ModuleConfig.bx` that calls it, and a `box.json` that ForgeBox and `bx-module install` read.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `template` | `string` | yes | &mdash; | A template name that exists. |
| `name` | `string` | yes | &mdash; | The name of the app. The mapping of the module is made from it (see ModuleApp). |

- **Returns** A struct of relative path to the text of the file.
- **@throws** BxTui.TargetNotReady When no module name can be made from the name.


</div>


<div class="bx-filter-item" data-n="Struct appFiles( required string template, required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct appFiles( required string template, required string name )`

The files of the app itself, the same for every target: the folders of the example (with the title and the semicolons
fixed), or the four files of the blank template.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `template` | `string` | yes | &mdash; | A template name that exists. |
| `name` | `string` | yes | &mdash; | The name of the app. |

- **Returns** A struct of relative path to the text of the file.


</div>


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


<div class="bx-filter-item" data-n="String startup( required string template )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String startup( required string template )`

The lines that a template adds to `main()` before the first screen: the dashboard starts its timer and the todo app reads
what it saved, as their examples do.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `template` | `string` | yes | &mdash; | The template name. |

- **Returns** The lines, each with its two tabs and a line break, or an empty string.


</div>


<div class="bx-filter-item" data-n="String applicationText( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String applicationText( required string name )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The name of the app. |

- **Returns** The text of Application.bx: the name of the application and a note about mappings and datasources


</div>


<div class="bx-filter-item" data-n="String launcherText( required string template, required string name, string target = &quot;native&quot;, string mapping )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String launcherText( required string template, required string name, string target = "native", string mapping )`

The Launcher.bx of both targets: one class with a `main( args )` that makes the app, runs the main view and prints the frame
of the memory engine. Only two lines differ. A native Launcher gives `Launch` no root (the classes have relative names) and
reads what `bxtui build` baked; a module Launcher gives it the module mapping (`bxModules.<name>`), because the classes of
a module are found through it, and has nothing baked.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `template` | `string` | yes | &mdash; | The template name. |
| `name` | `string` | yes | &mdash; | The name of the app. |
| `target` | `string` | no | `native` | native or module. |
| `mapping` | `string` | no | &mdash; | The mapping of the module, for the module target. |

- **Returns** The text of Launcher.bx, the entry of the project


</div>


<div class="bx-filter-item" data-n="String moduleConfigText( required string name, required string mapping )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String moduleConfigText( required string name, required string mapping )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The name of the app, for the comments. |
| `mapping` | `string` | yes | &mdash; | The mapping of the module: its name and the command that runs it. |

- **Returns** The text of ModuleConfig.bx: the descriptor BoxLang reads, and a `main( args )` that calls the Launcher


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


<div class="bx-filter-item" data-n="String moduleReadmeText( required string template, required string name, required string mapping )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String moduleReadmeText( required string template, required string name, required string mapping )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `template` | `string` | yes | &mdash; | The template name. |
| `name` | `string` | yes | &mdash; | The name of the app. |
| `mapping` | `string` | yes | &mdash; | The mapping of the module. |

- **Returns** The text of README.md of a module project


</div>


<div class="bx-filter-item" data-n="String moduleBoxJsonText( required string name, required string mapping, required string slug )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String moduleBoxJsonText( required string name, required string mapping, required string slug )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The name of the app. |
| `mapping` | `string` | yes | &mdash; | The mapping of the module. |
| `slug` | `string` | yes | &mdash; | The slug of the package. |

- **Returns** The text of box.json of a module project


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

