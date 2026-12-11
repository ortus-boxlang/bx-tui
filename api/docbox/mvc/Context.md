---
title: "Context"
summary: "The per-call object that handlers, components and views receive."
tags: [api, docbox]
---

# Context

`mvc.Context` &middot; Class

The per-call object that handlers, components and views receive. It gives plain references to the state and the
app, and the methods of design.md section 8 that M5 can serve. Windows, prompts, focus, the key registry and background
work arrive with M6 and M7.

The references are public keys: store, variables, properties, parent, environment. Read them like
context.store.state.title or context.variables.selected.

Example:

  function increment( context ) {
      context.model( "counter" ).increment();
      context.log( "now #context.model( 'counter' ).count()#" );
  }

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `owner` | `any` | &mdash; | The app. |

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

<div class="bx-filter-item" data-n="Any init( required Any app, any component )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( required Any app, any component )`

Create a context.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `app` | `Any` | yes | &mdash; | The App. |
| `component` | `any` | no | &mdash; | The Component this context is for, or leave out for the app level. |

- **Returns** The context.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any model( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any model( required string name )`

A model of the store.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The model name. |

- **Returns** The model.


</div>


<div class="bx-filter-item" data-n="Any getSetting( required string name, any default )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any getSetting( required string name, any default )`

A setting from config/Tui.bx.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The setting name. |
| `default` | `any` | no | &mdash; | The value when it is not set. |

- **Returns** The value.


</div>


<div class="bx-filter-item" data-n="Any quit()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any quit()`

Stop the run loop.


</div>


<div class="bx-filter-item" data-n="Any exit( required numeric code )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any exit( required numeric code )`

Stop the run loop with an exit code.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `code` | `numeric` | yes | &mdash; | The code. The run result carries it. |


</div>


<div class="bx-filter-item" data-n="Any redraw()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any redraw()`

Draw a new frame on the next loop, even when nothing changed.


</div>


<div class="bx-filter-item" data-n="Any emit( required string name, struct data = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any emit( required string name, struct data = {} )`

Tell the parent component. At the app level the app events get it.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The event name. |
| `data` | `struct` | no | `{}` | A struct. |


</div>


<div class="bx-filter-item" data-n="Any announce( required string name, struct data = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any announce( required string name, struct data = {} )`

Tell the whole app.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The event name. |
| `data` | `struct` | no | `{}` | A struct. |


</div>


<div class="bx-filter-item" data-n="Any on( required string name, required Any handler )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any on( required string name, required Any handler )`

Listen for an app wide event.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The event name. |
| `handler` | `Any` | yes | &mdash; | A function that takes the data struct. |

- **Returns** A handle.


</div>


<div class="bx-filter-item" data-n="Any size()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any size()`

The terminal size.

- **Returns** A Size.


</div>


<div class="bx-filter-item" data-n="Any capabilities()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any capabilities()`

What the terminal can do.

- **Returns** The capabilities struct of the engine.


</div>


<div class="bx-filter-item" data-n="Any engine()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any engine()`

The engine.

- **Returns** The Engine.


</div>


<div class="bx-filter-item" data-n="Any theme()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any theme()`

The current Theme.

- **Returns** A Theme.


</div>


<div class="bx-filter-item" data-n="Any themeName()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any themeName()`

The name of the current theme.

- **Returns** A theme name.


</div>


<div class="bx-filter-item" data-n="Any themeNames()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any themeNames()`

The names of the registered themes, sorted. The default theme and the files of the app themes folder.

- **Returns** An array of names.


</div>


<div class="bx-filter-item" data-n="Any setTheme( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any setTheme( required string name )`

Change the theme and announce theme.changed.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The theme name. |

- **@throws** UnknownTheme When no theme has that name.


</div>


<div class="bx-filter-item" data-n="Any after( required numeric milliseconds, required Any handler )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any after( required numeric milliseconds, required Any handler )`

Run a function once after a delay.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `milliseconds` | `numeric` | yes | &mdash; | The delay. |
| `handler` | `Any` | yes | &mdash; | A function with no arguments. |

- **Returns** A handle.


</div>


<div class="bx-filter-item" data-n="Any every( required numeric milliseconds, required Any handler )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any every( required numeric milliseconds, required Any handler )`

Run a function again and again.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `milliseconds` | `numeric` | yes | &mdash; | The time between runs. |
| `handler` | `Any` | yes | &mdash; | A function with no arguments. |

- **Returns** A handle.


</div>


<div class="bx-filter-item" data-n="Any cancel( required numeric handle )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any cancel( required numeric handle )`

Stop a timer.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `handle` | `numeric` | yes | &mdash; | The handle after() or every() returned. |


</div>


<div class="bx-filter-item" data-n="Any openWindow( required struct definition )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any openWindow( required struct definition )`

Opens a window. See Windows.open() for the definition.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `definition` | `struct` | yes | &mdash; | kind, title, width, height, x, y, content, duration. |


</div>


<div class="bx-filter-item" data-n="Any closeWindow( string id )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any closeWindow( string id )`

Closes a window. Without an id the top window closes.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `id` | `string` | no | &mdash; | The window id. |


</div>


<div class="bx-filter-item" data-n="Any toast( required string message, string level = &quot;info&quot;, numeric duration = 3000 )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any toast( required string message, string level = "info", numeric duration = 3000 )`

Shows a message that goes away by itself.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `message` | `string` | yes | &mdash; | The text. |
| `level` | `string` | no | `info` | info, warn or error. |
| `duration` | `numeric` | no | `3000` | How long it stays, in milliseconds. Defaults to 3000. |


</div>


<div class="bx-filter-item" data-n="Any confirm( required string message, required Any yes, any no )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any confirm( required string message, required Any yes, any no )`

Asks a yes or no question in a modal.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `message` | `string` | yes | &mdash; | The question. |
| `yes` | `Any` | yes | &mdash; | A function( context ) to run on yes. |
| `no` | `any` | no | &mdash; | A function( context ) to run on no. Optional. |


</div>


<div class="bx-filter-item" data-n="Any app()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any app()`

The App itself, for the classes that take one, such as Wizard.open().


</div>


<div class="bx-filter-item" data-n="Any save( string folder )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any save( string folder )`

Saves the key bindings and the theme name of the app. See App.save().

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `folder` | `string` | no | &mdash; | The folder. Defaults to the config folder of the app. |

- **Returns** The path of the file.


</div>


<div class="bx-filter-item" data-n="Any load( string folder )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any load( string folder )`

Loads the saved key bindings and theme name. See App.load().

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `folder` | `string` | no | &mdash; | The folder. Defaults to the config folder of the app. |

- **Returns** True when a file was read.


</div>


<div class="bx-filter-item" data-n="Any palette()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any palette()`

Opens the command palette.


</div>


<div class="bx-filter-item" data-n="Any keys()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any keys()`

The key binding registry.


</div>


<div class="bx-filter-item" data-n="Any runAction( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any runAction( required string name )`

Run an action by name, as a key press would.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The action: "handler.method" or "app.quit". |


</div>


<div class="bx-filter-item" data-n="Any event()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any event()`

The action that a control answered with and that led to this call: { name, value, target }. It is how a handler
learns the value of an input or the row that was chosen.


</div>


<div class="bx-filter-item" data-n="Any log( required string message )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any log( required string message )`

Write a line to the app log. It goes to memory, never to the terminal, and App.logLines() reads it.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `message` | `string` | yes | &mdash; | The text. |


</div>


<div class="bx-filter-item" data-n="Any debug( required string message )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any debug( required string message )`

Write a debug line. It is kept only when the debug setting is true.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `message` | `string` | yes | &mdash; | The text. |


</div>



</div>


</div>

