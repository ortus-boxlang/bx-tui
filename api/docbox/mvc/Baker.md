---
title: "Baker"
summary: "The build step that prepares an app for a native binary."
tags: [api, docbox]
---

# Baker

`mvc.Baker` &middot; Class

The build step that prepares an app for a native binary. A native binary has no parser and no compiler, and it carries
no app folder. So everything the JVM does while it runs is done once, here, at build time. The baker reads the app
folder and writes a build folder inside it (baked/ by default):

  + views/, components/ and layouts/  the templates after ViewCompiler: plain .bxm files that the MatchBox build packs.
  + resources/<app path>/themes/      the theme JSON files, which the binary reads at run time through its resources.
  + Baked.bx                          manifest(), the names a scan of the folder would find, and factory( className ), a
                                      switch of literal new calls, so the classes are compiled into the binary.

The entry script of the binary passes both to the App, and the build packs the folder of the entry script and the resources:

  import examples.bxtop.baked.Baked;
  app = new bxModules.bxtui.mvc.App( "examples.bxtop", { factory : Baked::factory, manifest : Baked::manifest() } );

  matchbox --target native --module src/main/bx --resources examples/bxtop/baked/resources examples/bxtop/run-native.bxs

The output is generated. Keep it out of git. Run the baker again after every change of a view, a layout, a component, a
theme, a model or a handler. See docs/guides/native-binaries.md.

  report = new Baker( "examples.bxtop", "/path/to/examples/bxtop" ).bake();
  report.views;   // [ "main" ]

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `root` | `string` | &mdash; | The dotted path of the app, such as examples.bxtop. Empty for an app that sits next to its Launcher.bx. |
| `directory` | `string` | &mdash; | The app folder. |
| `build` | `string` | &mdash; | The name of the build folder inside the app folder. |
| `includePath` | `string` | &mdash; | The path the baked templates are included by, such as /examples/bxtop/baked: a path under the working folder of the build. |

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

<div class="bx-filter-item" data-n="Any init( required string root, required string directory, string build = &quot;baked&quot;, string include )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( required string root, required string directory, string build = "baked", string include )`

Create a baker.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `root` | `string` | yes | &mdash; | The dotted path of the app, or an empty string for an app that sits next to its Launcher.bx (its classes have relative names). |
| `directory` | `string` | yes | &mdash; | The app folder. |
| `build` | `string` | no | `baked` | The name of the build folder inside the app folder. |
| `include` | `string` | no | &mdash; | The path the baked templates are included by. Defaults to the build folder as a path under the working folder,            which is what / stands for in a program run from source and in a MatchBox build, such as /examples/bxtop/baked            when the baker and the build run in the root of the repository. Give it when the build folder is not under the            working folder. |

- **Returns** The baker.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any bake()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any bake()`

Bake the app. The build folder is emptied first, so a view that was deleted is gone from the next binary.

- **Returns** A struct with the names that were baked (views, components, layouts, themes, models, handlers), out (the build folder) and manifest (what Baked.bx returns).
- **@throws** IncludePathUnknown When no include path was given and the build folder is not under the working folder.


</div>


<div class="bx-filter-item" data-n="Any out()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any out()`

The build folder.

- **Returns** The path.


</div>


<div class="bx-filter-item" data-n="Any resourcesFolder()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any resourcesFolder()`

The folder to give the MatchBox build as --resources.

- **Returns** The path.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any underWorkingFolder( required string folder )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any underWorkingFolder( required string folder )`

The path of a folder under the working folder, which is how an include reaches it (/ is the working folder, in a program
run from source and in a MatchBox native build, which keys the templates it packs the same way).

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `folder` | `string` | yes | &mdash; | The folder. |

- **Returns** The rooted path, such as /examples/bxtop/baked.
- **@throws** IncludePathUnknown When the folder is not under the working folder.


</div>


<div class="bx-filter-item" data-n="Any bakeTemplates( required string kind )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any bakeTemplates( required string kind )`

Compile the templates of one kind and write them under the build folder.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `kind` | `string` | yes | &mdash; | views, components or layouts. |

- **Returns** The template names, sorted. A template in a subfolder has a dotted name.


</div>


<div class="bx-filter-item" data-n="Any bakeThemes()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any bakeThemes()`

Copy the theme files to where the resources of the binary are taken from.

- **Returns** The file names without .json, sorted.


</div>


<div class="bx-filter-item" data-n="Any writeBaked( required struct report )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any writeBaked( required struct report )`

Write Baked.bx: the manifest and the class factory.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `report` | `struct` | yes | &mdash; | What was baked. |


</div>



</div>


</div>

