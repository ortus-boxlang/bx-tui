---
title: "Launch"
summary: "Makes the `App` for the `Launcher.bx` of a project."
tags: [api, docbox]
---

# Launch

`mvc.Launch` &middot; Class

Makes the `App` for the `Launcher.bx` of a project. The `Launcher.bx` sits in the project folder, next to `config/`,
`models/`, `handlers/` and `views/`, so the app has no dotted root: its classes are reached by a path relative to the
Launcher (`config.Tui`, `models.Counter`). That works the same when the Launcher runs interpreted on the BoxLang JVM, and
in a native binary built by `bxtui build` with [MatchBox](https://matchbox.boxlang.io) (RUST).

  class {
      function main( args ) {
          var launch = new bxModules.bxtui.mvc.Launch( getDirectoryFromPath( getCurrentTemplatePath() ), "habits", bakedApp() )
          var app = launch.make()
          app.run( "main" )
          launch.show( app )
      }
  }

What it decides, so a `Launcher.bx` stays short:

- the engine and debug mode come from the environment variables `BXTUI_ENGINE` and `BXTUI_DEBUG`, which `bxtui run` sets
- the classes come from the baked factory when `bxtui build` made one, and from the folder otherwise
- without a terminal the memory engine draws one frame, which `show()` prints

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `directory` | `string` | &mdash; | The folder of the Launcher.bx, which is the folder of the app. |
| `appName` | `string` | &mdash; | The name of the app: the folder of its saved keys and theme is named after it. |
| `root` | `string` | &mdash; | The dotted root of the app: empty for a native Launcher (relative class names), `bxModules.<name>` for the Launcher of a module. |
| `baked` | `struct` | &mdash; | The baked app of a native build, a struct { factory, manifest }, or an empty struct when the app runs from its folder. |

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

<div class="bx-filter-item" data-n="Any init( required string directory, required string name, struct baked = {}, string root )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( required string directory, required string name, struct baked = {}, string root )`

Create the helper of a Launcher.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `directory` | `string` | yes | &mdash; | The folder of the Launcher.bx: `getDirectoryFromPath( getCurrentTemplatePath() )` in it. |
| `name` | `string` | yes | &mdash; | The name of the app. |
| `baked` | `struct` | no | `{}` | A struct { factory, manifest } from the baked app of a native build, or an empty struct to run from the folder. Without a manifest the folder is scanned. |
| `root` | `string` | no | &mdash; | The dotted root of the app. Empty (the default) when the app folders sit next to the Launcher.bx and the classes have relative names, as in a native binary. The Launcher.bx of a module gives `bxModules.<name>`: the runtime maps every module to that name, so the classes of the app are found through it whatever the working folder is. |

- **Returns** The helper.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Struct options( struct more = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct options( struct more = {} )`

The options an `App` is made with for this Launcher: the engine and debug mode of the environment, the folder and name of
the app, and the baked factory and manifest when there are any.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `more` | `struct` | no | `{}` | Options that win over these, such as width and height. |

- **Returns** A struct of App options.


</div>


<div class="bx-filter-item" data-n="Any make( struct more = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any make( struct more = {} )`

Makes the app. Nothing is drawn yet.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `more` | `struct` | no | `{}` | Options that win over the ones of the environment, such as width and height. |

- **Returns** An App.


</div>


<div class="bx-filter-item" data-n="Any show( required Any app )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any show( required Any app )`

Prints the frame the memory engine drew. Without a terminal (a pipe, CI) the app draws one frame on the memory engine and
has nothing else to show it with; on a terminal this does nothing.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `app` | `Any` | yes | &mdash; | The app that ran. |


</div>



</div>


</div>

