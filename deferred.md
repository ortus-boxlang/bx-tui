---
title: Deferred items
order: 21
summary: The plan for the bx-tui side of every item that M7, M8 and M9 deferred, with API, shape, tasks and spike results.
---

# Deferred items plan

Closes the deferred lists of [M7](m7.md), [M8](m8.md) and [M9](m9.md). One PR on bx-tui. The Rust side (the `imageDecode` BIF, the `raw` call of the ratatui object) is another PR in MatchBox. Everything here must work when those BIFs are missing.

## Tasks

| # | Item | Done when |
| --- | --- | --- |
| D1 | A second prompt after a confirm comes back cancelled | Root cause fixed, spec runs a confirm, a text and a select in one session, parity script |
| D2 | Hot reload also watches theme files | Spec edits a theme file and sees the new colors with state kept |
| D3 | Markdown tables drawn as real tables | Goldens for wide, narrow, aligned and inline marks cells |
| D4 | `rangeslider`, `breadcrumbs`, `pager`, `searchbox` | Control, tag, specs, goldens, parity on both runtimes |
| D5 | `treetable`, `autocomplete`, `filepicker` | Same |
| D6 | Image decoding (`Decoder`) | PNG and JPEG golden on the JVM, BIF path covered by a stand-in on both runtimes |
| D7 | `engine.raw()`, `sixel` and `kitty` flags, Image emits them | Memory engine records raw writes, goldens show the placement and the half block fallback |
| D8 | JVM streaming transport for the pty | Same `Pty` contract, PtySpec runs on both transports, latency noted |

Order of work: D1, D2, D3, D4, D5, D6, D7, D8, then guides and the milestone lists.

## D1 Prompts after a confirm

Symptom: `confirm()` then any other prompt on the same session gave back a cancelled prompt.

Root cause: a prompt runs a sub `Tui` with `height` set to the rows it needs. `MemoryEngine.present()` replaced its screen with the frame, so after the one row confirm the engine reported a terminal of 1 row. The next prompt got `min( size.height, rows )` = 1 row, its input field fell outside the frame, never took focus, and the queued keys did nothing until the queue drained. Real engines report the terminal, so only the memory engine had the bug.

Fix: the memory engine keeps the terminal size apart from the drawn frame. In inline mode `size()` is the terminal and the screen is the frame; in fullscreen the frame still sets the size, as before. Specs: `MemoryEngineSpec` (inline frame does not shrink the terminal) and `PromptsSpec` style cases in `parity/prompts.bxs` (confirm, text, select, multiselect, password on one session).

## D2 Theme files and hot reload

Theme files are JSON in the app's `themes/` folder:

```json
{ "name": "midnight", "extends": "default", "tokens": { "primary": "#7aa2f7", "button.focus": { "reverse": true } } }
```

```boxlang
themes.load( "themes/midnight.json" )       // Themes: register one file, gives the name
themes.loadFolder( "themes" )               // every *.json in a folder, gives the names
ThemeFiles                                  // mvc: the folder, its files, their stamps
```

`App` loads `themes/*.json` at start. In debug mode the `Reloader` polls the theme files with the view files: a file that changed is loaded again, a new file is registered, the store is marked dirty, the active theme object is read again on the next frame. State is kept. The name in the file wins over the file name. A file that does not parse is logged and the old theme stays.

## D3 Markdown tables

`Markup` reads a GitHub table (a header row, a delimiter row `---`, `:---`, `---:`, `:---:`, then rows) and lays it out as a box table:

```
+-------+-----+
| Name  | Qty |
+-------+-----+
| apple |   3 |
+-------+-----+
```

Column widths follow the content, shrunk to fit the width: the widest columns lose first, cells wrap at the column width, and a table that cannot fit even at the minimum width of 3 per column shows its first columns. Alignment from the delimiter row. Cells keep the inline marks (bold, italic, code, links). Header row uses the `md.bold` token and the rule lines use `md.rule`. A paragraph line that has pipes but no delimiter row stays text.

## D4 New controls

All are focusable unless noted, take `disabled`, and give `change` actions as the M8 controls do.

| Control | Attributes | Keys and mouse | Actions |
| --- | --- | --- | --- |
| `rangeslider` | `low`, `high`, `min` 0, `max` 100, `step` 1, `label`, `showvalue` | left and down, right and up move the active handle, page keys by ten steps, `home`, `end` go to the limit, `space` switches the handle. Mouse: press picks the nearest handle, drag moves it, wheel steps the active one. The handles never cross | `change` `{ low, high }` |
| `breadcrumbs` | `items` (strings or `{ label, value }`), `separator` (` > `), `value` (index of the current one) | left and right move the cursor, `home`, `end`, enter activates. Mouse: press a crumb. When wider than the area the middle crumbs fold into `...` | `change` (index), `activate` (item) |
| `pager` | `page` (1), `pages`, or `total` and `size` | left and right, page keys, `home`, `end`. Mouse: press a number, `<` or `>`. Shows `< 1 ... 4 [5] 6 ... 20 >` with the window folded to fit | `change` (page) |
| `searchbox` | `value`, `placeholder`, `count` (text on the right, such as `3/20`) | The line editor keys of `input`. enter submits, escape clears, a press on the `x` clears | `change` (text), `submit` (text) |
| `treetable` | `nodes` (`{ id, label, values, children, expanded }`), `column` children (`key`, `heading`, `width`, `fill`, `align`) | The keys and mouse of `tree`. The first column draws the tree | `change`, `activate`, `toggle` |
| `autocomplete` | `value`, `options`, `placeholder`, `max` (5 suggestions), `match` (`contains` or `prefix`), `free` (true) | The input keys. Down and up move through the suggestions (shown under the field inside the area), enter takes the highlighted one or submits, escape closes the list | `change` (text), `select` (value), `submit` (text) |
| `filepicker` | `path`, `filter` (a list of patterns such as `*.bx`), `dirsonly`, `hidden` (false), `entries` (an array of `{ name, dir }` that replaces the disk, for tests and for MatchBox when needed) | up, down, page keys, `home`, `end`. enter on a folder goes in, enter on a file selects, backspace or left goes up, right goes into a folder. Mouse: press selects, press again opens | `navigate` (path), `change` (entry), `select` (full path) |

Tags `<bx:rangeslider>` and so on are generated like the others. Theme tokens: `primary`, `muted`, `selected`, `input`, `input.focus`, `header`.

## D5 notes

`treetable` shares the node walk of `tree`. `autocomplete` draws its list inside its own area (the control has no overlay), so give it `height` of one plus `max`. `filepicker` lists with `directoryList` and sorts folders first, then names ignoring case.

## D6 Image decoding

```boxlang
Decoder::decode( source, maxWidth, maxHeight )   // { width, height, rows }, rows = array of height arrays of width 0xRRGGBB integers
Decoder::available()                              // true when a decoder exists on this runtime
Decoder::backend()                                // "imageio", "bif" or "none"
```

The contract is the one of the BIF `imageDecode( source, maxWidth, maxHeight )`: `source` is a path or a binary, the result is box filtered to fit, never enlarged, alpha composited over black, and an unreadable or unsupported file throws a catchable error. On the JVM the class uses `javax.imageio` through `createObject( "java", ... )`. On MatchBox it calls `imageDecode` when it exists; it finds out by calling it with a missing file name inside a try: a "not found" or "can only call functions" error means the BIF is missing (`getFunctionList` is not supported on MatchBox). Without any decoder the Image control draws the alt text, as before.

The Image control gets `src` (a path) and `binary` attributes next to `pixels` and `ppm`. It decodes at `area.width` by `area.height * 2` pixels, and keeps the result in its state until the source or the size changes.

## D7 Raw output, sixel and kitty

Engine contract additions:

```boxlang
engine.raw( bytes )          // boolean. Writes bytes after the frame, as they are. false when the engine cannot
engine.capabilities()        // gains sixel and kitty, booleans, false when unknown
```

The Buffer carries overlays: `frame.overlay( x, y, width, height, bytes )` records a raw payload for a rectangle of cells. The cells under it are blanked by the control. After `present()` the run loop sends `ESC 7`, a cursor move to the cell, the payload and `ESC 8` through `engine.raw()` for each overlay, when the overlays of this frame differ from the last frame or a patch touched their rectangle. The Memory engine records the raw writes (`rawWrites()`), so tests see them.

Image: `protocol` attribute (`auto`, `sixel`, `kitty`, `halfblocks`, `text`). `auto` picks kitty, then sixel, then half blocks, from the capabilities the run loop stores in the frame (`frame.hints()`). Sixel and kitty are encoded in `polyfill/Graphics` in plain BoxLang: sixel with a fixed 6 by 6 by 6 color cube, kitty as chunked base64 RGB (`f=24`). Both need a known cell size to size the bitmap: the encoder scales the picture to `cols * 8` by `rows * 16` pixels, the usual cell box.

Capability detection: `kitty` is true where `images` is `kitty`. `sixel` is true outside tmux and screen when `TERM` has `sixel` or is `foot`, `mlterm` or `contour`, or `TERM_PROGRAM` is `WezTerm` or `iTerm.app`. The user can force both (`sixel`, `kitty` engine options). The Ratatui engine probes `raw( "" )` on the tui object once: when it throws, `raw()` returns false and both flags are false. Limits: raw output is fullscreen only (inline mode cannot know its row), and tmux needs passthrough, so images fall back to half blocks there.

## D8 JVM streaming pty

`Pty::open` picks a transport. On the JVM it starts `python3 -I -c <source>` with `ProcessBuilder`. The python program opens the pty and relays: the child output goes to its stdout as it comes, input arrives on its stdin as lines (`D` plus base64 text, `R rows cols`, `K signal`), `pid` goes to stderr as `pid N`, and the exit code is the process exit code. Closing stdin kills the child, so nothing leaks. `read()` takes the bytes the pipe holds (`available()`), decodes them with an incremental `CharsetDecoder` and never blocks. No spool files and no polling delay in the helper. MatchBox, and a JVM where the process cannot start, keep the file helper (`HelperPty`). `Pty::open( ..., { transport : "files" } )` forces the file helper. Windows stays unsupported for live ptys.

## Spikes

| Spike | Result |
| --- | --- |
| S1 `javax.imageio` from BoxLang: write and read a PNG, bulk `getRGB` | Works. `getRGB` gives negative ints, so mask with `bitAnd( v, 16777215 )`. Headless is fine |
| S2 `ProcessBuilder` from BoxLang with a non blocking read: `available()`, `readNBytes`, `CharsetDecoder.decode( ..., false )` with `compact()` for split characters | Works. A character split across two reads comes out whole |
| S3 MatchBox: `getFunctionList` and `isDefined` for a BIF | `getFunctionList` throws, `isDefined( "imageDecode" )` is false. Calling a missing BIF throws a catchable error ("not located in any scope" or "Can only call functions"), so a try with a missing file tells present from missing |
| S4 the python streaming helper under `ProcessBuilder` | Works. The helper relays output as it comes, input lines `D`, `R`, `K` work, the exit code is the child code (137 for kill -9, 127 for a missing program). Stdin closing kills the child, so it needs stdin held open by the owner (ProcessBuilder does). A size answer arrives about 30 ms after open, with no polling delay of its own |
| S5 MatchBox `server.java` | Missing, so the JVM is found by `structKeyExists( server, "java" )` |

## Decisions

- One function for decoding (`Decoder::decode`), so the control never branches on the runtime.
- Raw output is an optional engine call, never required. Engines without it return false.
- No change to MatchBox from this PR.
- The limits that remain are in the known issues of [design.md](design.md).
