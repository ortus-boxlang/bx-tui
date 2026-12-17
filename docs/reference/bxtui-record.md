---
title: bxtui-record
order: 7
summary: bxtui-record records a program in a pseudo-terminal, prints the screen of a recording at given times, and shows facts about it.
---

# The recorder tool

`bin/bxtui-record.bxs` is a command line tool over `Recorder` and `Recording` (see [Terminal pane](../guides/terminal.md)). It replaces the pty, key script and emulator part of the recorders that BxOS keeps in `tools/` (see [Migrating from TuiKit](../guides/migrating.md)). It runs on BoxLang and on [MatchBox](https://matchbox.boxlang.io) (RUST). The logic is in the `RecordTool` class, so the commands are tested without a process.

```bash
boxlang bin/bxtui-record.bxs record --out session.rec --cols 100 --rows 30 --shell ls -l
boxlang bin/bxtui-record.bxs frames session.rec --at 0,500,1200 --format text
boxlang bin/bxtui-record.bxs info session.rec
matchbox --module build/module bin/bxtui-record.bxs info session.rec
```

The module has to resolve as `bxModules.bxtui`: on BoxLang through a home with `modules/bxtui` pointing at `build/module` (see [Getting started](../getting-started.md)), on [MatchBox](https://matchbox.boxlang.io) with `--module build/module`. On BoxLang the output encoding follows the locale: if accented or wide characters print as `?`, run with `LC_ALL=C.UTF-8`. Exit code 0 is success, 1 a bad call or file, 2 no pseudo-terminal here, 3 the program ran past `--timeout`.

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

Use `--shell` on BoxLang for a command with spaces in one argument: the `boxlang` launcher splits its arguments at spaces, so `-- sh -c "read x; echo $x"` reaches the tool in pieces. [MatchBox](https://matchbox.boxlang.io) passes arguments as they were typed. The same goes for `--keys`: write a space as `\s`.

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

The tool does not make images (the examples are turned into GIFs by `bin/cast2gif.py`, see Recording the examples below). BxOS turns frames into an MP4 and a GIF with Pillow and `ffmpeg`, and that stays there. To feed it:

1. Record: `boxlang bin/bxtui-record.bxs record --out demo.rec --cols 120 --rows 38 --script steps.txt --shell bxos tui look --demo`.
2. Print the frames: `boxlang bin/bxtui-record.bxs frames demo.rec --at 0,100,200,... --format json > frames.jsonl`.
3. Draw each line of `frames.jsonl` with the Pillow code of `record-term.py` in place of its `pyte` screen, then run its `ffmpeg` commands.

The times in the recording are real unless `--step` was given, so pick frame times from `info` and a regular step (for 12 frames a second, every 83 ms).

## Recording the examples

The recordings of the [examples](../guides/examples.md) (a `.cast`, a `.gif` and an `.mp4` each, in `docs/assets/recordings/`) are made without a terminal and without a pseudo-terminal. Three pieces do it:

| Piece | Does |
| --- | --- |
| `examples/NAME/tour.txt` | The tour: a text file of keys, waits and typed text, about 15 to 40 seconds of use |
| `Tour`, `TourPlayer` and `Cast` (module classes, `bxModules.bxtui.terminal`) | `TourPlayer` runs the tour against the real app on the memory engine with a made up clock (timers, toasts and chords move on by the time the tour says) and keeps a frame whenever the screen changes. `Cast` writes the frames as an [asciicast v2](https://docs.asciinema.org/manual/asciicast/v2/) file |
| `bin/cast2gif.py` | A standalone Python 3 script with Pillow: a small terminal emulator draws the cast with DejaVu Sans Mono into an animated GIF, or, when the output name ends in `.mp4`, into an H.264 video (yuv420p, even size, faststart, 10 frames a second, crf 24) through `ffmpeg` |

Because the clock is made up and the app is the real one, the same tour gives the same `.cast` on every run, so a changed cast in a pull request means a changed example. The player and the driver run on BoxLang and on [MatchBox](https://matchbox.boxlang.io) (`matchbox --module build/module bin/bxtui-record-examples.bxs counter`; the debug build of [MatchBox](https://matchbox.boxlang.io) draws about a frame a second, so use BoxLang to record everything). The driver `tools/Showcase.bx`, which makes the example apps, needs the repository checkout. `bin/cast2gif.py` is the only part that needs Python.

```bash
bin/record-examples.sh all                 # every cast and GIF
bin/record-examples.sh counter chat        # two examples
bin/record-examples.sh gif counter         # only the GIF of an existing cast
bin/record-examples.sh mp4 counter         # only the MP4 of an existing cast
boxlang bin/bxtui-record-examples.bxs todo --out /tmp/casts      # a cast without the GIF
python3 -I bin/cast2gif.py demo.cast demo.gif --scale 0.8 --colors 48
python3 -I bin/cast2gif.py demo.cast demo.mp4 --crf 28
```

`bin/record-examples.sh` needs the module in `build/module` (see `src/test/run.sh`), `boxlang` and `python3` with Pillow, and `ffmpeg` for the MP4s. Playing a tour takes one to two minutes of real time, because every frame is drawn by the module. `cast2gif.py` takes under a second a cast. Any asciicast v2 file works as input, so the tool also turns casts that other recorders made into GIFs. `python3 -I bin/cast2gif.py --selftest` checks the emulator and the renderer, and `src/test/run.sh tools` runs it where Pillow is installed.

### Tour files

One step on each line, `#` starts a comment:

| Line | Does |
| --- | --- |
| `title TEXT`, `size COLS ROWS` | The title of the cast and the screen size (100 by 30 when missing). The size is where the app is drawn, so the example has to fit |
| `pace MS`, `gap MS` | The pause after each key (450) and between the letters of `type` (90) |
| `wait MS` | Moves the clock on: timers fire, toasts go away, an answer streams |
| `key NAME ...` | One or more keys, each followed by the pace: `up`, `enter`, `ctrl+p`, `escape`, `f2`, `space`, a letter |
| `type TEXT` | One key for each letter of the rest of the line |
| `press X Y` | A left mouse press at a column and row counted from 0 |
| `set NAME VALUE` | A setting of the app, for example `set toast 2500` (the examples keep their toasts for ten minutes in the test environment, so a tour shortens them) |
| `action NAME` | Runs an action, for example `action dashboard.start` |
| `live on [MS]`, `live off` | On draws again every MS milliseconds of made up time (100 by default), for views that read more on each frame, such as the terminal panes |

### Add an example

1. Write `examples/NAME/tour.txt`. Try it with `boxlang bin/bxtui-record-examples.bxs NAME --out /tmp/casts` and turn the cast into a GIF to look at it.
2. In `tools/Showcase.bx` add the name to `names()` and a case to `make()` that builds the app on the memory engine at the size it is given (`engine : "memory"`, `width`, `height`, and the test environment when the example has one, so nothing is written outside the temp folder). An example with an `Example.make()` is one line.
3. Run `bin/record-examples.sh NAME` (cast, GIF and MP4), add the GIF and the MP4 link to the readme of the example and to [Examples](../guides/examples.md), and add the name to `bin/record-examples.sh all`. `RecordingsSpec` and `TourSpec` then check the tour, the cast, the GIF size (under 1.5 MB) and the MP4 (under 2 MB).

`bxtop` is recorded this way. Its case in `Showcase::make()` uses the seeded fake provider and the manual interval (the same as `BXTOP_PROVIDER=fake BXTOP_INTERVAL=0`), so the tour takes each sample with `r` and every machine draws the same frames.

## Recordings in specs

A recording replays without a process, so a spec can draw it and compare the screen with a golden file. See [Terminal pane](../guides/terminal.md) for `Recorder::load`, `Recording.finalScreen()` and the `terminal` control, and [Testing](../guides/testing.md) for goldens. `Recording` also has `duration()` and `emulatorAt( ms )`, which `frames` uses.

bx-agents records its chat as an asciicast v2 file (`bxAgents chat --record=demo.cast`). That is a different format from this one and bx-tui has no reader for it.

The site plays these casts in the [replay gallery](../guides/replay-gallery.md); the guide there says how to add a recording to it.
