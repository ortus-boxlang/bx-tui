# sampleapp

A bx-tui app made with `bxtui new --template=counter`. A counter with buttons, a goal, a toast, windows and two themes.

```text
app/
  config/Tui.bx    settings, theme, keymap and palette labels
  models/          state: each file is a model, named after its file
  handlers/        actions: every public method is handler.method
  views/main.bxm   the screen
run.bxs            starts the app on the JVM
run-native.bxs     the entry of the native binary (bxtui build)
tests/specs/       TestBox specs, and tests/golden/ the screens they compare
```

## Commands

```bash
bxtui run                    # run it
bxtui run --debug            # with the log, the f12 overlay and hot reload
bxtui test                   # run the specs and the golden screens
bxtui test --update-golden   # accept the screens as they are now
bxtui lint                   # check the views and the keys
bxtui actions                # list every action and what is bound to it
bxtui add handler orders     # add a handler, model, view, layout, component or theme
```

The specs need [TestBox](https://www.ortussolutions.com/products/testbox): `box install` puts it in `testbox/`.
