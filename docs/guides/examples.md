---
title: Examples
order: 24
summary: Eight small apps that run on BoxLang and MatchBox, what each one shows and how it is built.
---

# Examples

Eight apps in the `examples/` folder, one folder each. Together they use the store and models, actions and the keymap, forms and prompts, data controls, tags and the wizard, the terminal pane, a chat screen, a settings screen and a live system monitor. Each has a readme with what it shows, the keys and its quirks.

| Example | Shows | Controls and features | Readme |
| --- | --- | --- | --- |
| `counter` | Store, models, actions, keymap, command palette | `label`, `button`, windows, `toast`, palette | [examples/counter/README.md](https://github.com/ortus-boxlang/bx-tui/blob/development/examples/counter/README.md) |
| `todo` | Forms, lists, prompts, saving | `textinput`, `listbox`, `checkbox`, `form`, a confirm prompt, `save()` and `load()` | [examples/todo/README.md](https://github.com/ortus-boxlang/bx-tui/blob/development/examples/todo/README.md) |
| `dashboard` | Data and live updates | `datagrid`, `gauge`, `sparkline`, `progress`, `tabs`, `log`, timers | [examples/dashboard/README.md](https://github.com/ortus-boxlang/bx-tui/blob/development/examples/dashboard/README.md) |
| `wizard` | Component tags, prompts, the wizard, debug mode | tags, `Wizard`, the `f12` overlay, hot reload | [examples/wizard/README.md](https://github.com/ortus-boxlang/bx-tui/blob/development/examples/wizard/README.md) |
| `terminal` | Terminal panes | the `terminal` control, the emulator, the recorder | [examples/terminal/README.md](https://github.com/ortus-boxlang/bx-tui/blob/development/examples/terminal/README.md) |
| `chat` | A chat terminal like the one in bx-agents: a scrolling transcript, a prompt line, slash commands, tool call rows | `log`, `textarea`, `markdown`, `syntax`, actions, keymap | [examples/chat/README.md](https://github.com/ortus-boxlang/bx-tui/blob/development/examples/chat/README.md) |
| `settings` | A control center like the one in BxOS: pages in tabs, toggles, lists, a theme switch, a confirm window | `tabs`, `toggle`, `listbox`, `select`, themes, windows | [examples/settings/README.md](https://github.com/ortus-boxlang/bx-tui/blob/development/examples/settings/README.md) |
| `btop` | A live system monitor like btop: cpu, memory, disks, network and a sortable process list, sampled off the render path | `gauge`, `progress`, `sparkline`, `table`, `textinput`, timers, a provider interface | [examples/btop/README.md](https://github.com/ortus-boxlang/bx-tui/blob/development/examples/btop/README.md) |

The readmes live in the repository, next to the code, so they are linked to GitHub rather than built into this site.

## Run one

From the repository root, with the module built (see [Getting started](../getting-started.md)):

```bash
BOXLANG_HOME=/tmp/bxhome boxlang examples/counter/run.bxs
matchbox --module build/module examples/counter/run.bxs
```

`BOXLANG_HOME` is the home with `modules/bxtui` pointing at `build/module`. The `btop` example reads the real machine on Linux and macOS (`BTOP_PROVIDER=fake` shows seeded data on any system, `BTOP_INTERVAL=0` samples only when `r` is pressed). The `terminal` example needs `python3` for the pseudo-terminal, as the [terminal pane](terminal.md) does. The MatchBox debug build draws slowly, about a second a frame.

## How an example is built

Every example has the same shape, the [app folder](conventions.md):

| Path | Holds |
| --- | --- |
| `run.bxs` | Starts the app. It works with `boxlang` and with `matchbox --module build/module` |
| `config/Tui.bx` | Settings, theme and keymap |
| `models/` | Reactive models |
| `handlers/` | Actions, one method each |
| `views/` | Template views (`.bxm`), a closure view for the small ones |
| `README.md` | What it shows, how to run it, the controls and keys, a "Quirks" section |

## They are tested

Each example has a spec, `src/test/bx/specs/Example<Name>Spec.bx`, that draws the app in the memory engine at a fixed size and compares the screen with a golden file in `src/test/resources/golden/examples/<name>/`. A parity script, `src/test/bx/parity/example<name>.bxs`, does the same on MatchBox with a few frames. A change to a control that breaks an example fails the build. See [Testing](testing.md).

## Where to start

- To learn the pieces in order: `counter`, then `todo`, then `dashboard`.
- To write views as tags: `wizard`.
- To move a TuiKit screen: `settings`, and [Migrating from TuiKit](migrating.md).
- To move the terminal code of bx-agents: `chat`.
- To see live data that is sampled outside the draw, behind a provider interface that tests replace: `btop`.

Keys of `btop`: `up`, `down`, `pageup`, `pagedown`, `home`, `end` move the selection; `c`, `m`, `p`, `n` sort by cpu, memory, pid or name (again reverses); `s` next sort; `/` filter; `space` pause; `r` refresh now; `+` and `-` slow down or speed up; `t` theme; `?` help; `q` quit.
