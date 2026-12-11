---
title: The recorder tool
order: 23
summary: bxtui-record records a program in a pseudo-terminal, prints the screen of a recording at given times, and shows facts about it.
---

# The recorder tool

`bin/bxtui-record.bxs` is a command line tool over `Recorder` and `Recording` (see [Terminal pane](terminal.md)). It replaces the pty, key script and emulator part of the recorders that BxOS keeps in `tools/` (see [Migrating from TuiKit](migrating.md)). It runs on BoxLang and on MatchBox. The logic is in the `RecordTool` class, so the commands are tested without a process.

```bash
boxlang bin/bxtui-record.bxs record --out session.rec --cols 100 --rows 30 --shell ls -l
boxlang bin/bxtui-record.bxs frames session.rec --at 0,500,1200 --format text
boxlang bin/bxtui-record.bxs info session.rec
matchbox --module build/module bin/bxtui-record.bxs info session.rec
```

The module has to resolve as `bxModules.bxtui`: on BoxLang through a home with `modules/bxtui` pointing at `build/module` (see [Getting started](../getting-started.md)), on MatchBox with `--module build/module`. On BoxLang the output encoding follows the locale: if accented or wide characters print as `?`, run with `LC_ALL=C.UTF-8`. Exit code 0 is success, 1 a bad call or file, 2 no pseudo-terminal here, 3 the program ran past `--timeout`.

## record

Runs a program in a pseudo-terminal and writes the session as JSON lines.

```
record --out FILE [--cols N] [--rows N] [--keys TEXT] [--delay MS] [--script FILE] [--timeout MS] [--step MS] -- COMMAND [ARGS]
record --out FILE ... --shell COMMAND LINE
```

| Option | Meaning |
| --- | --- |
| `--out FILE` | The recording to write. Required |
| `--cols`, `--rows` | The terminal size, 80 by 24 by default |
| `--keys TEXT` | Keys to send once, after `--delay` milliseconds (300 by default) |
| `--script FILE` | A script of timed keys, below |
| `--timeout MS` | Stop the program after this long, 10000 by default |
| `--step MS` | Give every event this many milliseconds more than the one before instead of reading the clock, so the file is the same each time |
| `-- COMMAND [ARGS]` | The program and its arguments |
| `--shell LINE` | The rest of the command line is joined with spaces and run with `sh -c` |

A pseudo-terminal needs Linux or macOS and `python3`, like the `Pty` class. Without them `record` says why and exits with 2.

Use `--shell` on BoxLang for a command with spaces in one argument: the `boxlang` launcher splits its arguments at spaces, so `-- sh -c "read x; echo $x"` reaches the tool in pieces. MatchBox passes arguments as they were typed. The same goes for `--keys`: write a space as `\s`.

**Keys.** `--keys` takes text with these escapes: `\r` (enter), `\n`, `\t`, `\e` (escape), `\s` (space), `\\` and `\xNN` (a byte in hex). A script file has one step per line:

```
# comment
wait 500
keys hello\r
key down
key ctrl+c
```

`wait MS` moves the clock on, `keys TEXT` sends text with the escapes, `key NAME` sends a named key: `enter`, `tab`, `esc`, `bs`, `space`, `up`, `down`, `left`, `right`, `home`, `end`, `pgup`, `pgdn` and `ctrl+a` to `ctrl+z`. Keys at the same time are sent in file order.

## frames

Replays a recording through the emulator and prints the screen at each time.

```
frames FILE [--at 0,500,1200] [--format text|ansi|json]
```

Without `--at` it prints the last frame. A time is milliseconds from the start, and a frame shows every event up to and including that time. Text and ANSI frames are headed by `-- 500 ms --`.

| Format | Output |
| --- | --- |
| `text` | The characters of the screen, trailing spaces and empty lines trimmed |
| `ansi` | The screen with colours and styles as escape sequences |
| `json` | One line of JSON for each frame |

A JSON frame is `{ "t", "cols", "rows", "cursor": [ x, y, visible ], "cells": [ row, ... ] }`, a row is an array of cells, and a cell is `[ symbol, foreground, background, flags ]`. A colour is a hex string (`#00ff78`), a colour name (`red`), `ansi:N` for a palette index, or an empty string for none. `flags` is a comma list of `bold`, `italic`, `underline`, `dim`, `reverse` and `strike`. The right half of a wide character is an empty symbol.

## info

```
size: 100x30
length: 1200 ms
events: 7
chunks: 5
inputs: 2
exit: 0
final screen:
...
```

`chunks` counts output events, `inputs` the keys the tool sent, `exit` is the exit code of the program or `none` when it was stopped.

## From frames to a video

The tool does not make images. BxOS turns frames into an MP4 and a GIF with Pillow and `ffmpeg`, and that stays there. To feed it:

1. Record: `boxlang bin/bxtui-record.bxs record --out demo.rec --cols 120 --rows 38 --script steps.txt --shell bxos tui look --demo`.
2. Print the frames: `boxlang bin/bxtui-record.bxs frames demo.rec --at 0,100,200,... --format json > frames.jsonl`.
3. Draw each line of `frames.jsonl` with the Pillow code of `record-term.py` in place of its `pyte` screen, then run its `ffmpeg` commands.

The times in the recording are real unless `--step` was given, so pick frame times from `info` and a regular step (for 12 frames a second, every 83 ms).

## Recordings in specs

A recording replays without a process, so a spec can draw it and compare the screen with a golden file. See [Terminal pane](terminal.md) for `Recorder::load`, `Recording.finalScreen()` and the `terminal` control, and [Testing](testing.md) for goldens. `Recording` also has `duration()` and `emulatorAt( ms )`, which `frames` uses.

bx-agents records its chat as an asciicast v2 file (`bxAgents chat --record=demo.cast`). That is a different format from this one and bx-tui has no reader for it.
