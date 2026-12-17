---
title: Examples
order: 17
summary: Nine small apps that run on the JVM and as native binaries, what each one shows and how it is built.
---

# Examples

Nine apps in the `examples/` folder, one folder each. Together they use the store and models, actions and the keymap, forms and prompts, data controls, tags and the wizard, the terminal pane, a chat screen, a settings screen, a live system monitor and a game with sound. Each has a readme with what it shows, the keys and its quirks.

| Example | Shows | Controls and features | Readme |
| --- | --- | --- | --- |
| `counter` | Store, models, actions, keymap, command palette | `label`, `button`, windows, `toast`, palette | [examples/counter/README.md](https://github.com/ortus-boxlang/bx-tui/blob/development/examples/counter/README.md) |
| `todo` | Forms, lists, prompts, saving | `textinput`, `listbox`, `checkbox`, `form`, a confirm prompt, `save()` and `load()` | [examples/todo/README.md](https://github.com/ortus-boxlang/bx-tui/blob/development/examples/todo/README.md) |
| `dashboard` | Data and live updates | `datagrid`, `gauge`, `sparkline`, `progress`, `tabs`, `log`, timers | [examples/dashboard/README.md](https://github.com/ortus-boxlang/bx-tui/blob/development/examples/dashboard/README.md) |
| `wizard` | Component tags, prompts, the wizard, debug mode | tags, `Wizard`, the `f12` overlay, hot reload | [examples/wizard/README.md](https://github.com/ortus-boxlang/bx-tui/blob/development/examples/wizard/README.md) |
| `terminal` | Terminal panes | the `terminal` control, the emulator, the recorder | [examples/terminal/README.md](https://github.com/ortus-boxlang/bx-tui/blob/development/examples/terminal/README.md) |
| `chat` | A chat terminal like the one in bx-agents: a scrolling transcript, a prompt line, slash commands, tool call rows | `log`, `textarea`, `markdown`, `syntax`, actions, keymap | [examples/chat/README.md](https://github.com/ortus-boxlang/bx-tui/blob/development/examples/chat/README.md) |
| `settings` | A control center like the one in BxOS: pages in tabs, toggles, lists, a theme switch, a confirm window | `tabs`, `toggle`, `listbox`, `select`, themes, windows | [examples/settings/README.md](https://github.com/ortus-boxlang/bx-tui/blob/development/examples/settings/README.md) |
| `bxtop` | A live system monitor: cpu, memory, disks, network and a sortable process list, sampled off the render path | `gauge`, `progress`, `sparkline`, `table`, `textinput`, timers, a provider interface | [examples/bxtop/README.md](https://github.com/ortus-boxlang/bx-tui/blob/development/examples/bxtop/README.md) |
| `minesweeper` | BxMineSweeper: a game with keyboard and mouse, emoji tiles, LED counters and a chiptune soundtrack made with bx-audio | `cellgrid`, `panel`, `card`, `progress`, timers, windows, a sound seam | [examples/minesweeper/README.md](https://github.com/ortus-boxlang/bx-tui/blob/development/examples/minesweeper/README.md) |

The readmes live in the repository, next to the code, so they are linked to GitHub rather than built into this site.

## Run one

With the module built (see [Getting started](../getting-started.md)). The `bxtop` and `minesweeper` examples have dotted class names, so run those from the repository root:

```bash
BOXLANG_HOME=/tmp/bxhome boxlang examples/counter/Launcher.bx
matchbox --module build/module examples/counter/Launcher.bx
```

`BOXLANG_HOME` is the home with `modules/bxtui` pointing at `build/module`. The `bxtop` example reads the real machine on Linux and macOS (`BXTOP_PROVIDER=fake` shows seeded data on any system, `BXTOP_INTERVAL=0` samples only when `r` is pressed). The `terminal` example needs `python3` for the pseudo-terminal, as the [terminal pane](terminal.md) does. The `minesweeper` example plays sound when the bx-audio module is installed and is silent without it.

## How an example is built

Every example has the same shape, the [app folder](conventions.md), and it is the shape of a project made by `bxtui new`:

| Path | Holds |
| --- | --- |
| `Launcher.bx` | The entry: a class with a `main( args )` method. It works with `boxlang`, with `matchbox --module build/module` and, compiled by `bxtui build`, as a native binary |
| `Application.bx` | The settings of the application: its name, and later its mappings and datasources |
| `config/Tui.bx` | Settings, theme and keymap |
| `models/` | Reactive models |
| `handlers/` | Actions, one method each |
| `views/` | Template views (`.bxm`), a closure view for the small ones |
| `README.md` | What it shows, how to run it, the controls and keys, a "Quirks" section |

## See them run

The [gallery](../gallery.md) of the site replays every recording in the browser, with play, pause, seek and speed controls.

Each example has a recording: an animated GIF, an MP4 video (H.264, plays in browsers and QuickTime) and an [asciicast](https://docs.asciinema.org/manual/asciicast/v2/) file (`.cast`, for asciinema players). They are played from the tour of the example, `examples/NAME/tour.txt`, by the real app on the memory engine, so they are the same every time (`bxtop` uses the seeded fake provider and takes each sample with `r`, `minesweeper` uses seed 42 and no sound). See [The recorder tool](../reference/bxtui-record.md#recording-the-examples) for how they are made and how to add one.

| Example | GIF | MP4 | Cast |
| --- | --- | --- | --- |
| `counter` | ![counter example](../assets/recordings/counter.gif) | [counter.mp4](../assets/recordings/counter.mp4) | [counter.cast](../assets/recordings/counter.cast) |
| `todo` | ![todo example](../assets/recordings/todo.gif) | [todo.mp4](../assets/recordings/todo.mp4) | [todo.cast](../assets/recordings/todo.cast) |
| `dashboard` | ![dashboard example](../assets/recordings/dashboard.gif) | [dashboard.mp4](../assets/recordings/dashboard.mp4) | [dashboard.cast](../assets/recordings/dashboard.cast) |
| `wizard` | ![wizard example](../assets/recordings/wizard.gif) | [wizard.mp4](../assets/recordings/wizard.mp4) | [wizard.cast](../assets/recordings/wizard.cast) |
| `terminal` | ![terminal example](../assets/recordings/terminal.gif) | [terminal.mp4](../assets/recordings/terminal.mp4) | [terminal.cast](../assets/recordings/terminal.cast) |
| `chat` | ![chat example](../assets/recordings/chat.gif) | [chat.mp4](../assets/recordings/chat.mp4) | [chat.cast](../assets/recordings/chat.cast) |
| `settings` | ![settings example](../assets/recordings/settings.gif) | [settings.mp4](../assets/recordings/settings.mp4) | [settings.cast](../assets/recordings/settings.cast) |
| `bxtop` | ![bxtop example](../assets/recordings/bxtop.gif) | [bxtop.mp4](../assets/recordings/bxtop.mp4) | [bxtop.cast](../assets/recordings/bxtop.cast) |
| `minesweeper` | ![minesweeper example](../assets/recordings/minesweeper.gif) | [minesweeper.mp4](../assets/recordings/minesweeper.mp4) | [minesweeper.cast](../assets/recordings/minesweeper.cast) |

## They are tested

Each example has a spec, `src/test/bx/specs/Example<Name>Spec.bx`, that draws the app in the memory engine at a fixed size and compares the screen with a golden file in `src/test/resources/golden/examples/<name>/`. A parity script, `src/test/bx/parity/example<name>.bxs`, does the same on [MatchBox](https://matchbox.boxlang.io) with a few frames. A change to a control that breaks an example fails the build. See [Testing](testing.md).

## Where to start

- To learn the pieces in order: `counter`, then `todo`, then `dashboard`.
- To write views as tags: `wizard`.
- To move a TuiKit screen: `settings`, and [Migrating from TuiKit](migrating.md).
- To move the terminal code of bx-agents: `chat`.
- To see live data that is sampled outside the draw, behind a provider interface that tests replace: `bxtop`.
- To build a game with a grid, the mouse and sound: `minesweeper`.

Keys of `bxtop`: `up`, `down`, `pageup`, `pagedown`, `home`, `end` move the selection; `c`, `m`, `p`, `n` sort by cpu, memory, pid or name (again reverses); `s` next sort; `/` filter; `space` pause; `r` refresh now; `+` and `-` slow down or speed up; `t` theme; `?` help; `q` quit.
