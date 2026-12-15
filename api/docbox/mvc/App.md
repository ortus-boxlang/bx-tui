---
title: "App"
summary: "A running app: the loaded conventions, the store, the handlers, the context and the terminal session."
tags: [api, docbox]
---

# App

`mvc.App` &middot; Class

A running app: the loaded conventions, the store, the handlers, the context and the terminal session.

<pre>
app = new bxModules.bxtui.mvc.App( "myapp", { engine : "memory" } );
app.run( ( frame, context ) => { ... } );
</pre>

Keys in the keymap run actions. An action is "handler.method", such as counter.increment, or one of the built in
actions app.quit and app.redraw. The method is called with the context.

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `loaded` | `struct` | &mdash; | What the AppLoader read from the app folder: directory, settings, theme, keymap, models and handlers. |
| `storeInstance` | `any` | &mdash; | The Store with the models. |
| `eventsInstance` | `any` | &mdash; | The Events bus. |
| `timersInstance` | `any` | &mdash; | The Timers the run loop drives. |
| `themesInstance` | `any` | &mdash; | The Themes registered for this app. |
| `assetSet` | `any` | &mdash; | The Assets the app reads its small files from: its folder on disk, or the resources of a native binary. |
| `session` | `any` | &mdash; | The Tui session the app draws and reads input through. |
| `appName` | `string` | &mdash; | The name given in the options, or an empty string. |
| `activeTheme` | `string` | &mdash; | The name of the theme in use. |
| `quitCode` | `numeric` | &mdash; | The exit code requested by quit() or exit(). |
| `quitting` | `boolean` | &mdash; | True once a quit was requested, so the run loop stops. |
| `entries` | `array` | &mdash; | The notes kept by log() and debug(), each a struct { level, message }. |
| `contextInstance` | `any` | &mdash; | The Context handed to handlers and views. |
| `registry` | `any` | &mdash; | The Actions registry. |
| `keyRegistry` | `any` | &mdash; | The Keymap with the key bindings. |
| `windowManager` | `any` | &mdash; | The Windows manager. |
| `paletteState` | `any` | &mdash; | The Palette while the command palette is open, otherwise null. |
| `paletteWindow` | `string` | &mdash; | The id of the window the palette is shown in, or an empty string. |
| `viewRenderer` | `any` | &mdash; | The ViewRenderer that builds the element tree of a view. |
| `viewClosures` | `struct` | &mdash; | The views registered with view(), by name. |
| `viewName` | `string` | &mdash; | The name of the view the app is running. |
| `viewInteraction` | `any` | &mdash; | The Interaction of the view, which holds focus and control state between frames. |
| `layoutName` | `string` | &mdash; | The name of the layout that wraps the view, or an empty string. |
| `lastAction` | `struct` | &mdash; | The last action a control gave, as a struct { name, value, target }. |
| `debugShown` | `boolean` | &mdash; | True while the debug overlay is drawn. |
| `reloader` | `any` | &mdash; | The Reloader that watches the view files in debug mode. |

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

<div class="bx-filter-item" data-n="Any init( required string root, struct options = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( required string root, struct options = {} )`

Loads the app and builds everything it needs. Nothing is drawn yet.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `root` | `string` | yes | &mdash; | The dotted path of the app folder, or an empty string when the folders of the app are next to the Launcher.bx that starts it (the classes then have relative names, see Launch). |
| `options` | `struct` | no | `{}` | name (the name of the app, which names the folder of the saved keys; default: the last part of the root), directory (folder on disk), environment (name), factory (see AppLoader), manifest (a baked app, see Baker), resources (an object that serves the resources instead of the resource functions, see Assets), engine, width, height and mode for the tui() session, tui (a ready session to use instead). |


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any view( required string name, required Any fn )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any view( required string name, required Any fn )`

Registers a view as a function, or reads a view by name. A view is a template in views/ or a function that gets the
ui builder and returns the elements, such as ( ui ) => ui.panel( "Load", () => ui.gauge( 42 ) ). A function with
the name of a template wins.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The view name. |
| `fn` | `Any` | yes | &mdash; | A function( ui ). |


</div>


<div class="bx-filter-item" data-n="Any views()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any views()`

The names of the views: the registered functions and the templates in views/.


</div>


<div class="bx-filter-item" data-n="Any layout( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any layout( required string name )`

Sets the layout that frames every view: a template in layouts/ with a <bx:slot /> tag where the view goes. The
layout setting of config/Tui.bx is the start value. An empty name means no layout.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The layout name. |


</div>


<div class="bx-filter-item" data-n="Any renderer()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any renderer()`

The renderer of the templates of the app.


</div>


<div class="bx-filter-item" data-n="Any buildView( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any buildView( required string name )`

Builds the element tree of a view by name, with the layout around it.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The view name. |

- **Returns** One element.
- **@throws** ViewNotFound When there is no function or template of that name.


</div>


<div class="bx-filter-item" data-n="Any drawView( required Any frame )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any drawView( required Any frame )`

Draws the current view into a frame. The tree is built again when the store changed, so the state of the controls
(focus, text typed, scroll) is kept by element id.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `frame` | `Any` | yes | &mdash; | The frame Buffer. |


</div>


<div class="bx-filter-item" data-n="Any interaction()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any interaction()`

The Interaction of the current view: its focus and control state. Null until the first frame.


</div>


<div class="bx-filter-item" data-n="Any lastEvent()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any lastEvent()`

The last action a control answered with, for context.event().


</div>


<div class="bx-filter-item" data-n="Any fire( required Any action, required Any interaction )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any fire( required Any action, required Any interaction )`

Runs the handler of an element for an action: the attribute on plus the action name, such as onclick, which is an
action name or a function( action ). A change also finds onselect, which is what lists and tables are asked for.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `action` | `Any` | yes | &mdash; | A struct { name, value, target }. |
| `interaction` | `Any` | yes | &mdash; | The Interaction that answered. |

- **Returns** True when a handler ran.


</div>


<div class="bx-filter-item" data-n="Any store()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any store()`

The store of models and plain state.


</div>


<div class="bx-filter-item" data-n="Any environment()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any environment()`

The name of the environment that matched, or an empty string.


</div>


<div class="bx-filter-item" data-n="Any settings()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any settings()`

The settings from config/Tui.bx with the environment overrides applied.


</div>


<div class="bx-filter-item" data-n="Any keys()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any keys()`

The key binding registry. config/Tui.bx keymap entries are bound in the global scope.


</div>


<div class="bx-filter-item" data-n="Any bind( required string keys, required string action, string scope = &quot;global&quot; )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any bind( required string keys, required string action, string scope = "global" )`

Binds keys to an action.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `keys` | `string` | yes | &mdash; | A key such as ctrl+k or a chord such as "g g". |
| `action` | `string` | yes | &mdash; | The action name. |
| `scope` | `string` | no | `global` | global, window:name or component:id. |


</div>


<div class="bx-filter-item" data-n="Any handlers()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any handlers()`

The loaded handlers by lower case name.


</div>


<div class="bx-filter-item" data-n="Any folders()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any folders()`

The folders the loader listed for later milestones.


</div>


<div class="bx-filter-item" data-n="Any events()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any events()`

The app wide event registry.


</div>


<div class="bx-filter-item" data-n="Any timers()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any timers()`

The timers the run loop drives.


</div>


<div class="bx-filter-item" data-n="Any terminal()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any terminal()`

The terminal session.


</div>


<div class="bx-filter-item" data-n="Any themes()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any themes()`

The theme registry.


</div>


<div class="bx-filter-item" data-n="Any assets()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any assets()`

Where the app reads its small files from.

- **Returns** An Assets.


</div>


<div class="bx-filter-item" data-n="Any themeFiles()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any themeFiles()`

The theme files of the app (the themes/ folder).

- **Returns** A ThemeFiles.


</div>


<div class="bx-filter-item" data-n="Any themeFileProblems()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any themeFileProblems()`

The problems found while the theme files were loaded at start, one text per file that was skipped.

- **Returns** An array of texts.


</div>


<div class="bx-filter-item" data-n="Any themeName()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any themeName()`

The active theme name.


</div>


<div class="bx-filter-item" data-n="Any setThemeName( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any setThemeName( required string name )`

Switches the active theme name. Context.setTheme() checks the name first.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | A registered theme name. |


</div>


<div class="bx-filter-item" data-n="Any context()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any context()`

The shared context, for code outside a view.


</div>


<div class="bx-filter-item" data-n="Any requestQuit( numeric code = 0 )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any requestQuit( numeric code = 0 )`

Asks the run loop to stop after the current event.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `code` | `numeric` | no | `0` | The exit code. Zero means a normal quit. |


</div>


<div class="bx-filter-item" data-n="Any quitRequested()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any quitRequested()`

Whether a quit was requested.


</div>


<div class="bx-filter-item" data-n="Any exitCode()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any exitCode()`

The exit code that was asked for.


</div>


<div class="bx-filter-item" data-n="Any record( required string level, required string message )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any record( required string level, required string message )`

Notes a message from context.log() or context.debug(). Debug messages are only kept when the session has debug on.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `level` | `string` | yes | &mdash; | info or debug. |
| `message` | `string` | yes | &mdash; | The message. |


</div>


<div class="bx-filter-item" data-n="Any log()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any log()`

The messages recorded so far.


</div>


<div class="bx-filter-item" data-n="Any actions()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any actions()`

The action registry. Handler methods, the built in actions and anything added with action() are in it.


</div>


<div class="bx-filter-item" data-n="Any action( required string name, required struct definition )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any action( required string name, required struct definition )`

Adds or replaces an action.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The action name. |
| `definition` | `struct` | yes | &mdash; | A struct with run, and label, group, when. |


</div>


<div class="bx-filter-item" data-n="Any runAction( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any runAction( required string name )`

Runs an action: handler.method, app.quit, app.redraw or one added with action().

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The action name. |

- **Returns** True when it ran, false when its when condition said no.
- **@throws** UnknownAction When there is no such action. The message lists the actions.


</div>


<div class="bx-filter-item" data-n="Any reloader()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any reloader()`

The hot reloader. It only polls in debug mode, so without debug it is an inert one.

- **Returns** A Reloader.


</div>


<div class="bx-filter-item" data-n="Any debugShown()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any debugShown()`

Whether the debug overlay is shown. While it is, every pass draws, so new log lines show.

- **Returns** True when the overlay is shown.


</div>


<div class="bx-filter-item" data-n="Any toggleDebug()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any toggleDebug()`

Shows or hides the debug overlay: the last lines of the log along the bottom of the screen. Bound to f12 in debug mode.

- **Returns** True when the overlay is now shown.


</div>


<div class="bx-filter-item" data-n="Any drawOverlay( required Any frame )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any drawOverlay( required Any frame )`

Draws the debug overlay when it is on. The run loop calls it after the windows.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `frame` | `Any` | yes | &mdash; | The frame Buffer. |


</div>


<div class="bx-filter-item" data-n="Any name()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any name()`

The app name: the `name` option when it was given, else the last part of the root, in lower case. The title setting is for people.


</div>


<div class="bx-filter-item" data-n="Any save( string folder )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any save( string folder )`

Saves the key bindings and the theme name to tui.json in a folder.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `folder` | `string` | no | &mdash; | The folder. Defaults to the app's config folder. |

- **Returns** The path of the file.


</div>


<div class="bx-filter-item" data-n="Any load( string folder )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any load( string folder )`

Loads saved key bindings and the theme name when tui.json exists. The defaults from config/Tui.bx stay when it does not.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `folder` | `string` | no | &mdash; | The folder. Defaults to the app's config folder. |

- **Returns** True when a file was read.


</div>


<div class="bx-filter-item" data-n="Any windows()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any windows()`

The window manager.


</div>


<div class="bx-filter-item" data-n="Any openWindow( required struct definition )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any openWindow( required struct definition )`

Opens a window. See Windows.open() for the definition.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `definition` | `struct` | yes | &mdash; | kind, title, width, height, x, y, content, duration. |

- **Returns** The window id.


</div>


<div class="bx-filter-item" data-n="Any closeWindow( string id )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any closeWindow( string id )`

Closes a window and forgets the keys and actions that belonged to it. Without an id the top window closes.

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
| `level` | `string` | no | `info` | info, warn or error. Shown in the title. |
| `duration` | `numeric` | no | `3000` | How long it stays, in milliseconds. |


</div>


<div class="bx-filter-item" data-n="Any confirm( required string message, required Any yes, any no )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any confirm( required string message, required Any yes, any no )`

Asks a yes or no question in a modal. Enter or y answers yes, escape or n answers no.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `message` | `string` | yes | &mdash; | The question. |
| `yes` | `Any` | yes | &mdash; | A function( context ) to run on yes. |
| `no` | `any` | no | &mdash; | A function( context ) to run on no. Optional. |

- **Returns** The window id.


</div>


<div class="bx-filter-item" data-n="Any openPalette()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any openPalette()`

Opens the command palette.

- **Returns** The window id.


</div>


<div class="bx-filter-item" data-n="Any paletteContent()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any paletteContent()`

The element tree of the palette window.


</div>


<div class="bx-filter-item" data-n="Any handleEvent( required Any event )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any handleEvent( required Any event )`

Gives one event to the app: first the window manager, then the key bindings. While a palette is open it takes the
keys, and while a modal is open the global bindings are off.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `event` | `Any` | yes | &mdash; | An Event. |

- **Returns** True when something took the event.


</div>


<div class="bx-filter-item" data-n="Any dispatch( required Any event, array scopes = [&quot;global&quot;] )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any dispatch( required Any event, array scopes = ["global"] )`

Gives one event to the key bindings. A key whose bindings lead to an action runs it.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `event` | `Any` | yes | &mdash; | An Event. |
| `scopes` | `array` | no | `["global"]` | The active scopes, most specific first. |

- **Returns** True when an action was found for the keys, even when its when condition kept it from running.


</div>


<div class="bx-filter-item" data-n="Any run( required Any view )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any run( required Any view )`

Runs the app until a quit is requested, Ctrl+C is pressed or the engine has no more input.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `view` | `Any` | yes | &mdash; | A function( frame, context ) that draws the frame, or the name of a view (a template in views/ or a function       registered with view()): the app builds its elements, draws them and sends keys and mouse to the controls. |

- **Returns** A struct with frames, reason and exitCode.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any drainWindowActions()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any drainWindowActions()`

Runs the handlers for every action that window content answered with.


</div>


<div class="bx-filter-item" data-n="Any keyTarget()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any keyTarget()`

The Interaction that keys go to: the top window when its content has controls, the view when no window is open.

- **Returns** An Interaction, or null.


</div>


<div class="bx-filter-item" data-n="Any drawDebug( required Any frame )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any drawDebug( required Any frame )`

Writes the header and the newest log lines over the bottom rows.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `frame` | `Any` | yes | &mdash; | The frame Buffer. |


</div>


<div class="bx-filter-item" data-n="Any registerBuiltInActions()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any registerBuiltInActions()`

Registers app.quit and app.redraw.


</div>


<div class="bx-filter-item" data-n="Any registerHandlerActions()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any registerHandlerActions()`

Registers every public method of every handler as handler.method.


</div>


<div class="bx-filter-item" data-n="Any handlerCall( required Any handler, required string method )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any handlerCall( required Any handler, required string method )`

Makes the function that calls one handler method. A separate function so each closure keeps its own handler and name.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `handler` | `Any` | yes | &mdash; | The handler instance. |
| `method` | `string` | yes | &mdash; | The method name. |


</div>


<div class="bx-filter-item" data-n="Any takesText( required Any event )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any takesText( required Any event )`

Whether a key is typing: a character, or an editing key of a text field. Escape, ctrl and alt keys are not.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `event` | `Any` | yes | &mdash; | A key Event. |


</div>


<div class="bx-filter-item" data-n="Any giveKey( required Any event, required Any target )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any giveKey( required Any event, required Any target )`

Gives a key to an Interaction and runs the handler of the action it answers with.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `event` | `Any` | yes | &mdash; | A key Event. |
| `target` | `Any` | yes | &mdash; | The Interaction. |


</div>



</div>


</div>

