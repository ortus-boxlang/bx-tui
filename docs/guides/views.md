---
title: Views
order: 9
summary: Template views, layouts, components and the closure API.
---

# Views

A view builds an element tree. The app draws the tree with `Renderer`, keeps focus and control state in an `Interaction`, and rebuilds the tree when the store changes. A view is a template (`.bxm`) in `views/`, or a closure registered with `app.view()`. Both give the same elements.

```bx
app.run( "main" )                                    // views/main.bxm, or a closure named main
app.view( "load", ( ui ) => ui.panel( "Load", () => ui.gauge( 42 ) ) )
```

## Template views

```html
<bx:row height="5">
	<bx:use component="card" id="count" title="Count">
		<bx:label x-bind:text="models.counter.count" />
	</bx:use>
</bx:row>
<bx:table id="items" rows="#rows#" selectable="true" x-on:change="( e ) => store.picked = e.value.name">
	<bx:column key="name" heading="Name" />
</bx:table>
<bx:button id="plus" label="Add" x-on:click="counter.increment" />
```

The view scope is `store` (the reactive state), `models`, `context`, `settings`, `environment`, `properties`, `component` and `state`.

### What the compiler does

A template is not run as written. `ViewCompiler` turns it into a plain template first, so one text runs the same on BoxLang and [MatchBox](https://matchbox.boxlang.io) (RUST).

| Written | Becomes |
| --- | --- |
| text between tags | removed, so nothing prints |
| `x-bind:text="models.a.b"` or `:text=...` | the value at that path, or `text="#expr#"` for an expression |
| `x-on:click="counter.increment"` or `@click=...` | `onclick="counter.increment"` (an action name) |
| `x-on:change="( e ) => ..."` | the lambda moves to a `<bx:script>` line and `onchange="#fn#"` points to it |
| `<bx:script>` | kept |

Use the portable forms in your own views: `x-bind:`, `x-on:` and `#expr#`. The `:name` and `@name` shorthands do not parse on BoxLang 1.19, so the compiler is what makes them work here. Conditions in `bx:if` and `bx:loop` need `#expr#` (`condition="#a gt 1#"`).

### Tags

One tag per control, named after the control: `panel card row column grid stack split scroll spacer divider label text paragraph logview button checkbox checkboxgroup radiogroup toggle segmented select listbox list multiselect textinput input table tabs menubar progress spinner gauge sparkline heat cellgrid badge toast tooltip window`. A tag takes the attributes of its control (see the [element reference](../reference/controls.md)). The log control is `<bx:logview>`, because `<bx:log>` is a built-in component. Plus `<bx:slot />` (the layout content) and `<bx:use>` (a component).

### Events

An attribute `on<name>` runs for the action a control gives: `click`, `change`, `select`, `activate`, `submit`. The value is an action name (`counter.increment`) or a function that takes the action `{ name, value, target }`. `change` falls back to `onselect`. A handler method reads the same action with `context.event()`.

### Keys

Keys go to the keymap first. While the focused control takes text (`textinput`, `input`, or any element with `capture="true"`), the control gets the letters first, so `q` can be typed in a field.

## Layouts and components

`layouts/<name>.bxm` wraps a view. It holds a `<bx:slot />` where the view goes. Set `layout` in `config/Tui.bx` settings, or call `app.layout( name )`.

`components/<name>.bxm` is a reusable piece. `<bx:use component="card" id="a" title="x">body</bx:use>` renders it with the attributes as `props` and the body as the slot. A component keeps its state per name and `id`.

## Closure API

```bx
app.view( "main", ( ui ) => ui.window( "Monitor", () => {
	ui.row( () => {
		ui.panel( "CPU", () => ui.sparkline( store.cpu ) )
		ui.table( { rows : models.processes.items, onselect : "process.select" }, () => ui.column( "name", "Name" ) )
	} )
} ) )
```

Each `ui.<control>()` takes its arguments in any order: a function is the body, a struct is the attributes, anything else is the main attribute (`text` for a label, `title` for a panel). Several roots are wrapped in a column. The tags and `ui` build the same elements, so the same golden screens pass for both.

## Hot reload

In [debug mode](debugging.md) the app polls the template files it used and rebuilds the view when one changes. State is kept, because it lives in the store, the components and the control ids.

## Windows

A window `content` can be an element tree. It gets its own `Interaction`: Tab, the arrows and the mouse work inside it, and its actions run the handlers the same way.

## Template app

`src/test/resources/templateapp` is a small app (models, handlers, layout, component and view) run on both runtimes with golden screens. See `src/test/bx/support/TemplateApp.bx`.
