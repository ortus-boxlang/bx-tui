---
title: Engines
order: 5
summary: The Engine contract and the MemoryEngine used for tests, goldens and recordings.
---

# Engines

An engine owns the terminal. The core never talks to a terminal directly: it builds a `Buffer`, diffs it against the last one and gives the engine the changes. Input comes back as `Event` values.

## The Engine contract

`core/Engine.bx` is an interface.

| Method | Meaning |
|---|---|
| `name()` | `memory`, `tamboui` or `ratatui` |
| `capabilities()` | `{ color, unicode, mouse, images, width, height, interactive }` |
| `size()` | the terminal size as a `Size` |
| `enter( mode )` / `leave()` | take over and give back the terminal. Mode is `fullscreen` or `inline` |
| `present( buffer, patches )` | draw a frame. `patches` is the result of `Buffer.diff`, left out to draw everything |
| `poll( timeoutMilliseconds )` | the next `Event`, or null |
| `setTitle( title )` | set the window title |

## MemoryEngine

`engines/MemoryEngine.bx` keeps the screen in memory. It is identical on every runtime, so tests, golden files, docs and recordings use it, and the real engines are compared with it.

```boxlang
import bxModules.bxtui.engines.MemoryEngine;
import bxModules.bxtui.core.Buffer;

engine = new MemoryEngine( 20, 3 );
engine.enter( "fullscreen" );

frame = new Buffer( 20, 3 );
frame.write( 0, 0, "hello" );
engine.present( frame );

engine.toText( true );     // "hello" and the empty rows trimmed
engine.send( "ctrl+k" );   // queue a key press as if the user typed it
engine.poll( 0 );          // key(ctrl+k)
```

Besides the contract it has:

| Method | Meaning |
|---|---|
| `send( input )` | queue a shortcut string, an `Event` or an array of them. `"g g"` queues two key events. Returns the engine so calls chain |
| `resize( w, h )` | resize the screen and queue a resize event |
| `toText( trim )`, `toAnsi()` | the screen as text, with or without colors |
| `screen()` | a copy of the screen as a `Buffer` |
| `mode()`, `isEntered()`, `title()`, `frames()`, `pending()` | state for assertions |

`poll` never waits. A simulated terminal has no clock, so it returns the next queued event or null. Test code overrides capabilities by passing a struct: `new MemoryEngine( 80, 24, { color : "16" } )`.

## [MatchBox](https://matchbox.boxlang.io) (RUST) note

`MemoryEngine` does not write `implements="bxModules.bxtui.core.Engine"` because [MatchBox](https://matchbox.boxlang.io) cannot yet resolve an interface named by a module path while it compiles a module class. `MemoryEngineSpec` checks that every method declared in `Engine.bx` exists on the class, so the two cannot drift apart. The attribute goes back once [MatchBox](https://matchbox.boxlang.io) supports it.

## Raw output, sixel and kitty

`engine.raw( bytes )` writes bytes as they are after the frame was flushed and returns false when the engine cannot (not entered, or the Ratatui module has no `raw`). `capabilities()` has `sixel` and `kitty`, both false when unknown. The Memory engine keeps the writes for tests (`rawWrites()`). The `tui` BIF takes `sixel` and `kitty` arguments (`"auto"`, true or false) to force a flag. The Ratatui engine checks the tui object once and turns both flags off when it has no `raw`, so an older [MatchBox](https://matchbox.boxlang.io) keeps half blocks.
