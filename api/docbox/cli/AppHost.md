---
title: "AppHost"
summary: "Finds the app inside a folder and makes an `App` of it, wherever the folder is."
tags: [api, docbox]
---

# AppHost

`cli.AppHost` &middot; Class

Finds the app inside a folder and makes an `App` of it, wherever the folder is. The runtime finds the classes of an app by
a dotted path (`app.config.Tui`), so this class registers the folder as a mapping with a name of its own and gives the
`App` that name as its root. The command line uses it for `run`, `lint`, `actions`, `test` and `record`, and a spec of your
own app can use it too:

  var app = new bxModules.bxtui.cli.AppHost().make( projectFolder, { engine : "memory", width : 72, height : 22 } )

A project folder holds the app folders (`config/Tui.bx`, `models/`, `handlers/`, `views/` ...) directly in it, next to
`Application.bx`, `Launcher.bx`, `tests/` and `box.json`, as `bxtui new` writes them and as the examples of this repository
are. The `Launcher.bx` finds its own folder, so the app has no dotted path of its own: this class gives it one for the
commands that run it in the process of the command line.

Every folder keeps one mapping for the life of the process, because the runtime keeps the classes it found under a
mapping name and would keep serving the old ones if the name pointed somewhere else.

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

<div class="bx-filter-item" data-n="String find( required string folder )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String find( required string folder )`

The folder that holds the app: the project folder itself.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `folder` | `string` | yes | &mdash; | A project folder, as an absolute path. |

- **Returns** The absolute path with forward slashes and no trailing slash, or an empty string when there is no app.


</div>


<div class="bx-filter-item" data-n="String mount( required string appFolder )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String mount( required string appFolder )`

Registers the app folder as a mapping and gives the dotted root of it. The root is the name of the project folder
(the app name, which `App` uses for the folder of its saved keys and theme), made safe to use in a dotted path. A
second folder with the same name gets a short hash as well, so the two never share a name.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `appFolder` | `string` | yes | &mdash; | The folder that holds config, models, handlers and views. |

- **Returns** The root to give to `App`, such as habits.


</div>


<div class="bx-filter-item" data-n="Any make( required string folder, struct options = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any make( required string folder, struct options = {} )`

Makes the app of a project folder.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `folder` | `string` | yes | &mdash; | A project folder, as an absolute path. |
| `options` | `struct` | no | `{}` | The options of `App`: engine, width, height, environment, tui and the rest. `directory` is set here. |

- **Returns** An App.
- **@throws** BxTui.NoApp When the folder holds no app.


</div>



</div>


</div>

