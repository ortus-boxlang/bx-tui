# bxtop

![The bxtop example running](../../docs/assets/recordings/bxtop.gif)

The recording is played from [`tour.txt`](tour.txt) by `bin/record-examples.sh bxtop`, with the seeded fake provider and manual sampling, so it is the same on every machine; the video is [`bxtop.mp4`](../../docs/assets/recordings/bxtop.mp4) and the asciicast is [`bxtop.cast`](../../docs/assets/recordings/bxtop.cast).

bxtop is a live system monitor in the style of btop: total and per core cpu with a history graph, memory and swap, mounted disks, network rates with graphs, and a sortable, filterable process list. It runs on BoxLang and on MatchBox, on Linux and macOS. On Windows it shows a notice.

## Run

From the root of the repository:

```bash
boxlang examples/bxtop/Launcher.bx
matchbox --module build/module examples/bxtop/Launcher.bx
```

The `boxlang` launcher limits the JVM to its quick first compiler (`-XX:TieredStopAtLevel=1`), which suits short scripts. bxtop runs for long, and with the full compiler it uses about half the cpu:

```bash
BOXLANG_OPTS="-XX:TieredStopAtLevel=4" boxlang examples/bxtop/Launcher.bx
```

## Build one native binary

bxtop also builds as a single native binary that needs no folder, no BoxLang and no module (see [Native binaries](../../docs/guides/native-binaries.md)):

```bash
MATCHBOX=/path/to/matchbox bin/build-native.sh examples.bxtop
BXTOP_PROVIDER=fake build/native/bxtop
```

`Launcher.bx` is its entry, for the JVM and for the binary: it uses the baked classes and templates when `bin/build-native.sh` made them, and the folder otherwise. `bin/bxtui-bake.bxs` compiles the views and layouts and packs the theme files first; `examples/bxtop/baked/` is generated and git-ignored.

Settings are read from the environment:

| Variable | Does |
| --- | --- |
| `BXTOP_PROVIDER` | `auto` (default), `linux`, `macos` or `fake`. `fake` draws seeded data on any system, also Windows |
| `BXTOP_SEED` | Seed of the fake provider (default 42) |
| `BXTOP_INTERVAL` | Sampling interval in ms. `0` is manual: the screen changes only when `r` is pressed |
| `BXTOP_ENGINE` | `memory` prints one frame instead of drawing in the terminal |

A recorder or a script can drive it with no surprises: `BXTOP_PROVIDER=fake BXTOP_INTERVAL=0 boxlang examples/bxtop/Launcher.bx`, then press `r` to take the next seeded sample.

## What is verified where

| Part | Verified |
| --- | --- |
| Linux provider | On a real Linux machine, on BoxLang and on MatchBox (real `/proc`, `df`, `ps`), and against fixtures |
| macOS provider | Only against fixtures written by hand from the documented output of `sysctl`, `vm_stat`, `ps`, `df` and `netstat -ib`. It has not run on a Mac |
| Windows | Shows a notice; use `BXTOP_PROVIDER=fake` to see the screen |
| Fake provider | Drives every spec and golden screen, so they are the same on any system |

## What it shows

| Part | Where | What to look at |
| --- | --- | --- |
| Provider interface | `lib/Provider.bx` | `prime()`, `begin()`, `sample()`, `close()` and one snapshot struct. Linux, macOS, fake and unsupported providers fill it |
| Quick start | `Example.bx` | `Launcher.bx` passes `quick : true`: the first screen shows at once with empty meters, `begin()` starts the first shell run in the background, and two early ticks fill the meters. Without it (the specs, and manual mode) `make()` waits for the first readings |
| Parsers | `lib/LinuxParse.bx`, `lib/MacParse.bx`, `lib/Parse.bx` | Pure functions on text; the specs run them on fixtures of both systems |
| Async sampling | `lib/ShellProvider.bx` | A detached shell writes one temp file per sample and the next sample reads it, so drawing never waits for `ps` or `df` |
| Sampler | `models/Sampler.bx` | One sample per interval, histories for the graphs, interval steps |
| Processes | `models/Processes.bx`, `lib/Rank.bx` | Sort by cpu, mem, pid or name, filter, selection that follows the pid |
| Timer | `handlers/Bxtop.bx` | `context.every` calls `bxtop.tick`; pause cancels it |
| Themes | `themes/` | `night` and `ember`, `t` switches |

## Keys

| Key | Does |
| --- | --- |
| `up`, `down`, `pageup`, `pagedown`, `home`, `end` | Move the selection in the process list |
| `c`, `m`, `p`, `n` | Sort by cpu, memory, pid or name; again reverses |
| `s` | Next sort |
| `/` | Filter by name, user or pid; `enter` applies, `escape` closes |
| `space` | Pause or resume |
| `r` | Sample now |
| `+`, `-` | Slower or faster interval (250 ms to 5 s) |
| `t` | Switch theme |
| `?`, `f1` | Help, with the data source |
| `q` | Quit |

The smallest supported size is 80 by 24.

## Tests

`ExampleBxtopSpec` runs the parser, provider, sampler, model and format checks of `BxtopChecks`, and draws the cases of `BxtopCases` at 110 by 36 (also 80 by 24 and 150 by 44) with the fake provider, the Linux and macOS fixtures and the Windows notice, comparing with `src/test/resources/golden/examples/bxtop/`. `parity/examplebxtop.bxs` runs the checks and seven of the screens on MatchBox. In the `test` environment the timer interval is 600000 ms and `f11` moves the timers on by one interval, so `tick 3` is three samples.

## Quirks

- Results lag one interval: a sample reads the output of the shell run that the previous sample started.
- Linux cpu is read from `/proc/stat` and `/proc/<pid>/stat` ticks. macOS has no per core data in the commands used, so the per core bars are not drawn there; the process cpu comes from the change of `ps time` over the wall clock.
- Kernel threads are hidden. Kill and signal are not offered.
- The framework redraws the whole tree on each frame, but only when a frame is due (a key, a tick), so a frame costs about 0.1 to 0.3 s on a slow machine and nothing between ticks.
- A Mac has hundreds of processes, so the work for each process is kept small: `Rank.order()` sorts text keys with `listSort()` (an array sort calls back into the runtime for each comparison, slow on MatchBox), the parsers make no static call per process, and the models mark the process list and the snapshot `shallow()` so the store does not watch hundreds of structs. With 500 processes a sample costs about 60 ms on MatchBox.
- On MatchBox a class that calls its own static through the full path is a circular reference: the code uses the short name inside a class.
- A `.bxm` template cannot call a static by a dotted path on MatchBox, so `models/Show.bx` wraps the helpers.
- A tag nested in a tag inside a `bx:loop` repeats the last item on MatchBox, so the core gauges are one flat loop in a two column grid. A grid `gap` also spaces the rows, so there is none.
- `"#"` must be `"##"` in strings and templates; use `char( n )`, not `chr()`.
- bxtop is meant to be built as a native binary later, but that is blocked today. The MatchBox native build cannot render template based views, because the module's component tags do not resolve inside a bundled native binary (spike result).
