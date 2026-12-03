# bx-tui design

Status: draft for review. Nothing in this document is built yet. Items marked **candidate** or **open** have not been verified.

## Goal

`bx-tui` is **the** terminal UI module for BoxLang. One public API, modelled on [ratatui](https://ratatui.rs), that behaves the same on:

- the JVM (`boxlang`, `bx`, MiniServer, any JVM host), and
- native binaries built with MatchBox (the Rust runtime).

An app written against `bx-tui` must not know which one it runs on.

First consumers: BxRig (replaces its `TuiKit`), and the BxRig developer tools (the terminal recorders).

## Non-goals

- A web or GUI toolkit.
- Wrapping ratatui one to one. We follow its model (immediate mode, `Buffer`, `Layout`, widgets, stateful widgets), not its Rust types.
- Supporting terminals without cursor addressing (they get a plain-text fallback at most).

## Principles

1. **One contract.** The `bx-tui` API is the only documented way to build a TUI. MatchBox's `tui.TUI` becomes an internal backend. BxRig gets no private access.
2. **Conformance over promises.** One shared test suite runs on every backend. A backend is supported only if it passes.
3. **Headless first.** Everything can render into memory. Tests, docs images and recordings use that, not a real terminal.
4. **Capabilities are negotiated.** Apps ask what the terminal supports and degrade the same way on every backend.
5. **Cross-platform.** Linux, macOS and Windows on the JVM. Linux and macOS on MatchBox first, Windows after.
6. **Stable.** Semver, a deprecation policy, and a changelog from the first release.

## Architecture

```mermaid
flowchart TB
  A["Your app (.bx, .bxs)"] --> P["bx-tui public API\nApp, Terminal, Frame, Layout, Style, widgets, events"]
  P --> C["Core\nBuffer, Rect, layout solver, diff"]
  C --> B{"Backend interface"}
  B --> J["JVM backend\n(Java in this module)"]
  B --> R["Rust backend\n(matchbox-tui, extended)"]
  B --> T["Test backend\n(memory)"]
  P --> X["Pty and Screen\nrun a program, read its screen"]
  X --> J
  X --> R
```

Where the `Buffer` and the layout math live is an **open decision** (see [Open decisions](#open-decisions)).

## The API (shape)

Names are proposals for review. Signatures show the shape, not final code.

### Running an app

```boxlang
import bx.tui.*;

app = new App( { mouse: true, tickRate: 250 } );
app.run(
    state     = { items: [ "one", "two" ], list: new ListState() },
    draw      = function( frame, state ) {
        var [ left, right ] = frame.area().split( "horizontal", [ Constraint.percentage( 30 ), Constraint.fill() ] );
        frame.render( new List( state.items ).block( new Block().title( "Items" ).borders() ), left, state.list );
        frame.render( new Paragraph( "Hello" ).wrap(), right );
    },
    onEvent   = function( event, state ) {
        if ( event.isKey( "q" ) ) return false;      // false stops the loop
        if ( event.isKey( "down" ) ) state.list.next( state.items.len() );
    }
);
```

`App` owns the loop: enter raw mode and the alternate screen, draw, read events, handle resize and ticks, and always restore the terminal, also on an error.

For custom loops, use `Terminal` directly: `terminal.draw( function( frame ) {...} )` and `terminal.pollEvent( timeoutMs )`.

### Core types

| Type | Purpose |
|---|---|
| `Rect` | `x y w h`. `inner( margin )`, `split( direction, constraints )`, `intersect( other )`. |
| `Constraint` | `length( n )`, `percentage( n )`, `ratio( a, b )`, `min( n )`, `max( n )`, `fill( weight = 1 )`. |
| `Layout` | Reusable splits with margin and spacing. |
| `Color` | Named, indexed (0 to 255), RGB, hex string. |
| `Style` | `fg`, `bg`, modifiers: `bold dim italic underline reverse strike blink`. `patch( other )`. |
| `Span`, `Line`, `Text` | Styled text pieces, alignment, width measured as the screen shows it (wide characters two columns, combining marks none). |
| `Cell`, `Buffer` | One cell: symbol, `fg`, `bg`, modifiers. A buffer is a grid of cells over a `Rect`. |
| `Frame` | `area()`, `render( widget, rect [, state] )`, `setCursor( x, y )`, `buffer()`. |
| `Terminal` | `draw( callback )`, `size()`, `clear()`, `capabilities()`, `pollEvent( timeoutMs )`. |
| `App` | The run loop above. |

### Widgets

Contract: a widget has `render( buffer, area )`. A stateful widget has `render( buffer, area, state )`, and its state object survives between frames (scroll offset, selection).

| Version 1 | Notes |
|---|---|
| `Block` | Borders (`plain rounded double thick`), title, padding. Wraps another widget. |
| `Paragraph` | Wrapping, alignment, scroll. |
| `List` + `ListState` | Selection, highlight, scroll. |
| `Table` + `TableState` | Columns with constraints, header, row selection, scroll. |
| `Tabs`, `Gauge`, `LineGauge`, `Sparkline`, `BarChart`, `Scrollbar` | As in ratatui. |
| `Input` + `InputState` | Single-line text editing with cursor. |
| `Image` | Kitty or Sixel when the terminal has it, half-block fallback otherwise. |
| `Clear` | Blank an area under a popup. |

Later: `Chart`, `Canvas`, `Calendar`, multi-line `TextArea`, `Popup` helpers, animations.

### Events

One struct per event, same fields on every backend:

| Kind | Fields |
|---|---|
| `key` | `code` (`"a"`, `"enter"`, `"f5"`, `"up"`, ...), `modifiers` (`ctrl alt shift super`), `kind` (`press repeat release`, release only where the terminal reports it) |
| `mouse` | `kind` (`down up drag move scroll`), `button`, `x`, `y`, `modifiers` |
| `resize` | `w`, `h` |
| `paste` | `text` (bracketed paste) |
| `focus` | `gained` |
| `tick` | `elapsedMs` |

Helpers: `event.isKey( "q" )`, `event.isKey( "c", [ "ctrl" ] )`.

### Capabilities

`terminal.capabilities()` returns a struct with at least: `truecolor`, `colors256`, `mouse`, `mouseMotion`, `bracketedPaste`, `focusEvents`, `keyboardProtocol` (`none` or `kitty`), `images` (`none kitty sixel iterm`), `hyperlinks`, `synchronizedOutput`, `unicodeWidth`. Rendering degrades the same way on every backend: truecolor to 256 to 16 to none, images to half blocks to text.

### Backend interface

The only thing a backend implements:

```
enter( options )          raw mode, alternate screen, mouse on or off, bracketed paste
leave()                   restore the terminal (idempotent)
size()                    { w, h }
capabilities()            as above
draw( cells )             a batch of { x, y, cell } that changed since the last call
setCursor( x, y ) / hideCursor() / showCursor()
drawImage( rect, path | bytes, options )   optional
pollEvent( timeoutMs )    an event or null
flush()
```

`Test backend`: no terminal. `buffer()`, `toText()`, `toAnsi()`, `toPng( path, options )` and `send( event )` to script input. This is how app tests and docs screenshots are made.

### Pty and Screen (terminal emulation)

For running another program and seeing what it draws. Replaces the Python recorders (`pty` + `pyte`).

```boxlang
pty    = Pty.spawn( "bxrig", [ "doctor" ], { cols: 120, rows: 36, env: {}, cwd: "." } );
screen = new Screen( 120, 36 );
while ( !pty.exited() ) {
    screen.feed( pty.read( 50 ) );        // bytes in, cells out
}
screen.toText();                          // or screen.cell( x, y ), screen.cursor(), screen.title()
```

| Type | API |
|---|---|
| `Pty` | `spawn( command, args, options )`, `read( timeoutMs )`, `write( bytes )`, `resize( cols, rows )`, `exited()`, `exitCode()`, `kill()`. Windows uses ConPTY. |
| `Screen` | A VT emulator: `feed( bytes )`, `cell( x, y )`, `buffer()`, `cursor()`, `title()`, `toText()`. Must handle SGR (16, 256, truecolor), cursor movement, erase, scroll regions, the alternate screen and wide characters. |
| `Recorder` | Runs a command in a `Pty`, feeds a `Screen` on a clock, and keeps timestamped frames. Frames render through the same `toPng` as the test backend. A clip is built from them with ffmpeg. |

## Backends

### JVM backend (Java, in this module)

Terminal I/O, input parsing, a PTY and a VT emulator, loaded from the module's `libs/` (each module has its own classloader). **Candidates, not decided:** JLine 3 for the terminal, pty4j for the PTY, and either an existing Java emulator or our own parser. A spike must show which of these work from a `.bxs` script on Linux, macOS and Windows before we pick.

### Rust backend (MatchBox)

Extend the existing `matchbox-tui` crate in the MatchBox repo (it already uses ratatui 0.29 and crossterm 0.28, exposes `createObject( "rust", "tui.TUI" )`, and has `init`, `beginFrame`, `text`, `fill`, `gradient`, `border`, `image`, `pollEvent`, `size`, `shutdown` plus widget objects). Missing for the contract: capabilities, the batch `draw( cells )`, test backend parity, key release and mouse details, and the PTY and emulator. **Candidates:** `portable-pty` and `vt100`.

**Open:** how MatchBox loads a BoxLang module (there is a `matchbox-modules` crate) and how that module's BoxLang code reaches the Rust backend. The spike must settle this first.

### Test backend

Pure memory, in the core. Same on every runtime.

## Open decisions

### Where the grid work happens

Every TUI draws a frame into a grid of cells in memory, compares it with the previous frame, and sends only the changed cells to the terminal. Who does that grid work?

- **A. In BoxLang (in this module).** One codebase for layout, widgets and diffing. Backends only paint cells and read input. Parity between JVM and Rust is easy. Risk: slower on MatchBox, because ratatui's own Rust buffer is not used.
- **B. In each backend's native code.** Rust uses ratatui's real buffer. The JVM backend reimplements it in Java. Fast on Rust, but two full implementations that must stay in step.
- **Hybrid (recommended).** Start with A. Add native fast paths per backend for the hot spots (diffing, `Table`, `Paragraph`) only after measuring.

Proposed budget before we commit: a 200 by 60 screen with a full-screen `Table` redraws in under 16 ms on both runtimes, and an idle frame costs near nothing.

### Smaller open questions

- Registered module name `bxtui` and ForgeBox slug `bx-tui` (set in `box.json`): confirm.
- Java package: the template ships `ortus.boxlang.moduleslug`. Proposal: `ortus.boxlang.modules.tui`.
- Minimum BoxLang version: the template pins 1.13.0. Raise it if the spike needs newer features.
- Do we expose an `async` or channel-based event source (timers, background tasks) in version 1, or only ticks?

## Conformance and quality

- **Shared suite:** specs written once (TestBox) that render fixed scenes and compare the cell buffer with golden files (text plus style dump). They run on JVM BoxLang and on a MatchBox binary. CI runs both on every pull request.
- **Backend tests:** terminal-facing behaviour (raw mode restore, resize, mouse, paste) is tested against a real PTY, using our own `Pty` once it exists.
- **Benchmarks:** the budget above, tracked in CI.
- **Docs:** every public class has DocBox. The docs site shows each widget with a generated PNG (from the test backend), not hand-made screenshots.
- **Compatibility:** semver from 1.0, a deprecation policy (one minor release of warnings before removal), changelog entries per change.

## Milestones

| Milestone | Scope | Done when |
|---|---|---|
| M0 | Module set up (done in this PR), design agreed | You approve this document |
| M1 | Spike: JVM terminal and PTY libraries from a `.bxs`; how MatchBox loads this module and reaches the Rust backend | A written result for each question, with a running example |
| M2 | Core: `Rect`, `Constraint`, `Layout`, `Style`, `Text`, `Buffer`, `Terminal`, diff, test backend with `toText` | Unit and golden tests pass on JVM and MatchBox |
| M3 | Widgets (version 1 set) and `toPng` | Each widget has a golden test and a docs image |
| M4 | JVM backend, `App`, events | A demo app runs in a real terminal on Linux, macOS, Windows |
| M5 | Rust backend (in the MatchBox repo) and the conformance suite on both | The same demo and the same suite run on a MatchBox binary |
| M6 | `Pty`, `Screen`, `Recorder` on both runtimes | A recorded command renders the same as the Python recorder |
| M7 | Docs site, examples, CI matrix, ForgeBox publish | `bx-module install bx-tui` works |
| M8 | BxRig moves from `TuiKit` to `bx-tui`; its recorders become one BoxLang tool | BxRig TUIs unchanged, Python recorders deleted |

## Risks

- **Native libraries per OS** for PTY and terminal access (packaging, Windows, security scanners). Mitigation: the spike, and an optional install of the PTY part.
- **Emulator completeness.** Real programs use many escape sequences. Mitigation: conformance fixtures captured from real programs (`bxrig`, `htop`, `vim`).
- **Divergence** between backends. Mitigation: the shared suite is a merge gate.
- **Performance** of the portable layer on MatchBox. Mitigation: the budget and the hybrid plan.
- **Scope.** The PTY and emulator are a large piece of their own. They ship in the module but behind M6, after drawing works.
