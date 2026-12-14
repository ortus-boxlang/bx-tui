---
title: Migrating from TuiKit
order: 20
summary: Move a BxOS screen from TuiKit to bx-tui function by function, and a checklist for the terminal code of bx-agents.
---

# Migrating from TuiKit

This page is for people who keep a terminal app on `TuiKit` (BxOS) or write their own prompts and full screens (bx-agents) and want to move to bx-tui. Both projects were read from a checkout on disk. Nothing was changed in either one.

## What TuiKit is

`TuiKit` is a class in `src/bxos/TuiKit.bx` of [BxOS](https://github.com/ortus-boxlang/bx-os) (BxOS was called BxRig before). It is one object per screen, made with the canvas of [MatchBox](https://matchbox.boxlang.io) (RUST) (`tui = createObject( "rust", "tui.TUI" )`, then `new bxos.TuiKit( tui )`). It draws text, fills and borders on that canvas with hex colours from a palette struct, and it keeps a list of click regions that the screen paints as it paints. A test reads the frame back with `tui.render_to_string( w, h )`.

bx-tui differs in three ways that shape the whole migration:

| TuiKit | bx-tui |
| --- | --- |
| Immediate mode: each frame the screen calls `put`, `fillRect`, `panel` and records `hit` regions by hand | Retained: a view returns an element tree, the controls draw themselves, keep their own state and take their own mouse and keys. You can also draw into a `Buffer` by hand |
| One engine, the [MatchBox](https://matchbox.boxlang.io) canvas | Engines: `TamboEngine` on the JVM, `RatatuiEngine` on [MatchBox](https://matchbox.boxlang.io), `MemoryEngine` for tests |
| Colours are `"#rrggbb"` strings from a `Palette` struct (`BASE`, `MANTLE`, `GREEN`, ...) | Colours are `Color` values, controls ask a theme for tokens (`primary`, `button.focus`, ...) |

TuiKit is used in 25 files of BxOS (14 under `src/bxos`: `Brand`, `BrandPixels`, `ControlCenterView`, `InstallView`, `KeyCaps`, `LookPreview`, `Palette`, `Screensaver`, `ScreensaverEffects`, `ShortcutsPage`, `ThemesPage`, `TimeMachineView`, `TuiKit` itself and `WizardView`, and 11 under `tests`). It works with two more classes: `TuiList` (cursor, scroll and filter of a list, no drawing) and `TuiRunner` (the event loop, with background jobs).

## Three ways to move

1. **Keep the calls.** `src/test/bx/support/TuiKitCompat.bx` in this repository is a port of `put`, `fillRect`, `trunc`, `wrap`, `size`, `rgb`, `toHex`, `mix`, `keybar` and `spark` onto a bx-tui `Buffer`. Copy it, point it at the buffer of a frame and the code of a screen keeps working while you change the rest. It is written from the TuiKit source, and the compatibility spec (below) checks it against bx-tui.
2. **Draw by hand with the new helpers.** `Buffer.write`, `Buffer.fill`, `Color.mix`, `Ui::ellipsize`, `Ui::wrap`, `Ui::bytes` and `Ui::hints` replace the drawing functions one for one.
3. **Rebuild with controls.** Replace a hand drawn list, tab row or modal with the `listbox`, `tabs` and window controls. This removes the hit regions and `TuiList`, and it is where most of the saving is. The rows marked close below say what differs.

## The verdicts

| Verdict | Meaning |
| --- | --- |
| **equal** | The same cells come out for the same input. The compatibility spec compares them |
| **close** | The same job, but the cells or the call differ. The notes say how |
| **missing** | bx-tui has no counterpart. The notes say what to do |

## Function by function

### Colours

| TuiKit | bx-tui | Verdict | Notes |
| --- | --- | --- | --- |
| `rgb( hex )` | `Color::hex( "##00ff78" ).channels()` | equal | Gives `[ 0, 255, 120 ]`. Added in M10 |
| `toHex( r, g, b )` | `Color::rgb( r, g, b ).toHex()` | close | TuiKit clamps and rounds down. `Color::rgb` throws `InvalidColor` for a part outside 0 to 255 or a fraction, so clamp first |
| `mix( a, b, t )` | `Color::hex( a ).mix( Color::hex( b ), t )` | equal | `t` is held to 0..1 and each part rounds down, like TuiKit. Added in M10 |
| `brand( t )` | `cyan.mix( green, t )` | equal | The two colours are yours: TuiKit takes them from the palette |
| `shimmer( x, w, phase )` | A loop of `mix` calls | close | No helper. The formula is in TuiKit: position `x / w`, band `1 - abs( pos - phase ) * 4` clamped, then `mix( brand( pos ), white, band * 0.45 )` |
| `c( hex )`, `setFade( f )` | `bg.mix( colour, fade )` | close | Fade each colour toward the background yourself, or set one dim style on a control |
| `color( name )` | `theme.style( "success" )` | close | A token gives a `Style`, not a string. Register your palette as a theme (below) |
| `setPalette( pal )`, `palette()` | `Themes.register( name, tokens )`, `Themes.extend( ... )`, `context.setTheme( name )` | close | Map `GREEN` to `primary` or `success`, `RED` to `danger`, `OVERLAY` to `muted`, `SURFACE0` to `selected`, `MANTLE` and `BASE` to the backgrounds of your tokens. Theme files in `themes/*.json` are loaded at start |
| `icon( name )`, `setIcons`, `hasIcons` | none | missing | bx-tui has no glyph table. Keep a struct of Nerd Font code points in your app and use `char( inputBaseN( "f015", 16 ) )` when your own switch is on |

A palette struct becomes tokens in a few lines:

```boxlang
themes = new bxModules.bxtui.core.Themes();
themes.register( "frappe", {
    "text"         : { fg : pal.TEXT },
    "muted"        : { fg : pal.OVERLAY },
    "primary"      : { fg : pal.GREEN },
    "success"      : { fg : pal.GREEN },
    "warning"      : { fg : pal.YELLOW },
    "danger"       : { fg : pal.RED },
    "selected"     : { fg : pal.GREEN, bg : pal.SURFACE0, bold : true },
    "button"       : { fg : pal.TEXT, bg : pal.SURFACE0 },
    "button.focus" : { fg : pal.CRUST, bg : pal.GREEN, bold : true },
    "border"       : { fg : pal.SURFACE1 }
} );
```

### Drawing

| TuiKit | bx-tui | Verdict | Notes |
| --- | --- | --- | --- |
| `tui()`, `init( tui )` | A `Buffer` (the frame), or an element tree drawn by `Interaction` | close | There is no canvas object to hold. The frame comes to your view function |
| `put( x, y, s, col, bg, bold, dim )` | `buffer.write( x, y, s, style )` | equal | Build the style with `new Style().foreground( Color::hex( col ) ).background( ... ).bold().dim()`. TuiKit returns the column after the text, `write` returns nothing |
| `fillRect( x, y, w, h, bg )` | `buffer.fill( new Rect( x, y, w, h ), new Cell( " ", style ) )` | equal | TuiKit ignores a zero or negative size, so does `fill` |
| `gtext( x, y, s, bold, phase, bg )` | One `write` per cell with a `mix`ed colour | close | TuiKit paints pieces of 8 characters with a gradient. A `for` over the characters with `Color.mix` gives the same look |
| `trunc( s, w )` | `Ui::ellipsize( s, w )` | equal | Equal for narrow text. TuiKit counts characters, `ellipsize` counts columns, so wide characters (CJK, emoji) cut earlier and never overflow. Added in M10 |
| `wrap( text, width )` | `Ui::wrap( text, width )` | equal | Equal when every word fits. `Ui::wrap` also cuts a word longer than the width and keeps line breaks, and it gives one empty line for an empty text where TuiKit gives none |
| `size( bytes )` | `Ui::bytes( bytes )` | equal | `900 B`, `1.5 KB`, `12 MB`, `1.4 GB`. Added in M10. TuiKit takes this from `Fmt.bytes` |
| `panel( x, y, w, h, title, accent, phase )` | The `panel` control (also `card`, `window`), `border` of `rounded`, `heavy` or `ascii`, a `title` | close | The control draws its own border glyphs and its title. The brand gradient border (`accent`) is missing: draw it by hand with `write` and `mix` |
| `logo( x, y, size, phase, bg )`, `logoSource()` | none | missing | The logo art is BxOS data (the `Brand` class). Draw the lines with `write`, or show a picture with the `image` control |
| `pixelArt( x, y, art, bg )` | The `image` control with `pixels` | close | Same half block technique, two pixel rows per text row. `pixels` takes rows of `#rrggbb` strings, so expand the `art.palette` letters into colours first. TuiKit's `.` for a transparent pixel has no counterpart |
| `starPositions( count, w, h, avoid )` | none | missing | An example only (the screensaver backdrop). It is 12 lines: copy it |

### Pictures

| TuiKit | bx-tui | Verdict | Notes |
| --- | --- | --- | --- |
| `image( x, y, w, h, path, opts )` | `<bx:image src="path" />`, attributes `src`, `mode`, `protocol`, `alt` | close | `src` takes a path or binary and decodes PNG and JPEG with `Decoder` (ImageIO on the JVM, the `imageDecode` BIF on [MatchBox](https://matchbox.boxlang.io)). `protocol` is `auto`, `kitty`, `sixel`, `halfblocks` or `text`. TuiKit returns true or false for drawn, the control always draws something (the `alt` text when it cannot decode) |
| `imagesDefault()`, `setImages( on )`, `hasImages()` | `context.capabilities().images`, `protocol` on the control | close | `protocol="auto"` picks kitty, sixel or half blocks from the engine capabilities. There is no off switch: read your own `BXOS_IMAGES` and build a `label` instead of the `image` |
| `iconTile( x, y, w, h, name, fg )` | none | missing | A letter on a tinted square. Draw a `fill` and one `write` of the first letter |
| `imageOrTile( ... )` | `image` with `alt` | close | When the picture cannot be decoded the control draws the `alt` text in the `muted` token. Check the file first if you want a tile |

### Clicks

| TuiKit | bx-tui | Verdict | Notes |
| --- | --- | --- | --- |
| `clearHits()`, `hit( kind, x, y, w, h, n, m )`, `hitAt( x, y )` | Controls take their own mouse and answer with an action `{ name, value, target }` | close | Delete the hit list. A tab bar gives `change` with the label, a list gives `change` and `activate`, a button gives `click`. In your own painting use `Rect.contains( x, y )` and `Windows.hitTest( x, y )` (gives `{ id, part }`). `Scene.hits()` lists the areas of the elements drawn in the last frame, the last one drawn wins, like `hitAt` |

### Widgets

| TuiKit | bx-tui | Verdict | Notes |
| --- | --- | --- | --- |
| `tabs( x, y, names, active, kind )` | The `tabs` control: children are the panes, `title` on each is the label | close | The control marks the active tab with brackets and draws a rule and the chosen pane. Left and right and the mouse are built in. For the TuiKit chip look set the `button` and `button.focus` tokens |
| `listView( x, y, w, h, list, kind, rowText )` | The `listbox` control (`options` of strings or `{ value, label }`), or `table` for columns | close | Cursor, scrolling, page keys, wheel and mouse are built in. The control draws `> item`, TuiKit draws a filled row with `▸`. `TuiList` is not needed for these (see below) |
| `modal( width, height, title, lines, buttons )` | `context.openWindow( { kind : "modal", title, width, height, content } )` | close | The window draws a titled box, traps focus and keys, and can be moved and resized. Put `label` or `paragraph` elements and `button` elements in `content` and close it with `context.closeWindow()` from a button handler or a key bound to the scope `window:<id>`. Buttons are focusable controls, not `y` and `n` hit regions |
| `confirmModal( width, height, title, lines )` | `context.confirm( message, yes, no )` | close | Enter or `y` is yes, Escape or `n` is no, as in TuiKit. The title and the lines become one message |
| `toast( width, y, text, level )` | `context.toast( message, level )` or the `toast` control | close | A small window at the bottom right, gone after 3 seconds or on a click, with the level (`info`, `warn` or `error`) in its title. TuiKit centres a coloured line at a row you choose (levels `ok`, `warn`, `error`, `info`). The `toast` control takes a `kind` token (`primary`, `success`, `warning`, `danger`) for the colour |
| `keybar( x, y, w, pairs )` | `Ui::hints( pairs, w )` for the text | equal | The text, with pairs that do not fit left out, is equal. Fill the row and write the keys with your styles (the spec does it). Apps that bind keys can list `Keymap.list()` for the pairs. Added in M10 |
| `meter( x, y, w, value, warnAt, critAt )` | The `gauge` control (`value`, `max`, `label`) or `progress` | close | `gauge` draws `label [=====   ] 42/100` with green, yellow and red at 70 and 90 percent (TuiKit: `warnAt` 0.75, `critAt` 0.9, a `━` line). Draw a line by hand if you need the exact look |
| `badge( x, y, text, col )` | The `badge` control (`text`, `kind`) | close | Draws `<text>` in a token colour, TuiKit draws ` text ` on a filled chip. Put your own `write` with a background to keep the chip |
| `spark( x, y, w, values, col )` | The `sparkline` control (`values`, `max`, `unicode="true"`) | close | Same blocks. TuiKit rounds up and never shows a blank: `[ 0, 4, 8 ]` is `▁▄█` there and ` ▄█` here, and `[ 1, 7 ]` is `▂█` there and `▁█` here |

### The helpers around TuiKit

| BxOS | bx-tui | Verdict | Notes |
| --- | --- | --- | --- |
| `TuiList` (items, cursor, scroll, `filter`) | The state inside `listbox`, `table`, `datagrid` | close | The controls keep cursor and scroll. A text filter is not a built in attribute of `listbox`: filter the `options` array yourself, with a `searchbox` or `textinput` above the list |
| `TuiRunner` (event loop, `onKey`, `act`, `onScroll`, intents) | `tui().run`, or an `App` with handlers, a keymap and actions | close | Keys go to the keymap, then to the focused control. An intent becomes an action handler. Background work uses `context.after( ms, fn )` and `context.every( ms, fn )`; there is no counterpart to `BackgroundJob` with its spinner and Ctrl+C cancel |
| `render_to_string( w, h )` in tests | `MemoryEngine`, `Buffer.toText( true )` | close | Draw in the memory engine at a fixed size and compare with a golden file. See [Testing](testing.md) |

## What does not move

- The Nerd Font icons, the logo and the `BrandPixels` art stay BxOS data.
- The screensaver effects (`Screensaver`, `ScreensaverEffects`) draw by the cell with timing; port them to a `Buffer` with the table above, there is nothing to map.
- bx-tui has no `Palette` class: a Catppuccin, brand gradient or themes folder palette is a set of tokens in a theme file.

## Check the claims

`src/test/bx/specs/TuiKitCompatSpec.bx` runs `src/test/bx/support/TuiKitChecks.bx`. It draws one screen (a title, a list of names cut to 18 columns with their sizes, a wrapped note and a key bar) with the TuiKit port and with bx-tui and compares the cells. It also compares each function marked equal on its own: `trunc` on seven inputs, `wrap` on four, `size` on nine, `mix` and `rgb` on five, and the keybar text at three widths. A parity script `src/test/bx/parity/tuikit.bxs` runs the same list on [MatchBox](https://matchbox.boxlang.io). The rows marked close are covered by cases that show the difference, so the page cannot drift.

## Recorders

BxOS keeps four recorders in `tools/`: `record-controlcenter.py`, `record-timemachine.py`, `record-wizard.py` and `record-term.py`. Each is a Python script that runs a command in a pty, plays scripted keys, emulates the screen with `pyte`, draws each frame with Pillow and encodes an MP4 and a GIF with `ffmpeg`. `record-term.py` is the general one (`--cmd`, `--script` with `[ seconds, action, screenshot ]` steps, `--cols`, `--rows`); the other three are fixed to one screen. The rest of `tools/` (`gen-*.py`, `render-icon-theme.js` and others) makes assets and is not a recorder.

`bin/bxtui-record.bxs` replaces the pty, key script and emulator part: `record` runs the command and writes the session, `frames` prints the screen at the times you give. It stays out of image encoding on purpose. To keep the Pillow and `ffmpeg` step, ask for the frames as JSON (`--format json`: one line per frame with the cell grid, colours and flags) and feed them to the drawing code of `record-term.py` in place of its `pyte` screen. See [the recorder tool](../reference/bxtui-record.md). `record` takes the same idea as the `--script` of `record-term.py`, as a text file of `wait`, `keys` and `key` lines.

## bx-agents

[bx-agents](https://github.com/ortus-boxlang/bx-agents) does not use `TuiKit`. Its terminal code is a Java package (`ortus.boxlang.bxagents.tui`, built on TamboUI over JLine) that BoxLang code calls through `createObject( "java", ... )`. Its pieces, and where bx-tui stands:

| bx-agents | bx-tui | Verdict | Notes |
| --- | --- | --- | --- |
| `Terminal::isInteractive()` (asks `TuiScreen.isInteractive()`) | `context.capabilities().interactive` | equal | Both say whether a terminal is present. bx-tui reports it for the engine in use (`TamboEngine` asks `TerminalBridge.isInteractive()`, `RatatuiEngine` asks `cliIsTerminal()`) |
| `PrompterFactory` (full screen prompter or plain lines) | `tui( mode = "inline" )` and `Prompts` | close | bx-tui does not ship a numbered lines prompter. Check `capabilities().interactive` and keep your own `PlainPrompter` for pipes and CI |
| `TuiPrompter.select( title, choices, current, help )` | `Prompts.select( message, choices, { default } )` | close | `choices` are values or `{ value, label }`. `help` has no field: put it in the message |
| `TuiPrompter.multiSelect( title, choices, help )` | `Prompts.multiselect( message, choices, { default } )` | equal | Returns an array |
| `TuiPrompter.text( title, help, default, secret, required )` | `Prompts.text` and `Prompts.password`, with `validate` | close | `required` is a `validate` that returns a message for an empty value. `secret` is `password` |
| `TuiPrompter.confirm( title, help, default )` | `Prompts.confirm( message, default )` | equal | Keys `y`, `n`, Enter takes the default |
| `TuiPrompter.review( title, lines, choices )` | A modal window with a `paragraph` and `button` elements, or the summary step of `Wizard` | close | No single call |
| `TuiPrompter.note( title, lines )`, `record( key, label, value )`, `forget( key )`, `progress( step, steps )` | The `Wizard` (steps, summary) and the `progress` control | close | The running list of answers shown beside the questions is not a control: build it from `label` elements |
| `TuiPrompter.paint( style, text )` | Theme tokens and `Ansi` | close | `accent`, `ok`, `muted`, `warn`, `error` and `bold` map to `primary`, `success`, `muted`, `warning`, `danger` and `title` |
| Esc and Ctrl+C give `BxAgents.WizardAbort` | `Prompts.cancelled()` is true after Escape | close | Translate `cancelled()` into your abort |
| Chat screen: header, scrolling transcript, message box, hint row, slash menu, `/settings`, notes, sessions, `@file` and pictures, context meter, prompt styles | `log`, `textarea`, `markdown`, `syntax`, `listbox`, the command palette, windows, `image` | close | Every part has a control. The chat itself is not a control: see [the chat example](examples.md) for the shape. Keys are the [keymap](actions.md): bind `ctrl+p` and friends to actions |
| Markdown answers with rounded tables and coloured code blocks | `markdown` and `syntax` | close | bx-tui draws Markdown tables as box tables and highlights code; the theme tokens are `md.*` and `syntax.*` |
| `CastRecorder`, `--record=demo.cast` (asciicast v2: `[ seconds, "o", text ]`, header, `r` for resize) | `Recorder`, [`bxtui-record`](../reference/bxtui-record.md) | close | Both keep only terminal output and size. The bx-tui file is its own JSON line format (`t` in milliseconds, kinds `out`, `in`, `size`, `exit`) and has no asciicast reader or writer yet |
| `StartupSpinner` | `spinner` | equal | One line with a frame that moves on each tick |

Not covered by bx-tui: the vault, the sessions store, `@file` search (`FileIndex`) and clipboard pictures (`ClipboardImage`) are bx-agents features. bx-tui has the `filepicker` control for choosing a path.

A move of bx-agents would start with the prompters (the smallest surface: nine methods that `PlainPrompter`, `ScriptedPrompter` and `TuiPrompter` already share), then the chat screen. `ScriptedPrompter` maps to the memory engine with queued keys.
