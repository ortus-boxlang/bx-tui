# Counter

The smallest app that uses the whole model: a store with one model, actions, a keymap, the command palette, windows and toasts, and two themes.

![The counter example running](../../docs/assets/recordings/counter.gif)

The recording is played from [`tour.txt`](tour.txt) by `bin/record-examples.sh counter`; the video is [`counter.mp4`](../../docs/assets/recordings/counter.mp4) and the asciicast is [`counter.cast`](../../docs/assets/recordings/counter.cast).

```text
╭─ Counter ────────────────────────────────────────────────────────────╮
│╭─ Count ─────────────────────────╮ ╭─ Goal 25 ──────────────────────╮│
││               _                 │ │ [==                     ]   8% ││
││               _|                │ │ 23 to go                       ││
││              |_                 │ │ next milestone 10              ││
││             step 5              │ │ <ok>                           ││
```

## Run

With the module installed or built (`build/module`):

```bash
boxlang examples/counter/Launcher.bx
matchbox --module build/module examples/counter/Launcher.bx
bxtui build examples/counter     # a native binary with [MatchBox](https://matchbox.boxlang.io) (RUST)
```

Without a terminal (a pipe, CI) the example draws one frame on the memory engine and prints it.

## What it shows

| Part | Where | What to look at |
| --- | --- | --- |
| Store and model | `models/Counter.bx` | A model extends `Model`; any change marks the store dirty, so the view draws again. `big()` turns the count into three rows of digits |
| Actions | `handlers/Counter.bx` | Every public method is an action, `counter.increment` and so on. The same action runs from a key, a button and the palette |
| Keymap | `config/Tui.bx` | `up`, `+`, `down`, `-`, `s`, `r`, `t`, `?`, `q`. Two keys may lead to one action |
| Palette | `config/Tui.bx` `labels` | `ctrl+p` opens the palette. `labels` gives the actions readable names |
| Windows | `handlers/Counter.bx` | `help` opens a popover that lists the keys. `reset` opens a confirm modal |
| Toast | `handlers/Counter.bx` | A toast every 10th count, `context.toast( text, level, milliseconds )` |
| View, layout | `views/main.bxm`, `layouts/frame.bxm` | Tags: `card`, `label`, `progress`, `sparkline`, `logview`, `badge`, `button`, `spacer` |
| Themes | `themes/*.json` | `night` and `sunset` (`t` switches). A theme is a JSON file of tokens, so a control never holds a color |
| Entry | `Launcher.bx`, `Application.bx` | `Launcher.bx` is a class with a `main( args )` method that starts the app. MatchBox only creates classes it saw at compile time, so its `classes()` names them. `Application.bx` holds the application name |

## Keys

| Key | Does |
| --- | --- |
| `up`, `+` / `down`, `-` | Count up or down by the step |
| `s` | Step 1, 5, 10 |
| `r` | Reset (asks first) |
| `t` | Switch theme |
| `?` | List the keys in a window |
| `ctrl+p` | Command palette |
| `tab`, `enter`, mouse | Press the buttons |
| `q` | Quit |

## Tests

`src/test/bx/specs/ExampleCounterSpec.bx` draws 17 cases (keys, palette, windows, confirm, mouse) at 72 by 22 on the memory engine and compares them with `src/test/resources/golden/examples/counter/`. `src/test/bx/parity/examplecounter.bxs` does the same on MatchBox. Refresh the goldens with `UPDATE_GOLDEN=1`. The cases run in the `test` environment, which keeps toasts on screen so a golden does not depend on the clock.

## Quirks

- The `Launcher.bx` finds its folders next to itself, so the example runs from any folder. The specs use `Example.bx`, whose class names start with `examples.`, so they run from the repository root.
- Themes are loaded in file name order, and a theme can only extend one that was loaded before it. `sunset` extends `night`, and a theme called `dawn` would not find its parent.
- A palette lists every public handler method, including helpers such as `counter.closeHelp`. Name them in `labels`; they cannot be hidden.
