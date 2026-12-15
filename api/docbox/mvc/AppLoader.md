---
title: "AppLoader"
summary: "Reads an app folder into a struct."
tags: [api, docbox]
---

# AppLoader

`mvc.AppLoader` &middot; Class

Reads an app folder into a struct. The folder follows the conventions in docs/guides/conventions.md:
config/Tui.bx, models/, handlers/ and the folders for views, components, layouts, themes and extensions.

The loader only reads and builds objects. It does not start a terminal.

A native binary has no folder to scan: it is given a manifest (see Baker) with the names that a scan would find, and
a factory that creates the classes. Then nothing is scanned.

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

<div class="bx-filter-item" data-n="Any load( required string root, string directory, string environment, any factory, any manifest )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any load( required string root, string directory, string environment, any factory, any manifest )`

Loads the app at a dotted path.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `root` | `string` | yes | &mdash; | The dotted path the runtime resolves, such as src.test.resources.demoapp. Empty for an app whose folders are next to the              file that starts it (a `Launcher.bx`): then the classes are reached by a relative path such as config.Tui. |
| `directory` | `string` | no | &mdash; | The folder on disk. Defaults to the folder the root maps to. |
| `environment` | `string` | no | &mdash; | The environment name to use. Defaults to the first environment whose pattern matches the ENVIRONMENT variable, then the host name. |
| `factory` | `any` | no | &mdash; | A function( dottedClassName ) that returns a new instance. Defaults to a dynamic new. MatchBox only creates classes it has seen              at compile time, so a MatchBox app passes a factory that names its classes (see docs/guides/conventions.md). |
| `manifest` | `any` | no | &mdash; | The names a scan of the folder would find, written by Baker: config (true when there is a config/Tui.bx), models and              handlers (class names) and folders (the template, theme and extension names). With it nothing is scanned. |

- **Returns** A struct with root, directory, settings, theme, keymap, labels, environment, models, handlers and folders.
- **@throws** AppNotFound When the folder does not exist.


</div>


<div class="bx-filter-item" data-n="Any className( required string root, required string path )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any className( required string root, required string path )`

The dotted name of a class of the app: the root and the path inside the app. An app with no root (its folders are next to
the file that starts it) has relative names such as config.Tui.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `root` | `string` | yes | &mdash; | The dotted root of the app, or an empty string. |
| `path` | `string` | yes | &mdash; | The path inside the app, such as config.Tui or models.Counter. |

- **Returns** The class name.


</div>


<div class="bx-filter-item" data-n="Any canonical( required string shortcut )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any canonical( required string shortcut )`

The canonical form of a keymap shortcut, so ctrl+s and Ctrl+S meet the same event.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `shortcut` | `string` | yes | &mdash; | A shortcut such as ctrl+s. |


</div>


<div class="bx-filter-item" data-n="Any pickEnvironment( required struct environments, string given )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any pickEnvironment( required struct environments, string given )`

Picks the first environment whose pattern matches. A name given in options wins.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `environments` | `struct` | yes | &mdash; | A struct of environment name to regular expression. |
| `given` | `string` | no | &mdash; | A name from the options, or empty. |


</div>


<div class="bx-filter-item" data-n="Any configFolder( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any configFolder( required string name )`

The folder where an app keeps its saved keys and theme: ~/.config/name on Linux and macOS, AppData on Windows.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The app name. |


</div>


<div class="bx-filter-item" data-n="Any callByName( required Any target, required string name, array args = [] )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any callByName( required Any target, required string name, array args = [] )`

Calls a method by name. BoxLang and MatchBox both have invoke() for an instance.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `target` | `Any` | yes | &mdash; | The object. |
| `name` | `string` | yes | &mdash; | The method name. |
| `args` | `array` | no | `[]` | The arguments. |


</div>


<div class="bx-filter-item" data-n="Any classNames( required string folder )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any classNames( required string folder )`

The class names in a folder on disk: the .bx file names without the extension, sorted. A missing folder gives an empty array. This is the scan
a baked app does not make.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `folder` | `string` | yes | &mdash; | The folder on disk. |


</div>


<div class="bx-filter-item" data-n="Any callByName( required Any target, required string name, array args = [] )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any callByName( required Any target, required string name, array args = [] )`

Calls a method by name. BoxLang and MatchBox both have invoke() for an instance.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `target` | `Any` | yes | &mdash; | The object. |
| `name` | `string` | yes | &mdash; | The method name. |
| `args` | `array` | no | `[]` | The arguments. |


</div>


<div class="bx-filter-item" data-n="Any pickEnvironment( required struct environments, string given )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any pickEnvironment( required struct environments, string given )`

Picks the first environment whose pattern matches. A name given in options wins.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `environments` | `struct` | yes | &mdash; | A struct of environment name to regular expression. |
| `given` | `string` | no | &mdash; | A name from the options, or empty. |


</div>


<div class="bx-filter-item" data-n="Any load( required string root, string directory, string environment, any factory, any manifest )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any load( required string root, string directory, string environment, any factory, any manifest )`

Loads the app at a dotted path.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `root` | `string` | yes | &mdash; | The dotted path the runtime resolves, such as src.test.resources.demoapp. Empty for an app whose folders are next to the              file that starts it (a `Launcher.bx`): then the classes are reached by a relative path such as config.Tui. |
| `directory` | `string` | no | &mdash; | The folder on disk. Defaults to the folder the root maps to. |
| `environment` | `string` | no | &mdash; | The environment name to use. Defaults to the first environment whose pattern matches the ENVIRONMENT variable, then the host name. |
| `factory` | `any` | no | &mdash; | A function( dottedClassName ) that returns a new instance. Defaults to a dynamic new. MatchBox only creates classes it has seen              at compile time, so a MatchBox app passes a factory that names its classes (see docs/guides/conventions.md). |
| `manifest` | `any` | no | &mdash; | The names a scan of the folder would find, written by Baker: config (true when there is a config/Tui.bx), models and              handlers (class names) and folders (the template, theme and extension names). With it nothing is scanned. |

- **Returns** A struct with root, directory, settings, theme, keymap, labels, environment, models, handlers and folders.
- **@throws** AppNotFound When the folder does not exist.


</div>


<div class="bx-filter-item" data-n="Any canonical( required string shortcut )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any canonical( required string shortcut )`

The canonical form of a keymap shortcut, so ctrl+s and Ctrl+S meet the same event.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `shortcut` | `string` | yes | &mdash; | A shortcut such as ctrl+s. |


</div>


<div class="bx-filter-item" data-n="Any classNames( required string folder )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any classNames( required string folder )`

The class names in a folder on disk: the .bx file names without the extension, sorted. A missing folder gives an empty array. This is the scan
a baked app does not make.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `folder` | `string` | yes | &mdash; | The folder on disk. |


</div>


<div class="bx-filter-item" data-n="Any className( required string root, required string path )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any className( required string root, required string path )`

The dotted name of a class of the app: the root and the path inside the app. An app with no root (its folders are next to
the file that starts it) has relative names such as config.Tui.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `root` | `string` | yes | &mdash; | The dotted root of the app, or an empty string. |
| `path` | `string` | yes | &mdash; | The path inside the app, such as config.Tui or models.Counter. |

- **Returns** The class name.


</div>


<div class="bx-filter-item" data-n="Any configFolder( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any configFolder( required string name )`

The folder where an app keeps its saved keys and theme: ~/.config/name on Linux and macOS, AppData on Windows.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The app name. |


</div>



</div>


</div>

