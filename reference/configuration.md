---
title: Configuration
order: 6
summary: The arguments of tui(), the keys of config/Tui.bx and the environment variables bx-tui reads.
---

# Configuration

Three places configure an app: the arguments of `tui()`, the file `config/Tui.bx` of an app folder, and the environment.

## The tui function

`tui()` is the one global function. Every argument is optional, and it returns a `Tui` session. Unknown engine, mode or color words throw `InvalidArgument`, and forcing an engine this runtime does not have throws `EngineUnavailableException`.

| Argument | Default | Meaning |
|---|---|---|
| `debug` | `false` | Turns on debug mode: the log file, the `f12` overlay and hot reload |
| `logLevel` | `"info"` | With `debug`: `error`, `info`, `debug` or `trace` |
| `logFile` | `"tui.log"` | With `debug`: the log file, lines are appended |
| `engine` | `"auto"` | `auto`, `memory`, `tamboui` (JVM) or `ratatui` ([MatchBox](https://matchbox.boxlang.io) (RUST)). `auto` picks the real engine when a terminal is attached, else `memory` |
| `mode` | `"fullscreen"` | `fullscreen` (the alternate screen) or `inline` (the scrollback) |
| `theme` | `"default"` | The starting theme name |
| `color` | `"auto"` | `auto`, `truecolor`, `256`, `16` or `none`. `auto` gives `none` when `NO_COLOR` is set |
| `unicode` | `"auto"` | `auto`, `true` or `false`. `auto` means true |
| `sixel` | `"auto"` | Whether the terminal draws sixel graphics. `auto` asks the environment, and is false on the memory engine |
| `kitty` | `"auto"` | The same for the kitty graphics protocol |
| `keymap` | none | A struct of shortcut to action name |
| `width`, `height` | `80`, `24` | The screen size of the memory engine. A real terminal reports its own size, and `height` is the number of rows of an inline app |

See [Running an app](../guides/running-an-app.md) for the engine selection and the run loop, and [Debugging](../guides/debugging.md) for debug mode.

## config/Tui.bx

The `configure()` function of `config/Tui.bx` in an app folder returns a struct:

| Key | Meaning |
|---|---|
| `settings` | A struct of app settings |
| `theme` | The starting theme |
| `keymap` | Shortcut to action, the global bindings. `ctrl+p` opens the command palette |
| `labels` | Action name to the text of the palette: a string, or `{ label, group }` |
| `environments` | Environment name to a regular expression. The first match wins |

A function named like an environment, such as `development( app )`, is called when it matches, and the struct it returns is merged into `settings`. The environment comes from the option `environment`, then the `ENVIRONMENT` variable, then the host name. The whole folder layout is in [Conventions](../guides/conventions.md).

## Environment variables

| Variable | Effect |
|---|---|
| `NO_COLOR` | Turns colors off when `color` is `auto` |
| `TERM` | `dumb` turns colors and the mouse off. A value with `256color` gives 256 colors. `linux` turns Unicode off |
| `COLORTERM` | `truecolor` or `24bit` gives truecolor |
| `LC_ALL`, `LC_CTYPE`, `LANG` | A UTF-8 value turns Unicode on |
| `ENVIRONMENT` | Picks the environment of `config/Tui.bx` |
| `BOXLANG_HOME` | Where BoxLang looks for the `modules` folder that holds `bxtui`, see [Getting started](../getting-started.md) |

Windows Terminal is detected and counts as truecolor and Unicode. Detection never assumes: any argument above overrides what was detected. See [TamboUI engine](../guides/tamboui.md#capabilities) and [Troubleshooting](../help/troubleshooting.md).
