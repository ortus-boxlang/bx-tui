---
title: Running an app
order: 7
summary: The tui() function, engine selection and the run loop.
---

# Running an app

`tui()` is the only global function. Every argument is optional. It returns a `Tui` session.

```boxlang
app = tui( engine = "memory", width = 20, height = 3 );
app.engine().send( "q" );

result = app.run(
	( frame ) => frame.write( 0, 0, "hello" ),
	( event ) => event.keyName() == "q" ? "quit" : ""
);
// { frames : 1, reason : "quit" }
```

## Arguments

| Argument | Default | Meaning |
|---|---|---|
| `debug` | `false` | Turns on `tui.log`, the `f12` overlay and hot reload, see [Debugging](debugging.md) |
| `engine` | `"auto"` | `auto`, `memory`, `tamboui` or `ratatui` |
| `mode` | `"fullscreen"` | `fullscreen` (alternate screen) or `inline` (scrollback) |
| `theme` | `"default"` | Starting theme. Stored in the options |
| `color` | `"auto"` | `auto`, `truecolor`, `256`, `16`, `none`. `auto` gives `none` when `NO_COLOR` is set |
| `unicode` | `"auto"` | `auto`, `true`, `false`. `auto` means true |
| `keymap` | none | A struct of shortcut to action name. Stored in the options |
| `width`, `height` | `80`, `24` | The screen size of the memory engine. A real terminal reports its own size, and `height` is the number of rows an inline app uses |

`width` and `height` are an addition to the design table, because the memory engine has no real terminal to measure.

## Engine selection

| `engine` | Result |
|---|---|
| `auto` | The real engine of the runtime when a terminal is attached, otherwise `memory`. On the JVM the real engine is `tamboui`. |
| `memory` | The `MemoryEngine`, always. |
| `tamboui` | The `TamboEngine`. JVM only. |
| `ratatui` | The [MatchBox](https://matchbox.boxlang.io) (RUST) engine, on a [MatchBox](https://matchbox.boxlang.io) built with the tui feature. No inline mode yet. See [ratatui](ratatui.md). |

Forcing an engine the runtime does not have throws `EngineUnavailableException`. It never switches silently. Any other name throws `InvalidArgument`. The rule is `Engines::choose`.

## The run loop

`run( view, onEvent, wanted )` enters the engine and repeats:

1. When a frame is due, make a fresh `Buffer` the size of the screen and call `view( frame )` to draw into it, then diff it against the last frame and give the engine only the changed cells.
2. Wait up to 50 ms for one `Event`. A resize event makes the next pass draw at the new size.

A frame is due on the first pass, after every event, and when `wanted()` returns true. `wanted` is optional: it is called once every pass, and an app returns true from it when something changed without an event, such as a timer that loaded new data. Without `wanted` every pass draws. A screen that draws only when it changes uses almost no CPU while it waits. An MVC app passes its own `wanted`: a frame is due when a timer ran, the store changed, a toast closed or the debug overlay shows.

It stops when:

- the user presses `ctrl+c` (always), or
- `onEvent` returns `"quit"`, or
- the engine is not interactive, as the memory engine is, and its input has run out. A simulated terminal gets no new input by itself, so this lets a headless run finish.

The engine is always left again, even when the view throws. `run` returns `{ frames, reason }` where `reason` is `quit` or `drained`.

## Testing an app

Use the memory engine, queue input with `send`, run, and read the screen:

```boxlang
app = tui( engine = "memory", width = 20, height = 3 );
app.engine().send( "ctrl+k" );
app.run( myView, myHandler );
app.engine().toText( true );   // compare with a golden file
```
