# Wizard

Component tags, the `Wizard`, prompts, debug mode and hot reload in one small "project setup" app.

![The wizard example running](../../docs/assets/recordings/wizard.gif)

The recording is played from [`tour.txt`](tour.txt) by `bin/record-examples.sh wizard`; the video is [`wizard.mp4`](../../docs/assets/recordings/wizard.mp4) and the asciicast is [`wizard.cast`](../../docs/assets/recordings/wizard.cast).

## Run

With the module installed or built (`build/module`):

```bash
boxlang examples/wizard/Launcher.bx
matchbox --module build/module examples/wizard/Launcher.bx
bxtui build examples/wizard     # a native binary with [MatchBox](https://matchbox.boxlang.io) (RUST)
```

Three questions come first, in the scrollback (`Prompts`): a project name, a template and whether to open the wizard. Escape, or no terminal, skips them. Then the app starts in debug mode.

## What it shows

| Part | Where | What to look at |
| --- | --- | --- |
| Component tags | `views/main.bxm`, `components/` | `<bx:use component="section" ...>` with a `<bx:slot />`, and `kv` rows nested inside it. A layout in `layouts/frame.bxm` |
| Wizard | `handlers/Setup.bx` | A four step wizard (three steps and a summary) with a required field, a validator, a select, a multiselect and a checkbox. `wizard.open( app, fn )` shows it as a modal window and gives the answers to `fn` |
| Prompts | `Launcher.bx` `ask()` | `text` with a validator, `select`, `confirm`, and `cancelled()` |
| Debug mode | `Launcher.bx` `main()` | `tui( debug = true )` writes a log to a file. `f12` shows the last lines over the screen. Log level `debug` adds every input event |
| Hot reload | any view, component, layout or theme | Leave the app running, edit `views/main.bxm` or a theme, save: the screen changes within half a second and the state stays |
| Themes | `themes/` | `forest` and `plain`; the wizard picks one |

Try it: run the example, press `f12`, press `w`, finish the wizard, then change a word in `views/main.bxm`.

## Keys

| Key | Does |
| --- | --- |
| `w` | Open the wizard |
| `r` | Forget the project (asks first) |
| `f12` | Debug log overlay |
| `tab`, `enter`, `escape` | In the wizard: move, press, cancel. Enter on `Next` keeps the focus there, so enter again goes on |
| `ctrl+p` | Command palette |
| `q` | Quit |

## Tests

`ExampleWizardSpec` and `parity/examplewizard.bxs` draw 18 cases at 80 by 24 (`src/test/resources/golden/examples/wizard/`), run the prompts on an inline memory session, and edit a copy of the view to check the hot reload. The `test` environment keeps the log in memory with a fixed clock so the overlay is stable.

## Quirks

- The `Launcher.bx` finds its folders next to itself, so the example runs from any folder. The specs use `Example.bx`, whose class names start with `examples.`, so they run from the repository root.
- A wizard window closes while the next frame is drawn, so the last frame after Finish or Escape still shows it. In a real terminal the next key or resize redraws; the cases send `f5` for that.
- The step bar of a wizard with four steps is cut at the window width (`[ ] Summar`).
- Keys of the keymap are off while the wizard modal is open, so `f12` works only outside it.
- On BoxLang a local variable named `session` is the session scope (`session.engine()` fails in TestBox), so the examples call the `tui()` result `terminal` or `screen`.
- `min()` and `max()` take two arguments on MatchBox. The debug overlay used three and failed there; fixed in this change.
- Log lines have the clock of the machine. Pass `clock` to `Example::make` for a fixed one, as the tests do.
