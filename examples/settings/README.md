# settings

A control center in the style of the BxOS one: pages in tabs, toggles, lists, selects, a theme switcher built on theme files and confirm windows.

![The settings example running](../../docs/assets/recordings/settings.gif)

The recording is played from [`tour.txt`](tour.txt) by `bin/record-examples.sh settings`; the video is [`settings.mp4`](../../docs/assets/recordings/settings.mp4) and the asciicast is [`settings.cast`](../../docs/assets/recordings/settings.cast).

## Run

```text
boxlang examples/settings/Launcher.bx
matchbox --module build/module examples/settings/Launcher.bx
```

At a terminal it opens the full screen app. With no terminal (a pipe, CI) it draws one frame on the memory engine and prints it.

## What it shows

| Page | Controls |
| --- | --- |
| General | `toggle`, `textinput`, `slider`, `segmented`, `radiogroup`, `select` |
| Appearance | `listbox` as the theme switcher, a live preview with `badge`, `progress`, `gauge`, `sparkline`, `heat`, `code` and `markdown`; the theme files in `themes/` (nord, dracula, solarized, tokyo, gruvbox) |
| Network | `table` with a selectable row, `radiogroup`, `segmented`, `toggle`, `button`, `paragraph` |
| Storage | `gauge`, `sparkline`, `multiselect`, a confirm window before the caches are cleared |
| About | `markdown`, `button`, a confirm window before everything is reset |

Around them: `tabs`, `panel` with rounded borders, a status row that counts unsaved changes, toasts, and the command palette (`ctrl+p`).

## How it is built

- `config/Tui.bx` sets the layout and the keymap. `layouts/frame.bxm` draws the window and the key help.
- `models/Settings.bx` is one reactive model: the values, the saved values, the theme and a few lists. Every control has the id of its setting, so one action, `settings.set`, stores any change (`context.event().target` is the id).
- `handlers/Settings.bx` has `set`, `pickTheme` (calls `context.setTheme()`), `save`, and two actions that open `context.confirm()` windows.
- `views/main.bxm` is the whole UI as one template. Controls that hold state (toggles, inputs) are keyed `id + generation`, so a reset starts them again from the defaults.
- `themes/*.json` are theme files. The app loads them at start and the list shows `context.themeNames()`.

## Keys

| Key | Does |
| --- | --- |
| `tab`, `shift+tab` | Move between controls |
| `left`, `right` | Change the page while the tabs have the focus |
| `space`, `enter` | Toggle or choose |
| `ctrl+s` | Save |
| `ctrl+r` | Reset everything (asks first) |
| `ctrl+p` | Command palette |
| `y`, `n` | Answer a confirm window |
| `q` | Quit |

## Tests

`src/test/bx/specs/ExampleSettingsSpec.bx` draws ten cases at 80 by 24 and compares them with `src/test/resources/golden/examples/settings`. `src/test/bx/parity/examplesettings.bxs` does the same on MatchBox. `UPDATE_GOLDEN=1` rewrites the goldens.

## Quirks

- `bx:divider` has no fixed height, so it takes a share of a column unless you give it `height="1"`. The tabs show the chosen page as `[Page]`; there is no tab style token yet.
- A control keeps its own state by id, so a view cannot push a new value into it. The example changes the id (a generation number) to start a control again.
- A `#` in a template string must be written `##`, and not at all inside a single quoted string of an attribute expression: the example builds the Markdown headings with `repeatString( char( 35 ), 2 )`.
