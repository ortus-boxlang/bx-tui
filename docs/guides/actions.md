---
title: Actions and keys
order: 17
summary: Named actions, key bindings with scopes and chords, the command palette and saved keys.
---

# Actions and keys

Everything the user can do is a named action. Keys, the command palette and handlers all run actions.

```boxlang
app.action( "counter.reset", {
	label : "Reset", group : "Counter",
	when  : ( context ) => context.model( "counter" ).count() != 0,
	run   : ( context ) => context.model( "counter" ).add( -context.model( "counter" ).count() )
} );
app.bind( "ctrl+k", "process.kill" );
app.bind( "g g", "list.top" );                              // a chord
app.bind( "enter", "dialog.ok", "window:confirm" );         // only while that window is on top
app.runAction( "counter.reset" );                           // false when `when` says no
```

## Where actions come from

- Every public method of a handler, as `handler.method`. The group is the handler name.
- `app.quit`, `app.redraw` and `app.palette`.
- `app.action( name, definition )`. `run` is required. `label` defaults to the name. A `when` that throws counts as disabled.

## Keymap

`app.keys()` is the registry.

| Call | Meaning |
| --- | --- |
| `bind( keys, action, [scope] )` | Bind keys. The same keys in the same scope replace the old binding |
| `unbind( keys, [scope] )` | Remove it |
| `list()`, `forScope( scope )`, `forAction( name )` | Read bindings |
| `conflicts()` | A key that is also the start of a chord in the same scope |
| `rebind( action, keys, [scope] )` | Change the keys of an action |
| `resolve( event, scopes )` | `{ status : match, pending or none, action }` |

Scopes are `global`, `window:name` and `component:id`. The caller lists the active scopes, most specific first, and the first scope with a binding wins. While a modal is open the global scope is off.

A chord waits for its next key and gives up after one second. The run loop moves that clock, so tests call `keys.advance( ms )`.

`config/Tui.bx` keymap entries are the default global bindings. `ctrl+p` opens the palette.

## Saved keys

```boxlang
app.save();     // ~/.config/<app>/tui.json, AppData on Windows. Keys and the theme name
app.load();     // true when the file existed. Saved keys replace the defaults
```

Both take a folder, which is how the specs run without touching your home folder.

## Command palette

`ctrl+p` or `context.palette()`. Type to filter by label, group or name (labels that start with the text come first), up and down to choose, enter to run, escape to leave. Actions whose `when` is false are not listed.
