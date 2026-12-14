---
title: Extensions
order: 3
summary: Events, interceptors and plugins.
---

# bx-tui extensions

Status: design, not built. Part of [design.md](design.md). Items marked **spike** must be proven first.

## 1. Two styles, one registry

Both styles ship. They share one registry and one set of events.

| Style | Use it to | Shape |
| --- | --- | --- |
| **Interceptor class** | React to events, observe or change event data | A class whose methods are named after event points |
| **Plugin object** | Contribute controls, themes, actions, key bindings and models | A class with `register( app )` |

A single class can be both: it has `register( app )` and event methods.

## 2. Event points

Points use BoxLang's interceptor service on both runtimes (**spike**: [MatchBox](https://matchbox.boxlang.io) (RUST) documents interceptor registration and announcement support, and M5 starts by proving the same interceptor class on both). Names are camelCase and prefixed with `tui` so they never clash with other modules.

The dotted name is the display and docs name. The interception point is its camelCase form.

| Event | Interception point | Data | Can change data | Can cancel |
| --- | --- | --- | --- | --- |
| `app.started` | `tuiAppStarted` | `app`, `engine`, `capabilities` | no | no |
| `app.stopping` | `tuiAppStopping` | `app`, `exitCode` | `exitCode` | no |
| `frame.before` | `tuiFrameBefore` | `frame`, `reason` | no | no |
| `frame.after` | `tuiFrameAfter` | `frame`, `milliseconds` | no | no |
| `input.key` | `tuiInputKey` | `key`, `modifiers`, `target` | no | yes (consumes the key) |
| `input.mouse` | `tuiInputMouse` | `type`, `x`, `y`, `button`, `target` | no | yes |
| `state.changed` | `tuiStateChanged` | `model`, `key`, `newValue`, `oldValue` | `newValue` | no |
| `action.before` | `tuiActionBefore` | `action`, `context` | no | yes (skips the action) |
| `action.after` | `tuiActionAfter` | `action`, `context`, `result`, `error` | no | no |
| `focus.changed` | `tuiFocusChanged` | `from`, `to` | no | no |
| `window.opened` | `tuiWindowOpened` | `window`, `properties` | `properties` | no |
| `window.closed` | `tuiWindowClosed` | `window` | no | no |
| `theme.registered` | `tuiThemeRegistered` | `name`, `theme` | no | no |
| `theme.changed` | `tuiThemeChanged` | `from`, `to` | no | no |
| `keymap.changed` | `tuiKeymapChanged` | `action`, `shortcut` | no | no |
| `keymap.conflict` | `tuiKeymapConflict` | `shortcut`, `actions` | `resolution` | no |
| `extension.registered` | `tuiExtensionRegistered` | `extension`, `name` | no | no |
| `error.raised` | `tuiErrorRaised` | `error`, `source` | no | no |

Rules, following BoxLang interceptors:

- The handler receives a mutable data struct. It changes only the fields marked above.
- Returning `true` stops later handlers for that event. Where the table says "can cancel", it also cancels the default behavior.
- Handlers run in registration order. A plugin can set `priority`.
- Events fire on the interface thread. Slow work goes through `context.background()`.
- Names stay stable after release. New points are additions, removals follow the deprecation policy.

## 3. Interceptor extensions

```boxlang
// extensions/AuditLog.bx
class {
    function tuiActionAfter( data ) {
        log.info( "action #data.action.name# took #data.context.elapsed()#ms" )
    }

    function tuiInputKey( data ) {
        if ( data.key == "ctrl+q" && data.target.isDirty() ) {
            data.context.confirm( "Discard changes?" )
            return true   // consume the key
        }
    }
}
```

An interceptor class declares nothing else. Methods named after a point are called for it.

## 4. Plugin extensions

```boxlang
// extensions/GitStatus.bx
class {
    this.name     = "gitStatus"
    this.requires = { tui: ">=1.0" }

    function register( app ) {
        app.control( "gitBranch", "extensions.gitstatus.GitBranch" )      // a component class, usable as <bx:gitBranch />
        app.theme( "git-dark", { added: "#9ece6a", removed: "#f7768e" } )
        app.action( "git.refresh", { label: "Refresh git", group: "Git", run: ( context ) => ... } )
        app.bind( "ctrl+g", "git.refresh" )
        app.model( "git", new models.Git() )
    }

    function unregister( app ) {}
}
```

A plugin can contribute:

| Contribution | Call | Notes |
| --- | --- | --- |
| Control | `app.control( name, className )` | Becomes a tag on both runtimes. Must not reuse a built-in name unless `override = true` |
| Theme | `app.theme( name, struct )` | Same as `tui().themes.register()` |
| Action and binding | `app.action()`, `app.bind()` | Shows up in the palette and key help |
| Model | `app.model( name, instance )` | Registered in the store |
| Event handler | `app.on( event, handler )` | A closure instead of an interceptor method |
| Setting defaults | `app.setting( name, default )` | Read with `context.getSetting()` |

## 5. Registration and lifecycle

Where extensions come from, in order:

1. Built in (bx-tui's own: command palette, key help, debug overlay).
2. `extensions/` folder in the app, discovered by convention.
3. `config/Tui.bx`: `extensions = [ "extensions.AuditLog", "mymodule.SomePlugin" ]`.
4. A BoxLang module's `ModuleConfig.bx` can call `tui().extend( className )`, so installing a module adds the extension.

Lifecycle: **discover**, **construct**, **register** (plugins), **announce** `extension.registered`, **run**, **unregister** on exit. Each extension gets `app`, the `context`, a logger and its own settings struct.

## 6. Safety and visibility

- An error in an extension is logged and announced as `error.raised`. By default it does not stop the app. Set `settings.extensionErrors = "fatal"` to fail fast in development.
- Extensions run in-process with full BoxLang access. There is no sandbox, so installing one is as trusted as installing a module.
- In debug mode `tui.log` records each extension registration and every handler that changed event data, with its name.
- `tui().extensions.list()` returns name, version, contributions and status for tooling and the debug overlay.

## 7. Testing extensions

The memory engine runs extensions headless: register the extension, `send()` keys, assert on `toText()` and on recorded events. The conformance suite runs the same extension on both runtimes.

## 8. Open items (decided during M5)

- Whether `priority` is a number or named tiers.
- Whether a plugin can replace a built-in control (`override = true`) in v1.
- Exact thread rules for `context.background()` callbacks that announce events.
