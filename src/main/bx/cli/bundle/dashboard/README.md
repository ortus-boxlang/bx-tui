# Dashboard

Live fake machine metrics: gauges, sparklines, progress bars, a table, a data grid and a log, in tabs, moved by a timer.

![The dashboard example running](../../docs/assets/recordings/dashboard.gif)

The recording is played from [`tour.txt`](tour.txt) by `bin/record-examples.sh dashboard`; the video is [`dashboard.mp4`](../../docs/assets/recordings/dashboard.mp4) and the asciicast is [`dashboard.cast`](../../docs/assets/recordings/dashboard.cast).

## Run

With the module installed or built (`build/module`):

```bash
boxlang examples/dashboard/Launcher.bx
matchbox --module build/module examples/dashboard/Launcher.bx
bxtui build examples/dashboard     # a native binary with [MatchBox](https://matchbox.boxlang.io) (RUST)
```

## What it shows

| Part | Where | What to look at |
| --- | --- | --- |
| Tabs | `views/main.bxm` | `tabs` with three panes; the title of each child is its tab. `left` and `right` switch, so does a click |
| Gauge, sparkline, progress | Overview tab | Gauges turn yellow and red as the value grows; the sparklines show the last values that fit |
| Data grid | Processes tab | `datagrid` with `sortable` and `filterable`: `s` sorts the column under the cursor, `/` filters |
| Log | Log tab | `logview` follows the end; the model writes a line every few ticks |
| Timers | `handlers/Dashboard.bx` | `context.every( ms, fn )` calls `dashboard.tick`; `p` cancels or restarts it. Time moves in the run loop, so a test moves it by hand |
| Seeded data | `models/Metrics.bx` | A small generator (Park and Miller) makes the numbers, so every run and both runtimes draw the same screen |

## Keys

| Key | Does |
| --- | --- |
| `left`, `right` | Switch tab (with the tab bar focused) |
| `tab` | Move focus between the tab bar and the grid or log |
| `s`, `/` | Sort, filter in the grid |
| `p` | Pause or resume the updates |
| `x` | Clear the log |
| `ctrl+p` | Command palette |
| `q` | Quit |

## Tests

`ExampleDashboardSpec` and `parity/exampledashboard.bxs` draw 17 cases at 100 by 30 and compare them with `src/test/resources/golden/examples/dashboard/`. In the `test` environment the timer interval is 600000 ms and the spec binds `f11` to an action that moves the timers on by one interval, so `tick 3` in a case is three timer firings between key presses.

## Quirks

- The `Launcher.bx` finds its folders next to itself, so the example runs from any folder. The specs use `Example.bx`, whose class names start with `examples.`, so they run from the repository root.
- Toasts and timers follow the run loop clock, which is the real clock. Anything a golden shows must not depend on it, so the `test` environment makes them long.
- `iif()` and `de()` do not exist on MatchBox, and nested they fail on BoxLang too. Use a ternary in a `<bx:script>` block or inside `#...#`.
