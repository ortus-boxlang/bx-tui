# BxMineSweeper

A minesweeper game with keyboard and mouse, emoji tiles, big LED counters and a chiptune soundtrack made with bx-audio. The music speeds up as the field clears and turns tense near the end.

![The minesweeper example running](../../docs/assets/recordings/minesweeper.gif)

The recording is played from [`tour.txt`](tour.txt) by `bin/record-examples.sh minesweeper`; the video is [`minesweeper.mp4`](../../docs/assets/recordings/minesweeper.mp4) and the asciicast is [`minesweeper.cast`](../../docs/assets/recordings/minesweeper.cast).

## Run

From the root of the repository, with the module installed or built (`build/module`):

```bash
boxlang examples/minesweeper/Launcher.bx
matchbox --module build/module examples/minesweeper/Launcher.bx
```

Without a terminal (a pipe, CI) the example draws one frame on the memory engine and prints it.

## Sound

Sound needs the bx-audio module (`install-bx-module bx-audio`). bx-tui does not depend on it: only this example uses it.

- Without bx-audio, or without a sound device, the game is silent and says why in the `?` window.
- On MatchBox, sound needs the native build of bx-audio.
- `m` mutes and unmutes.

| Variable | Default | Does |
| --- | --- | --- |
| `BXMINES_LEVEL` | `easy` | `easy` (9 by 9, 10 mines), `medium` (16 by 16, 40), `hard` (16 by 30, 99) |
| `BXMINES_SEED` | `0` | Seed of the mines. `0` gives a new field each game; any other number gives the same field every time |
| `BXMINES_SOUND` | `speakers` | `speakers`, `memory` (plays to nothing, for tests), `off` |
| `BXMINES_ENGINE` | `auto` | The terminal engine. `memory` prints one frame |

## What it shows

| Part | Where | What to look at |
| --- | --- | --- |
| The `cellgrid` control | `views/main.bxm` | A grid of cells with a cursor. Arrows send `change`, enter, space and the mouse send `activate` with the button |
| Model | `models/Board.bx` | The rules: a seeded field, the first move is always safe, flood fill, chords, flags, win and loss |
| Actions | `handlers/Mines.bx` | Every move goes through `settle()`, which picks the sound, the music speed and the end window |
| A seam for sound | `lib/SilentSound.bx`, `lib/ChipSound.bx`, `lib/Speakers.bx` | The handler only talks to a player. `Speakers` tries bx-audio by calling it and falls back to a silent player, so specs use a fake |
| Music and effects | `lib/ChipTunes.bx` | An original tune, a bass line and drums, built with bx-audio functions at start up. No sound files |
| LED digits | `lib/Digits.bx` | Seven segment digits in three rows of text |
| Timers | `handlers/Mines.bx` `start` | `context.every()` redraws the clock once a second while a game runs |
| Theme | `themes/minefield.json` | Checkerboard tiles, a neon color for each number, the cursor and the LED counters are tokens |
| Run on both | `Example.bx`, `Launcher.bx` | MatchBox only creates classes it saw at compile time, so `Example.factory` names them |

## Keys

| Key | Does |
| --- | --- |
| arrows, `h` `j` `k` `l` | Move |
| `space`, `enter`, left click | Open a cell (on an open number: chord) |
| `f`, right click | Flag or unflag |
| `c`, middle click | Chord: open the neighbours of a number whose flags are all set |
| `r`, `n` | New game |
| `d` | Next level |
| `m` | Mute |
| `?` | Keys and sound status |
| `q` | Quit |

## Tests

`src/test/bx/specs/MinesweeperBoardSpec.bx` checks the rules. `src/test/bx/specs/ExampleMinesweeperSpec.bx` draws 12 cases (keys, mouse, win, loss, levels, help, mute) at 80 by 24 on the memory engine with seed 42 and a fake player, and compares the screen and the sounds that were played with `src/test/resources/golden/examples/minesweeper/`. `src/test/bx/parity/exampleminesweeper.bxs` does the same on MatchBox. Refresh the goldens with `UPDATE_GOLDEN=1`.

## Quirks

- Run from the repository root: classes are found from the working folder.
- The tunes are built when the game starts, which takes about half a second.
- The `hard` level needs 80 columns.
- Some emoji (🟦 ❌ ⬛ ⏱ ✅ ⏳) are measured as one column by bx-tui, so the game avoids them.
