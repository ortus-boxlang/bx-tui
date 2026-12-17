---
title: Debugging
order: 15
summary: Debug mode: the log, the overlay and hot reload.
---

# Debugging

`tui( debug = true )` turns on debug mode. Nothing is printed to the terminal.

```bx
tui( debug = true, logLevel = "debug", logFile = "tui.log" ).run( view )
```

| Argument | Meaning |
| --- | --- |
| `debug` | Turns on the log, the overlay and hot reload. Off by default. |
| `logLevel` | `error`, `info` (default), `debug` or `trace`. |
| `logFile` | The file, `tui.log` in the working directory by default. Lines are appended. |

## What is logged

| Level | Lines |
| --- | --- |
| `info` | run start (engine, mode, size, color) and end, actions with their target and value, reloads |
| `debug` | input events, store changes with their source (secrets redacted), window open and close, `context.debug()` |
| `trace` | every frame with the number of changed cells |
| `error` | an error in the run loop, with its type, message and stack |

Secrets are redacted. A key whose name holds `password`, `secret`, `token`, `key`, `auth` or `credential` is written as `***`, and so is a `name=value` or `name: value` in a message. Use `app.log()` for the log (a `DebugLog`): `log.info( "text", { more : 1 } )`, `log.entries()` for the lines kept in memory, `log.setLevel( "trace" )`, `log.setClock( () => "fixed" )` for a fixed time stamp, which a test or a golden screen of the overlay needs.

## Overlay

In debug mode `f12` toggles an overlay with the last log lines along the bottom of the screen. It runs the action `app.debug`, so you can rebind it in the keymap.

## Hot reload

In debug mode the app polls the view, layout and component files it used every 500 ms of the run loop clock. When one changes it logs `reload`, tells the view renderer to read its files again, and rebuilds the view. Outside debug mode the renderer still looks at a template on disk at most every 500 ms, so a frame does not read the disk. State is kept. In a test, move the clock with `app.reloader().advance( ms )`. There is no file watcher thread on either runtime.

## Known limits

- The memory engine takes the size of the last frame, so after an inline prompt its screen is as high as the prompt. Make a new session for the next test.
- Hot reload watches files that were used. A new file is picked up when a view first uses it.

## Theme files

Hot reload also watches the `themes` folder of the app, see the [themes guide](../reference/themes.md).
