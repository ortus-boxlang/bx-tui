# Todo

A task list with a form, a list with check marks, a confirm prompt and persistence in a folder.

![The todo example running](../../docs/assets/recordings/todo.gif)

The recording is played from [`tour.txt`](tour.txt) by `bin/record-examples.sh todo`; the video is [`todo.mp4`](../../docs/assets/recordings/todo.mp4) and the asciicast is [`todo.cast`](../../docs/assets/recordings/todo.cast).

## Run

With the module installed or built (`build/module`):

```bash
boxlang examples/todo/Launcher.bx
matchbox --module build/module examples/todo/Launcher.bx
bxtui build examples/todo     # a native binary with [MatchBox](https://matchbox.boxlang.io) (RUST)
```

Tasks and keys are saved in `~/.config/todo` (or `XDG_CONFIG_HOME`, `APPDATA` on Windows) and read again at the next start. Set `folder` in `config/Tui.bx` to use another folder.

## What it shows

| Part | Where | What to look at |
| --- | --- | --- |
| Form | `handlers/Todo.bx` `add` | A `form` control in a popover window: a required text field with a minimum length, a select and a submit button. A bad value shows its message under the field and nothing is submitted |
| List | `views/main.bxm` | A `listbox` of `{ value, label }` options. The cursor id goes to the model, the details card follows it |
| Checkbox | `views/main.bxm` | `Hide finished` is a `checkbox`; a task is checked with enter in the list |
| Confirm prompt | `handlers/Todo.bx` `remove` | `context.confirm( text, yes, no )` is a modal that answers to `y`, `n`, enter and escape |
| Persistence | `models/Todos.bx`, `handlers/Todo.bx` | The model writes `todos.json` with `jsonSerialize`; `context.save( folder )` and `context.load( folder )` write the app keys and theme as `tui.json` next to it |
| Palette, toast | `config/Tui.bx` | `ctrl+p` lists the actions with the labels of `labels` |

## Keys

| Key | Does |
| --- | --- |
| `up`, `down`, `enter` | Move in the list, check or uncheck the task |
| `n` | New task (form) |
| `d` | Delete the task under the cursor, after a confirm |
| `h` | Hide or show finished tasks |
| `s`, `l` | Save, load |
| `tab`, mouse | Move between the list, the checkbox and the buttons |
| `ctrl+p` | Command palette |
| `q` | Quit |

## Tests

`ExampleTodoSpec` and `parity/exampletodo.bxs` draw 19 cases at 72 by 22 and compare them with `src/test/resources/golden/examples/todo/`. The `test` environment of `config/Tui.bx` saves in `bxtui-todo-example` under the temp folder, which each case deletes first, and keeps toasts on screen.

## Quirks

- The `Launcher.bx` finds its folders next to itself, so the example runs from any folder. The specs use `Example.bx`, whose class names start with `examples.`, so they run from the repository root.
- The closure view builder (`ui.panel(...)`) has no methods for the polyfill controls, so the form is built with `Elements::make( "form", ... )`.
- Keys such as `n` and `d` are off while a form or a modal is open, and a text field takes letters before the keymap does.
