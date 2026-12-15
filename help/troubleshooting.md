---
title: Troubleshooting
order: 3
summary: Fixes for errors, colors, Unicode, graphics, terminal size, the terminal pane and native binaries, by operating system.
---

# Troubleshooting

Each entry names what you see, the cause and the fix. All of it comes from the behavior of the module and its tests. If your problem is not here, see [Getting help](getting-help.md).

## NoTerminal is thrown

`engine = "tamboui"` or `"auto"` with `mode = "fullscreen"` needs a terminal. A pipe, a file or a CI job has none, and fullscreen throws `NoTerminal`. Run the app in a terminal, use `mode = "inline"` (it writes plain text with no color when nothing is attached), or use `engine = "memory"` for tests. See [TamboUI engine](../guides/tamboui.md#modes).

## EngineUnavailableException

You forced an engine this runtime does not have: `ratatui` on the JVM, `tamboui` on [MatchBox](https://matchbox.boxlang.io) (RUST). Use `engine = "auto"`. On [MatchBox](https://matchbox.boxlang.io) the real terminal engine also needs a [MatchBox](https://matchbox.boxlang.io) build with the `tui` feature. On [MatchBox](https://matchbox.boxlang.io) `mode = "inline"` is not available yet. See [ratatui engine](../guides/ratatui.md#limits-today).

## InvalidArgument from tui()

`engine`, `mode` and `color` accept only the documented words. The message lists the value it got. See [Configuration](../reference/configuration.md#the-tui-function).

## No colors, or fewer colors than expected

`Capabilities::detect` reads the environment and never assumes.

| You see | Cause | Fix |
|---|---|---|
| No color at all | `NO_COLOR` is set, `TERM=dumb`, or no terminal is attached | Unset `NO_COLOR`, use a real terminal, or pass `color = "16"` |
| 256 colors, not truecolor | Truecolor needs `COLORTERM=truecolor` or `24bit` (or Windows Terminal) | Set `COLORTERM`, or pass `color = "truecolor"` |
| 16 colors | `TERM` does not contain `256color` | Set `TERM` to a 256 color terminal type, or pass `color = "256"` |

Detection uses the environment the process is started with. In a session where `TERM` and `COLORTERM` are not passed on (some SSH logins, `sudo`, containers), the result can differ from your local terminal. Print the variables there and force the value with the `color` argument if you know the terminal can show it. Colors are reduced to what the terminal shows, so an rgb color becomes the nearest of the 256 palette or of the 16 names.

## Box drawing characters or other symbols show as `?`

- `unicode` is true when `LC_ALL`, `LC_CTYPE` or `LANG` says UTF-8, and in Windows Terminal. It is false for `TERM=linux`. Set `LANG` to a UTF-8 locale, or pass `unicode = true`.
- In a terminal pane, a child that runs in a C locale echoes non-ASCII typed input as `?`. Set `LANG` in the `env` option of `Pty::open`.
- On BoxLang a named standard output can show non-ASCII box characters as `?` when you capture it. Compare through `fileRead` instead of stdout.

## Images and graphics are missing or stretched

- Detection chooses `kitty` for Kitty and Ghostty, and `halfblocks` in other color terminals, in tmux and in screen. tmux and screen drop graphics escapes without passthrough, so sixel is off there. Set `kitty` or `sixel` to true on `tui()` to force it.
- sixel and kitty output works in fullscreen mode only. Inline mode draws half blocks.
- The image control assumes a cell of 8 by 16 pixels. A terminal with other cells shows a stretched picture.
- On the ratatui engine a graphic can show one frame after the cells.

See [Polyfill controls](../reference/polyfill-controls.md).

## Terminal size

A real terminal reports its own size, and the app gets a resize event when it changes. The `width` and `height` arguments only size the memory engine (80 by 24 by default). In inline mode `height` is the number of rows the app uses, never more than the terminal has. Some controls need room:

- A wizard step bar is cut at the 52 column window width. Use short step titles or a wider window.
- A Markdown table keeps at least 3 columns of width per column and drops the trailing columns when it cannot fit.
- The autocomplete list is drawn inside the control area, so give the control height for its suggestions.

## Windows, macOS and Linux

| Topic | Linux | macOS | Windows |
|---|---|---|---|
| Real terminal on the JVM | Tested in a pseudo-terminal | Same steps, not run on a Mac yet | Windows Terminal is detected; the legacy console is limited by choice |
| Terminal pane and recorder (live pty) | Needs `python3` | Needs `python3` | Not available. Recorded and scripted sessions still work |
| Native binary of `bxtop` | Built and started in a pseudo-terminal in CI | Built in CI, started in CI | Built in CI, not run on Windows yet |
| `bin/build-native.sh` | Yes | Yes | Needs a POSIX shell such as Git Bash |

A live shell in the terminal pane echoes the typed line differently per shell: macOS bash redraws it with readline. Assert on the command output, not on the echo.

## The terminal pane does not start

`Pty::open()` throws `PtyUnavailable` and its message says why: no `python3`, or Windows. Check `Pty::available()` first, and fall back to `ScriptedPty` or show a message. `Tab` moves focus before a control sees it, so the pane forwards `ctrl+i`, and `shift+tab` or a click leaves the pane. See [Terminal pane](../guides/terminal.md).

## Examples cannot find their classes

`bxtop` resolves its classes from the working folder (they are named `examples.bxtop.*`). Run it from the root of the repository: `boxlang examples/bxtop/Launcher.bx`. On [MatchBox](https://matchbox.boxlang.io) pass the module: `matchbox --module build/module examples/bxtop/Launcher.bx`.

## A native binary cannot find a template or a theme

- Bake and build from the same folder, because the baked templates are included by their path under the working folder. `bin/build-native.sh` does this from the root of the repository.
- [MatchBox](https://matchbox.boxlang.io) names a module after its folder, so copy the module to a folder named `bxtui`. `--module` does not load a module whose folders are symbolic links, so copy the folders.
- Debug mode and hot reload work only from source. A binary has no files to watch.
- A template written while the program runs cannot be compiled: the runner has no compiler.

See [Native binaries](../guides/native-binaries.md#limits).

## A view works on one runtime and not on the other

Known differences between BoxLang 1.19 and [MatchBox](https://matchbox.boxlang.io), with the workaround for each, are in the known issues table of the [design](../project/design.md). Keep loop bodies flat on [MatchBox](https://matchbox.boxlang.io), double a literal hash (`"##"`) in strings, and use `char( n )` where `chr()` does not exist.

## Finding out what the app did

`tui( debug = true )` writes `tui.log` (levels `error`, `info`, `debug`, `trace`), shows the last log lines on `f12` and reloads views when their files change. Secrets are redacted. See [Debugging](../guides/debugging.md).
