---
title: "ViewRenderer"
summary: "Runs the templates of an app and gives back the elements they build."
tags: [api, docbox]
---

# ViewRenderer

`mvc.ViewRenderer` &middot; Class

Runs the templates of an app and gives back the elements they build. A view, a component and a layout are all
.bxm files in the folders views/, components/ and layouts/ of the app.

A template is not run as written. ViewCompiler turns it into a plain template, which is written to a cache folder
under the temp folder and included by a path relative to this class, which both BoxLang and MatchBox accept. While it
runs, request.bxtui holds the view scope (store, models, context ...), the root collector that top level tags add to,
and the elements a <bx:slot /> tag shows.

  renderer = new ViewRenderer( app, "/path/to/app" );
  elements = renderer.render( "views", "main", renderer.scope() );

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `owner` | `any` | &mdash; | The App, for the store, the context and the settings. |
| `base` | `string` | &mdash; | The folder of the app on disk. |
| `cacheFolder` | `string` | &mdash; | The folder the compiled templates are written to. |
| `compiledFiles` | `struct` | &mdash; | What was compiled: file to { stamp, path }. |
| `instances` | `struct` | &mdash; | The component instances, by name and id. |
| `scopeNames` | `array` | &mdash; | The names of the view scope. |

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

<div class="bx-filter-item" data-n="Any init( any app, required string directory )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( any app, required string directory )`

Create a renderer.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `app` | `any` | no | &mdash; | The App. Optional: without it the scope has only what render() is given. |
| `directory` | `string` | yes | &mdash; | The folder of the app. |

- **Returns** The renderer.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any locate( required string kind, required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any locate( required string kind, required string name )`

The file of a template, or an empty string when there is none.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `kind` | `string` | yes | &mdash; | views, components or layouts. |
| `name` | `string` | yes | &mdash; | The template name, such as main or forms/login. |

- **Returns** The path on disk.


</div>


<div class="bx-filter-item" data-n="Any names( required string kind )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any names( required string kind )`

The names of the templates of a kind, sorted.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `kind` | `string` | yes | &mdash; | views, components or layouts. |

- **Returns** An array of names.


</div>


<div class="bx-filter-item" data-n="Any scope()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any scope()`

The scope templates see: the store state, the models, the context and the settings of the app.

- **Returns** A struct.


</div>


<div class="bx-filter-item" data-n="Any render( required string kind, required string name, required struct scope, array slot = [] )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any render( required string kind, required string name, required struct scope, array slot = [] )`

Run a template and give the elements its tags built.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `kind` | `string` | yes | &mdash; | views, components or layouts. |
| `name` | `string` | yes | &mdash; | The template name. |
| `scope` | `struct` | yes | &mdash; | The view scope. See scope(). |
| `slot` | `array` | no | `[]` | The elements a <bx:slot /> tag in the template shows. |

- **Returns** An array of elements.
- **@throws** ViewNotFound When there is no such template.


</div>


<div class="bx-filter-item" data-n="Any component( required string name, required struct properties, array children = [] )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any component( required string name, required struct properties, array children = [] )`

Render a component with its properties. Its state is kept between frames for the same name and id.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The component name, a file in components/. |
| `properties` | `struct` | yes | &mdash; | The attributes of the tag. |
| `children` | `array` | no | `[]` | The elements in the body of the tag, shown by <bx:slot /> in the component. |

- **Returns** An array of elements.


</div>


<div class="bx-filter-item" data-n="Any layout( required string name, required array content, required struct scope )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any layout( required string name, required array content, required struct scope )`

Put the elements of a view in a layout. The layout template shows them where it has a <bx:slot /> tag.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The layout name, a file in layouts/. |
| `content` | `array` | yes | &mdash; | The elements of the view. |
| `scope` | `struct` | yes | &mdash; | The view scope. |

- **Returns** An array of elements.


</div>


<div class="bx-filter-item" data-n="Any reset()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any reset()`

Forget what was compiled, so the next render reads the files again.


</div>


<div class="bx-filter-item" data-n="Any files()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any files()`

The files of the templates that were used, for the hot reload to watch.

- **Returns** An array of paths.


</div>


<div class="bx-filter-item" data-n="Any stampOf( required string file )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any stampOf( required string file )`

A value that changes when a file is saved: its modified time, which both runtimes give in a directory listing.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `file` | `string` | yes | &mdash; | The file. |

- **Returns** Text.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any slashes( required string path )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any slashes( required string path )`

A path with forward slashes.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `path` | `string` | yes | &mdash; | A path. |

- **Returns** The path.


</div>


<div class="bx-filter-item" data-n="Any compiled( required string file )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any compiled( required string file )`

Compile a template file if it changed and give the path to include, relative to this class.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `file` | `string` | yes | &mdash; | The template on disk. |

- **Returns** A relative path.


</div>


<div class="bx-filter-item" data-n="Any relative( required string from, required string to )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any relative( required string from, required string to )`

The path from a folder to a file, with ../ where the file is outside the folder.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `from` | `string` | yes | &mdash; | The folder, ending in a slash. |
| `to` | `string` | yes | &mdash; | The file. |

- **Returns** A relative path.


</div>


<div class="bx-filter-item" data-n="Any run( required string bxtuiPath, required struct scope, required array slot )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any run( required string bxtuiPath, required struct scope, required array slot )`

Include a compiled template with a scope and collect what its tags build.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `bxtuiPath` | `string` | yes | &mdash; | The relative path of the template. |
| `scope` | `struct` | yes | &mdash; | The view scope. |
| `slot` | `array` | yes | &mdash; | The elements a slot tag shows. |

- **Returns** An array of elements.


</div>



</div>


</div>

