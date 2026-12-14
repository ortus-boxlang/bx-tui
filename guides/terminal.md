---
title: Terminal pane
order: 16
summary: Run a child process in a pseudo-terminal and show it, with the emulator, the key encoder and the recorder.
---

# Terminal pane

The `terminal` control runs a program inside your app, like a window with a shell in it. It is made of four parts you can also use alone.

| Part | What it does |
|---|---|
| `Pty` | A child process in a pseudo-terminal: read, write, resize, exit code |
| `Emulator` | Turns the program's output (VT100 and ANSI) into a grid of cells |
| `Input` | Turns keys, mouse and paste into the bytes a terminal sends |
| `Recorder` | Records a session and replays it without a process |

```boxlang
import bxModules.bxtui.terminal.Pty;

shell = Pty::open( "sh", [], { cols : 80, rows : 24 } );
// in a view: an element of type terminal
{ type : "terminal", attributes : { id : "shell", pty : shell } }
// when the app ends
shell.close();
```

Or let the control open it on the first draw: `{ command : "htop", args : [], cwd : "", env : {} }`.

## Pty

```boxlang
Pty::available()                  // python3 on Linux or macOS
Pty::unavailableReason()          // why not, empty when it works
pty = Pty::open( "ls", [ "-l" ], { cols : 80, rows : 24, cwd : "/tmp", env : { A : "1" } } )
pty.read()           // new text, "" when none. Never blocks
pty.write( "ls\r" )
pty.resize( 100, 30 )
pty.alive()          // false after the exit
pty.exitCode()       // 128 plus the signal when killed, null while alive
pty.pid()
pty.close()          // kills the child, removes the spool folder
```

`Pty::open` throws `PtyUnavailable` when no pseudo-terminal can be opened. Check `Pty::available()` first and fall back to a `ScriptedPty` or a message.

### How it works on each runtime

Neither BoxLang nor [MatchBox](https://matchbox.boxlang.io) (RUST) can open a pseudo-terminal, and [MatchBox](https://matchbox.boxlang.io) cannot stream a process. So both start the same small Python 3 helper with `systemExecute` and talk to it through numbered files in a temp folder (`out.000001` for output, `in.000001` for input and resizes, `exit` for the code). The helper opens the pty with the standard library, runs your command as a session leader, and stops when you call `close()`, when the folder disappears, or after 120 seconds without a sign of life from the app.

- Output reaches you after about 15 ms plus your frame or tick interval.
- Windows is not supported yet (the helper needs the `pty` module). Recordings and `ScriptedPty` work everywhere.
- A direct JVM transport that skips the files is possible later without changing the `Pty` contract.

## Emulator

```boxlang
emu = new Emulator( 80, 24 );
emu.feed( text );          // any chunk, split anywhere
emu.screen();              // a Buffer copy. screen( 3 ) shows 3 lines of scrollback
emu.cursor();              // { x, y, visible }
emu.modes();               // alt, appCursor, bracketedPaste, mouse, mouseSgr, autowrap
emu.drain();               // replies the program asked for (cursor position, attributes)
emu.resize( 100, 30 );
```

It handles printing with wide and combining characters, cursor movement, erase and edit, scroll regions and scrollback, the alternate screen, SGR (16, 256 and true colors, bold, dim, italic, underline, reverse, strike), line drawing, the common modes, window titles and replies. It never throws: unknown sequences are dropped. The list follows.

### What the emulator handles

- Printing: UTF-8 text, wide characters (two cells), combining marks, autowrap with the pending wrap rule, tabs every 8 columns, `BS`, `CR`, `LF`, `VT`, `FF`, `BEL` (ignored), DEC special graphics (line drawing) through `ESC ( 0`.
- Cursor: `CUU CUD CUF CUB CNL CPL CHA CUP HVP VPA`, `DECSC DECRC` (`ESC 7`, `ESC 8`, `CSI s`, `CSI u`), `IND NEL RI`, `DECTCEM` (`?25`).
- Erase and edit: `ED EL ECH ICH DCH IL DL`, `SU SD`.
- Scroll regions: `DECSTBM`, scrolling inside the region, scrollback only when the region is the whole main screen.
- Alternate screen: `?47`, `?1047`, `?1049` (with cursor save and restore), cleared on entry.
- Style: `SGR` 0 to 9, 21 to 29 (bold, dim, italic, underline, blink ignored, reverse, hidden ignored, strike), 30 to 37, 90 to 97, 40 to 47, 100 to 107, 38 and 48 with `5;n` and `2;r;g;b` (also the colon form), 39, 49.
- Modes: `?1` (application cursor keys), `?7` (autowrap), `?2004` (bracketed paste), `?1000 ?1002 ?1003 ?1006` (mouse), `?1004` focus (recorded only).
- Replies: `DSR 5` and `6`, `DA` (`CSI c`), `CSI > c`.
- Strings: `OSC` ended by `BEL` or `ST` (title kept, others skipped), `DCS`, `APC`, `PM` skipped.
- Reset: `RIS` (`ESC c`) and `DECSTR`.
- Out of scope: sixel and images, double width or height lines, left and right margins, rectangular operations, charset G2 and G3.


## The control

Attributes: `pty`, `recording` or `command` (the first given is used), `scrollback` (default 1000), `cursor` (default true), `chunks` (reads per frame, default 8).

- Every key goes to the child. `shift+pageup` and `shift+pagedown` scroll back, any other key returns to the live screen.
- `tab` moves the focus before the pane sees it. Use `ctrl+i` to send a tab, and a click or `shift+tab` to leave.
- When the child asks for the mouse the events go to it in pane coordinates. Otherwise the wheel scrolls back, and on the alternate screen it sends arrow keys.
- The pane resizes the emulator and the child to its area, so the program follows your layout.
- Actions: `input` and `mouse`, with the text sent as the value. When the child has ended the pane shows `[exited N]`; the state holds `exited` and `exitCode`.

## Recorder

```boxlang
log = new Recorder( 80, 24 );
shell = log.wrap( Pty::open( "sh" ) );      // use it like any Pty
// ... run the app ...
log.save( "session.rec" );

recording = Recorder::load( "session.rec" );
recording.finalScreen();                    // text of the screen at the end
recording.screens();                        // text after each output chunk
recording.replay();                         // a ScriptedPty
{ type : "terminal", attributes : { id : "shell", recording : recording } }
```

The command line tool [bxtui-record](../reference/bxtui-record.md) records a program, prints the screen of a recording at given times and shows facts about it.

A recording is JSON lines: a header with the size, then events `out` (what the child wrote), `in` (what the app sent), `size` and `exit`. Replay plays one output chunk for each read, so golden screens do not depend on timing or on a live process.

### Golden tests

Put recordings in `src/test/resources/recordings`, add a case to `src/test/bx/support/TerminalCases.bx` with the steps (`tick`, `key ctrl+c`, `press 3 1`, `resize 24 4`) and run `UPDATE_GOLDEN=1 src/test/run.sh specs` once to write the screen record. To record new sessions from real programs, put a shell script in `src/test/pty/scripts` and run `boxlang src/test/pty/record.bxs`.

## ScriptedPty

`new ScriptedPty( chunks, { cols, rows, exitCode, keepOpen } )` plays chunks and keeps what the app wrote (`written()`) and the sizes it asked for (`resized()`). Use it in specs.

## Transports

`Pty::open` uses `StreamPty` on the JVM (the python helper under `ProcessBuilder`, pipes in both directions, no polling delay) and `HelperPty` on [MatchBox](https://matchbox.boxlang.io) (spool files, polled on the tick). Force one with the option `transport` (`"stream"` or `"files"`). Both keep the same contract and the same specs run over both. Windows has no live pty.
