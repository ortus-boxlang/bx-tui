---
title: Models, store and context
order: 10
summary: Reactive models, the store, the context handed to every call, components and timers.
---

# Models, store and context

A model is a class that extends `bxModules.bxtui.mvc.Model`. Changing anything inside it bumps its version and marks the store dirty, so the next frame draws again. This uses `$bx.registerChangeListener`, which BoxLang 1.19 and the [MatchBox](https://matchbox.boxlang.io) (RUST) `develop` branch both have.

```boxlang
class extends="bxModules.bxtui.mvc.Model" {

	function init() {
		super.init()           // required: starts watching
		variables.count = 0
		variables.log   = []
		return this
	}

	function add( n ) {
		variables.count += n
		variables.log.append( "add #n#" )   // a change inside a nested array counts too
	}

}
```

## Model

| Call | What it does |
| --- | --- |
| `version()` | Goes up on every change, nested changes included |
| `touch()` | Goes up by hand, for changes the listener cannot see |
| `onChange( ( key, newValue, oldValue ) => ... )` | Called after a change |
| `cached( name, producer )` | Runs `producer` again only when the version changed |
| `shallow( "rows,shown" )` | Tracks these variables by assignment only: a new value is a change, a write inside it is not seen |

Reads are not tracked. A cached value depends on the whole model version.

Every struct and array inside a model is watched, and watching costs time each time a value is assigned: about 20 ms on MatchBox and 25 ms on the JVM for an array of 500 structs of eight keys. A model that replaces a big list whole on each update, such as the rows of a table, calls `shallow()` in `init()` for it.

## Store

```boxlang
store = new bxModules.bxtui.mvc.Store()
store.register( "counter", model )     // name is kept in lower case
store.model( "counter" )               // UnknownModel when missing
store.state.title = "hello"            // plain values, writes also mark dirty
store.dirty()
store.clean()                              // the run loop cleans after each frame
store.version()                        // sum of the model versions and the state version
```

## Context

`context` is the last argument of every handler method and view. It is built from the app and, inside a component, from that component.

| Member | Meaning |
| --- | --- |
| `store`, `environment` | The store and the matched environment name |
| `variables`, `properties`, `parent` | Local state, properties and parent of the current component |
| `model( name )`, `getSetting( name, [default] )` | A model, a setting from `config/Tui.bx` |
| `quit()`, `exit( code )`, `redraw()` | Stop the run loop, stop with a code, mark dirty |
| `emit( name, data )`, `announce( name, data )`, `on( name, handler )` | Events: to the parent, to the whole app, to listen |
| `size()`, `capabilities()`, `engine()` | What the terminal gives |
| `theme()`, `themeName()`, `themeNames()`, `setTheme( name )` | The active theme, its name, the registered names, a switch that announces `theme.changed` |
| `after( ms, fn )`, `every( ms, fn )`, `cancel( handle )` | Timers |
| `runAction( name )` | Run another action |
| `app()` | The `App` itself, for classes that take one such as `Wizard.open()` |
| `toast( message, [level], [milliseconds] )` | A toast that goes away after the time (3000 by default) |
| `save( [folder] )`, `load( [folder] )` | Save and load the keys and the theme name, see [Actions](actions.md) |
| `log( message )`, `debug( message )` | Notes kept by the app. `debug` needs the session option `debug = true` |

## Timers

Time moves only when the run loop calls `timers.advance( ms )`. The run loop does this on every pass with the elapsed milliseconds, so timers never run on another thread and tests can move time by hand. A jump of 350 ms runs an `every( 100 )` timer three times. `advance()` returns true when a timer ran, and the next frame is drawn then.

## Components

```boxlang
component = new bxModules.bxtui.mvc.Component( { title : "hi" }, parent, app )
component.properties()   // a copy of what the parent passed
component.state()        // local reactive state, a change marks the store dirty
component.emit( "picked", { id : 4 } )   // goes to the parent only
component.mount()        // calls mounted() once
```

## App

```boxlang
app = new bxModules.bxtui.mvc.App( "myapp", { engine : "memory" } )
app.runAction( "counter.increment" )
app.run( ( frame, context ) => { ... } )   // returns { frames, reason, exitCode }
```

Options: `directory`, `environment`, `factory`, `engine`, `mode`, `width`, `height`, `tui`. See [Conventions](conventions.md) for how the folder is read.
