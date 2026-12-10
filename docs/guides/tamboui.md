---
title: TamboUI engine
order: 14
summary: The real terminal engine of the JVM.
---

# TamboUI engine

`TamboEngine` drives a real terminal on the JVM: raw mode, the alternate screen, the mouse, the size and the keyboard. It is what `tui()` gives you on BoxLang when a terminal is attached.

```boxlang
tui().run(
	( frame ) => frame.write( 1, 0, "hello" ),
	( event ) => event.keyName() == "q" ? "quit" : ""
);
```

## How it is built

The core stays BoxLang. The engine does not draw with TamboUI widgets. TamboUI and JLine only provide what is hard to do portably, through one Java class, `TerminalBridge`. The core turns a `Buffer` into text with `Painter`, and the engine writes that text. Every engine shows the same cells, so one set of goldens covers all of them.

TamboUI and JLine are shaded into the module jar and relocated under `ortus.boxlang.modules.tui.shaded`, so they cannot clash with another module.

## Modes

| Mode | What it does |
|---|---|
| `fullscreen` | Uses the alternate screen. The terminal is restored when the app ends, even after an error. |
| `inline` | Draws in the scrollback below the prompt, in as many rows as the `height` argument allows (never more than the terminal has). The cursor ends below the drawing. |

With no terminal (a pipe, a file, CI) `inline` writes plain text to standard output with no color, and `fullscreen` throws `NoTerminal`. Use `engine = "memory"` for tests.

## Capabilities

`Capabilities::detect` reads the environment and never assumes.

| Key | Rule |
|---|---|
| `color` | `none` with `NO_COLOR`, no terminal or `TERM=dumb`. `truecolor` for `COLORTERM=truecolor` or `24bit`, or Windows Terminal. `256` when `TERM` has `256color`. Otherwise `16`. |
| `unicode` | True when `LC_ALL`, `LC_CTYPE` or `LANG` says UTF-8, or in Windows Terminal. False for `TERM=linux`. |
| `mouse` | True with a terminal that is not dumb. |
| `images` | `kitty` for Kitty and Ghostty, `halfblocks` in other color terminals and in tmux or screen, `none` without color. |

`tui( color = "16", unicode = false )` overrides what was detected. Colors are reduced to what the terminal shows: an rgb color becomes the nearest of the 256 palette, or the nearest of the 16 names.

## Input

Key presses, mouse actions, resizes and pastes arrive as `Event` values. The mouse reports `press`, `release`, `drag`, `move`, `scrollup` and `scrolldown` with the cell and the held modifiers. A double click is not an event of its own: controls work it out from two presses close in time (M4).

## Testing

- `TamboEngineSpec` runs the engine on a sink, a Java output stream that replaces the terminal. `AnsiScreen` reads the escape sequences back into cells, and every conformance scene must match the frame it came from.
- `src/test/pty/smoke.py` runs a real app inside a pseudo-terminal on Linux and macOS and checks that the screen is taken over, a key ends the app, and the terminal is restored. Run it with `src/test/run.sh pty`.
