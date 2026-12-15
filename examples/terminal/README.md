# terminal

Terminal panes inside an app: a real `sh` and `cat` running in pseudo-terminals, drawn with the emulator, side by side or stacked. Where no live program can run, the same panes replay recordings.

![The terminal example running](../../docs/assets/recordings/terminal.gif)

The recording is played from [`tour.txt`](tour.txt) by `bin/record-examples.sh terminal`; the video is [`terminal.mp4`](../../docs/assets/recordings/terminal.mp4) and the asciicast is [`terminal.cast`](../../docs/assets/recordings/terminal.cast).

## Run

```text
boxlang examples/terminal/Launcher.bx
matchbox --module build/module examples/terminal/Launcher.bx
```

With Python 3 on Linux or macOS the panes are live: type in the `sh` pane, `tab` to the `cat` pane and type there. On Windows, without Python 3 or with no terminal attached (a pipe, CI) the panes replay `recordings/shell.rec` and `recordings/cat.rec`. `BXTUI_REPLAY=1` forces the replay.

## What it shows

| Part | Where |
| --- | --- |
| The `terminal` control with `command` (live) and `recording` (replay) | `views/main.bxm` |
| `Pty::available()` to pick the mode, with the reason shown in the header | `models/Panes.bx` |
| Panes that follow the layout: `f2` switches a `grid` between two columns and one | `handlers/Panes.bx` |
| The emulator: colors, cursor movement, the prompt coloured through `PS1` | the panes |
| A recorder: `record.bxs` records `scripts/shell.sh` and `scripts/cat.sh` into `recordings/` | `record.bxs` |

## Keys

| Key | Does |
| --- | --- |
| any key | Goes to the program of the focused pane |
| `tab`, `shift+tab` | Switch pane (the app takes them before the pane) |
| `f2` | Stack the panes or put them side by side |
| `shift+pageup`, `shift+pagedown` | Scrollback of the focused pane |
| `ctrl+q`, `ctrl+c` | Quit. The run loop ends on `ctrl+c` before any pane sees it, so a program in a pane cannot receive it; send an interrupt with `ctrl+\` style keys or `ctrl+d` instead |

## Record again

```text
boxlang examples/terminal/record.bxs
```

Needs Python 3. The recordings are fixed 10 ms apart, so a file only depends on the chunks the program wrote. They are 38 by 20, the size of a pane at the 80 by 24 start.

## Tests

`src/test/bx/specs/ExampleTerminalSpec.bx` draws the panes in replay mode, one chunk of each recording for each frame, and compares five cases with `src/test/resources/golden/examples/terminal`. A live case runs a real `sh` and is skipped when `Pty::available()` is false. `src/test/bx/parity/exampleterminal.bxs` runs the replay cases and a live check on MatchBox.

## Quirks

- The run loop quits on `ctrl+c` always, so a program in a pane never gets that key. `ctrl+d` and the other control keys reach it.
- On MatchBox the live panes use the spool file transport and appear about 15 ms plus a frame after the program writes.
- The live `sh` and `cat` are stopped when the app ends (`Launcher.bx` closes them); a crash leaves them to the helper, which stops after 120 seconds without a sign of life.
