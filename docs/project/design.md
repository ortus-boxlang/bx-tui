---
title: Design
order: 2
summary: The approved design for bx-tui.
---

# bx-tui design

Status: approved plan v5, not built yet. Nothing here is code. Items marked **spike** must be proven before we rely on them. The event and extension design is in [extensions.md](extensions.md).

## 1. Goal

`bx-tui` is **the** terminal UI module for BoxLang. One API and one design that behave the same on:

- the JVM (`boxlang`, `bx`, MiniServer, any JVM host), and
- native binaries built with [MatchBox](https://matchbox.boxlang.io) (RUST) (the Rust runtime).

An app written against `bx-tui` must not know which runtime it runs on. When the two runtimes differ, [MatchBox](https://matchbox.boxlang.io) changes to match BoxLang, unless the feature is a blatant JVM-only one.

First consumers: BxRig (replaces its `TuiKit`), bx-agents, and the BxRig developer tools (the terminal recorders).

### Non-goals

- A web or GUI toolkit.
- Wrapping ratatui one to one. We use its ideas (cell buffer, layout constraints, stateful widgets), not its Rust types.
- Terminals without cursor addressing. They get plain text at most.

### Principles

1. **One contract.** The `bx-tui` API is the only documented way to build a TUI. [MatchBox](https://matchbox.boxlang.io)'s `tui.TUI` becomes an internal backend.
2. **Parity with BoxLang.** Same behavior on both runtimes. Any difference is a bug in [MatchBox](https://matchbox.boxlang.io) unless it is JVM-only by nature.
3. **Conformance over promises.** One shared test suite runs on every engine. An engine is supported only if it passes.
4. **Headless first.** Everything renders into memory. Tests, docs and recordings use that, not a real terminal.
5. **Capabilities are negotiated.** Apps ask what the terminal supports and degrade the same way on every engine.
6. **Convention over configuration**, in the ColdBox style. Every convention folder is optional.
7. **Stable.** Semver, a deprecation policy and a changelog from the first release.

### Naming

- Module slug `bx-tui`, Java and BoxLang package `ortus.boxlang.modules.tui`, one global BIF `tui()`.
- No obscure abbreviations in public names. Mutable builders, immutable value types.
- Minimum BoxLang version: **1.20**. The attribute shorthand (`@click`, `:rows`) needs BoxLang 1.21 (BoxLang#745) and is optional until then.

## 2. What is verified

All checked by running the same script on BoxLang 1.20 and on [MatchBox](https://matchbox.boxlang.io), except where noted.

| Area | Result |
| --- | --- |
| Change listeners | Structs, arrays and class `variables` scopes work on both runtimes through `value.$bx.registerChangeListener( [key], listener )`. One listener per key, a key listener wins over the catch-all, listener return value is stored. Merged in [MatchBox](https://matchbox.boxlang.io) (#208, #209, #211). |
| Not listenable | Queries and class `this` scope (JVM). `arrayClear()`, `arrayPop()` and `arrayDelete()` do not notify (both runtimes). |
| `$bx` convention | `meta`, `$class`, `getTarget()`, `registerChangeListener()`, `removeChangeListener()` on structs, arrays, instances. |
| Template output | `bx:savecontent` with `variable`, `trim`, `append`, `return` matches on both (matchbox#212). |
| Custom tag files | `<bx:_name />` loads `name.bxm` with `attributes`, `caller`, `thisComponent`, start and end modes. Same on both (matchbox#212). |
| Module components | A module's `components/Window.bx` class gives a plain `<bx:window />` tag. Identical output on both for self-closing, with body, inside `savecontent`, and parent to child through `context.findClosestComponent()` and `dataCollection`. |
| Custom prefixes | `<tui:panel>` with `<bx:import>` or `<cfimport>` does **not** work on 1.20. |
| Attribute names | `x-on:click` works on both. `@click`, `:rows`, `.prop` work on [MatchBox](https://matchbox.boxlang.io), and need BoxLang 1.21. |
| Body output | Portable with `newBuffer()` plus `processBody( context, body, buffer )`. `context.getBuffer()` is JVM only. |

Known BoxLang oddity: `arrayDeleteAt()` notifies after the removal and ignores the listener result. [MatchBox](https://matchbox.boxlang.io) copies it. Report upstream.

## 3. Entry point

`tui()` is the only global BIF. Every argument is optional.

| Argument | Default | Purpose |
| --- | --- | --- |
| `debug` | `false` | Writes `tui.log` in the working directory, turns on hot reload |
| `engine` | `"auto"` | `"auto"`, `"memory"`, or force `"tamboui"` / `"ratatui"` |
| `mode` | `"fullscreen"` | `"fullscreen"` (alternate screen) or `"inline"` (scrollback) |
| `theme` | `"default"` | Starting theme |
| `color` | `"auto"` | `"auto"`, `"truecolor"`, `"256"`, `"16"`, `"none"` (honors `NO_COLOR`) |
| `unicode` | `"auto"` | `true`, `false` (ASCII fallback) |
| `keymap` | none | A struct or a file path |

```boxlang
tui( debug = true, theme = "tokyo" ).run( view )   // quick script
tui( engine = "memory" )                           // tests
```

A real app is a folder (section 6). The call that starts it, for example `tui().app( path ).run()`, is a proposal to settle in M1.

Forcing an engine the runtime does not have throws `EngineUnavailableException` with a clear message.

## 4. Engines and layers

```
 Views: component tags, closures
 MVC: store, models, handlers, context
 Elements, window manager, themes        (draw into a Buffer)
 Core contract: Buffer, Style, Layout, Event
 Engine strategy: TamboUI | ratatui | memory     (shaded jar, hidden)
```

- **TamboUI** on the JVM. The module jar is shaded so TamboUI and JLine stay invisible.
- **ratatui** on [MatchBox](https://matchbox.boxlang.io), through `matchbox-tui`.
- **memory** everywhere. A pure BoxLang terminal with an in-memory grid of cells.

### Memory engine

- Tests: render a view and compare `toText()` with a golden snapshot.
- Conformance: the reference the other engines are compared with.
- Docs and recordings: `toPng()`, `toAnsi()`, asciicast output.
- Simulation: `send( "ctrl+k" )` and mouse events drive a whole app headless in CI.

### Terminal detection

- Capabilities are detected, never assumed: color depth, unicode, mouse, image protocols, size.
- **No terminal** (pipe, CI, dumb terminal): inline mode prints plain text. Fullscreen fails with a clear error unless `engine = "memory"`.
- **Windows OS**: Windows Terminal and modern consoles (Windows 10 1809+). Legacy ConHost gets the ASCII and 16 color fallback. Windows CI from M2.

### Screen modes

Fullscreen and inline are both in v1. Fullscreen is the default and restores the terminal on exit. Inline renders in the scrollback and serves prompts, progress and spinners.

## 5. Mouse

Mouse input is in v1 from the start and built into every control: click, double click, scroll wheel, drag, and window move and resize. Keyboard always works too. Engines report mouse capability, and the memory engine can simulate it.

## 6. Conventions (ColdBox style)

```
myapp/
  config/Tui.bx        configure(): settings, theme, keymap, windows, environment overrides
  handlers/            action classes
  models/              reactive model classes
  views/               .bxm templates (or closures)
  components/          reusable view plus state
  layouts/             window and screen frames
  themes/              theme JSON or structs
  extensions/          see extensions.md
```

```boxlang
// config/Tui.bx
class {
    function configure() {
        settings = { refreshRate: 1000, title: "Monitor" }
        theme    = "midnight"
        keymap   = { "ctrl+k": "process.kill", "q": "app.quit" }
        environments = { development: ".*dev.*" }
    }
    function development() { settings.debug = true }
}
```

Read settings with `context.getSetting( "title" )`.

## 7. MVC

| Piece | Role | Familiar from |
| --- | --- | --- |
| Model | Class with reactive properties and domain logic | ColdBox model, Pinia store |
| View | Declarative description of what to show | Vue template, Alpine markup |
| Handler | Actions that react to input and call models | ColdBox handler |
| Component | View plus local state, properties, lifecycle | Vue component |
| Store | Application-wide state container (holds models) | Pinia, `Alpine.store` |
| Context | Per-call object giving access to all of the above | ColdBox request context |

Rules: properties flow down, events flow up, models own logic, views never mutate state directly (they call actions).

### Injected references

Every component gets plain references: `variables` (private reactive state), `properties` (read-only, from the parent), `parent`, `store` (global), `environment` (read-only, seeded from process environment variables) and `context`.

Names containing `KEY`, `TOKEN`, `SECRET` or `PASSWORD` are redacted in `tui.log`.

### Reactivity through `$bx`

One mechanism on both runtimes. A model's `variables.$bx.registerChangeListener( listener )` catches setters, `obj.x = y` and direct writes.

- Any change bumps the model's version counter and marks the application dirty. The next frame redraws.
- When a struct or array is assigned, the model attaches a listener to it, so nested changes count.
- `@computed` functions are cached and recomputed when the model's version changes. Reads are not observable, so there is no exact dependency tracking.
- Models reassign arrays or call `touch()` after `arrayClear()`, `arrayPop()` or `arrayDelete()`, and keep arrays of structs instead of queries.

```boxlang
// models/ProcessList.bx
class extends="ortus.boxlang.modules.tui.Model" {
    property name="processes" default=""

    @computed
    function busiest() { return variables.processes.sort( ... ).first() }

    function kill( id ) { variables.processes = variables.processes.filter( ( p ) => p.id != id ) }
}
```

## 8. Context

| Group | Methods |
| --- | --- |
| State | `store`, `variables`, `properties`, `parent`, `environment`, `model( name )`, `getSetting( name )` |
| App | `quit()`, `exit( code )`, `redraw()` |
| Windows | `openWindow( name, properties )`, `closeWindow()`, `toast( message, level )`, `confirm( message )`, `prompt( ... )` |
| Events | `emit( name, data )` (to parent), `announce( name, data )` (application-wide), `on( name, handler )` |
| Input | `focus( id )`, `focused()`, `runAction( name )`, `keys` (the registry) |
| Terminal | `size()`, `capabilities()`, `engine()` |
| Theme | `theme()`, `setTheme( name )` |
| Timing | `after( milliseconds, handler )`, `every( milliseconds, handler )`, `cancel( handle )` |
| Background | `background( () => work, ( result ) => ... )` runs off the interface thread and applies the result on it |
| Logging | `log( message )`, `debug( message )` |

State changes only happen on the interface thread, so there are no races.

## 9. Views

Two ways, both on both runtimes.

### Component tags (module components)

bx-tui is a module. Each control is a component class in its `components/` folder (`Window.bx`, `Row.bx`, `Panel.bx`, `Table.bx`, ...). A component adds its element to its parent's `dataCollection`, and the root renders the finished tree. No underscore, no second parser.

```xml
<bx:window title="Monitor">
  <bx:row>
    <bx:panel title="CPU" fill="1"><bx:sparkline x-bind:data="store.cpu" /></bx:panel>
    <bx:table x-bind:rows="models.processes.items" x-on:select="select">
      <bx:column key="name" heading="Name" />
    </bx:table>
  </bx:row>
</bx:window>
```

- Loops and conditions use `<bx:loop>` and `<bx:if>`.
- **Attribute style: portable first.** `x-on:click` and `x-bind:rows` work on both runtimes. `@click` and `:rows` parse on [MatchBox](https://matchbox.boxlang.io) but not on BoxLang 1.19 (BoxLang#745, 1.21). `ViewCompiler` rewrites all of them before the template runs, so view templates may use either form; examples use `x-` and `#expr#`.
- Tag names share one namespace with core and other modules. None of our names collide with the 49 core components. bx-ui-forms is a web module. Tested with bx-ui-forms 1.2.2 on BoxLang 1.19: its tags `form`, `input`, `select`, `slider` and `textarea` do not overlap the tags of bx-tui, and a template can use both. If bx-tui added components with those names, the tag would go to one of the two modules with no error and no warning, and the winner depends on how the modules sit in the modules folder. So bx-tui ships no component named `input`, `select`, `textarea`, `slider` or `form` in the `bx` namespace, and any future input widget gets a name that cannot clash. Revisit if bx-ui-forms adds `window`, `row`, `panel`, `table` or `column`.

### Closure API

Nested closures, mirroring the markup:

```boxlang
.view( ( ui ) => ui.panel( "Load", () => ui.gauge( store.load ) ) )
```

### Layout

Both models. Flex-style is the default: `fill`, `width`, `height`, `min`, `max`, `gap`, `padding`, `align`. A raw constraints escape hatch (lengths, percentages, ratios) maps straight onto engine layout.

### Events from controls

An event attribute takes an action name or a closure:

```xml
<bx:table x-on:select="process.select" />
<bx:table x-on:select="( e ) => context.model( 'processes' ).select( e.row )" />
```

Closure form is the same in the closure API.

## 10. Controls

One element library. "Core" ships in M4, "polyfill" controls are built in BoxLang on top of core ones in M8.

| Category | Controls | Tier |
| --- | --- | --- |
| Layout | row, column, grid, stack, split pane, scroll view, spacer, panel, card, divider | core |
| Text | label, styled text, paragraph, markdown viewer, code viewer with syntax highlight, log viewer (tail, filter) | core. markdown and syntax: polyfill |
| Text input | text, password, textarea, search box, autocomplete, masked input | text core, rest polyfill |
| Numeric | number stepper, slider, range slider | polyfill |
| Date and time | date picker, time picker | polyfill |
| Choice | select (dropdown), list box, multi select, checkbox, checkbox group, radio group, toggle switch, segmented control | core |
| Collections | list, table, sortable table, data grid (virtual scrolling, column resize, cell edit), tree, tree table | list and table core, grid and tree polyfill |
| Navigation | tabs, menu bar, context menu, breadcrumbs, pager, stepper (wizard), command palette | tabs and menu core, rest polyfill |
| Feedback | progress bar, spinner, gauge, sparkline, bar and line chart, heat strip, badge, toast, tooltip | core |
| Windows | modal, popover, drawer, confirm, prompt | window manager (M6) |
| Files | file picker, directory tree | polyfill |
| Forms | form with validation, field groups, error summary | polyfill |
| Media | image (sixel or kitty where supported, block fallback) | polyfill |
| Terminal | terminal pane (runs a child process in a pseudo-terminal) | M9 |

Every control takes keyboard and mouse input, theme tokens, focus and disabled state, and has a golden snapshot in the memory engine. The element reference (attributes, events, keys) is written as each control lands.

## 11. Actions and shortcuts

Everything is a named action with a label, group and `when` condition. Shortcuts bind to actions. The command palette lists actions.

```boxlang
app.action( "process.kill", {
    label: "Kill process", group: "Processes",
    when: ( context ) => context.variables.selected != 0,
    run:  ( context ) => context.model( "processes" ).kill( context.variables.selected )
} )
app.bind( "ctrl+k", "process.kill" )
app.bind( "g g", "list.top" )     // chords
```

- Scopes: global, window, focused component. The most specific wins.
- `tui().keys` has `list()`, `forScope()`, `forAction()`, `conflicts()`, `rebind()` and `save()`.
- Built on it: key help panel, footer hints, command palette, rebinding editor.
- **Persistence:** rebound keys and the chosen theme are saved per app in the user's config folder (for example `~/.config/<appName>/tui.json`, AppData on Windows). `config/Tui.bx` supplies defaults.

## 12. Windows (in-app)

OpenCode style windows. A window manager polyfill provides z-order, focus trapping, drag, resize, minimize and close. Kinds: modal, popover, toast, palette, drawer. A window is a template or a closure with its own state and key scope.

## 13. Themes

```boxlang
tui().themes.register( "midnight", { primary: "#7aa2f7", danger: "#f7768e" } )
tui().themes.extend( "tokyo", "midnight", { accent: "#bb9af7" } )
tui().themes.load( "themes/" )
```

Shipped themes come from BxRig and bx-agents after an inventory. `theme.registered` and `theme.changed` are announced.

## 14. Events and extensions

Both extension styles ship: interceptor classes for events, and plugin objects with `register()` for contributing controls, themes and actions. See [extensions.md](extensions.md).

## 15. Debug mode and hot reload

`tui( debug = true )` writes `tui.log` in the working directory, never to the terminal. It records the engine and capabilities, input events, actions, state changes with their source, frame timings and dirty reasons, window and focus changes, and errors with stack traces. Levels `info`, `debug`, `trace`. Secrets are redacted. An optional on-screen overlay is toggled by a shortcut.

In debug mode views, components and themes are watched, redrawn on change, and state is kept.

## 16. Pseudo-terminal

A terminal pane control that runs a child process in a pty and shows it, plus an emulator and a recorder. The recorder replaces the `tools/` recorders in BxRig. See the [terminal guide](../guides/terminal.md): neither runtime opens a pty, so both start a Python 3 helper with `systemExecute` and talk to it through spool files.

## 17. Demos at release

- bxtop clone, two builds: JVM using OSHI (shipped with the demo, not with bx-tui), and a [MatchBox](https://matchbox.boxlang.io) build producing a single Rust binary. One `SystemSource` interface with a deterministic fake for golden tests.
- Chat and agent UI (replaces the bx-agents interface).
- File manager.
- Form wizard.
- Log viewer.

## 18. Migration

bx-agents and BxRig migrate together in M10, after an inventory of their elements and themes.

## 19. Gap list

| Runtime | Gap | Plan |
| --- | --- | --- |
| [MatchBox](https://matchbox.boxlang.io) | `exit` component in custom tags, `customComponentsDirectory`, `<bx:module>` | Match BoxLang when an app needs them |
| [MatchBox](https://matchbox.boxlang.io) | `break` or `continue` inside `bx:savecontent` that targets an outer loop | Documented limit |
| [MatchBox](https://matchbox.boxlang.io) | `$bx.meta` for classes has empty properties, annotations, documentation and path | Fill in if a model needs them |
| [MatchBox](https://matchbox.boxlang.io) | Some BIFs missing (for example `structKeyList`) | Add as controls need them, each with a parity test |
| [MatchBox](https://matchbox.boxlang.io) | Tree-shaking for prelude functions used only by `bx:include` files is unchecked | Test, then fix |
| JVM | `@click`, `:rows`, `.prop` attribute names | Handled by `ViewCompiler`; native in BoxLang 1.21 (BoxLang#745) |
| JVM | Queries and the `this` scope are not listenable | Arrays of structs, or `touch()` |
| JVM | `arrayDeleteAt()` notification order | Report to BoxLang |
| Both | No pseudo-terminal API (BoxLang has none, [MatchBox](https://matchbox.boxlang.io) and `matchbox-tui` neither) | Python 3 helper through `systemExecute` and spool files. Windows unsupported until ConPTY |
| [MatchBox](https://matchbox.boxlang.io) | No process stream. `systemExecute` blocks until the process ends and `createObject( "java", "java.lang.ProcessBuilder" )` cannot be constructed (no `String[]`) | The helper is started detached, output is polled from files |
| [MatchBox](https://matchbox.boxlang.io) | A struct with a numeric key (`tabs[ 8 ] = true`) panics the VM | Use string keys such as `"c8"` |
| [MatchBox](https://matchbox.boxlang.io) | `a ?: b ? c : d` groups as `a ?: ( b ? c : d )`, BoxLang as `( a ?: b ) ? c : d` | Use a variable or parentheses |
| [MatchBox](https://matchbox.boxlang.io) | `import pkg.*` does not resolve (`Cannot locate BoxLang source package`) | Import each class |
| BoxLang | A `switch` on strings ignores case, so `case "m"` and `case "M"` are the same case. `==` on strings too | Switch on `ascii( char )` when case matters |
| BoxLang | A class function named like a variable of the class (`escape`) breaks calls to it | Do not reuse a name for a function and a variable |
| Both | A function named `session` or a variable with the name of an import, in any case (`pty` and `Pty`), is rejected or shadowed | Pick other names |

## 20. Milestones

The extensions design is written before M5 starts. Windows OS CI runs from M2.

| # | Milestone | Done when |
| --- | --- | --- |
| M0 | This document and the naming guide | Merged |
| M1 | Core contract, memory engine, conformance harness, jar skeleton. Component spike repeated for row and table | Goldens render in memory |
| M2 | TamboUI engine (inline and fullscreen), mouse input | Same goldens on the JVM on three operating systems |
| M3 | ratatui engine through `matchbox-tui` | Same goldens on [MatchBox](https://matchbox.boxlang.io) |
| M4 | Core controls and themes, mouse in every control | Parity matrix green |
| M5 | Store, models on `$bx`, components, context, conventions loader | Reactive demo runs on both runtimes |
| M6 | Actions, keymap registry, window manager, command palette, window drag and resize | Shortcuts and windows work |
| M7 | Component tags over the control set, prompts, wizard, debug mode, hot reload | A template app runs on both runtimes |
| M8 | Polyfill controls: inputs, data grid, tree, date and time, forms, markdown, syntax, images | Each has a golden |
| M9 | Pseudo-terminal, terminal pane, emulator, recorder | `tools/` recorders replaced |
| M10 | Demos, docs, release, bx-agents and BxRig migrate | Published |
| After M10 | Investigate a single JVM binary (jlink, GraalVM, hybrid) once everything is finished and tested | Decision recorded |

## 21. Risks

- Tag name clashes with other modules. Checked against bx-ui-forms, see the note on tag names in the view section.
- Module component behavior on 1.20 and [MatchBox](https://matchbox.boxlang.io) could diverge on edge cases (async bodies, error paths). The conformance suite covers them.
- Reactivity limits above (no read tracking, `arrayClear()` and friends).
- Windows legacy console support is limited by choice.

## 22. Known issues

Found while building M7 and M8. Each is worked around in bx-tui.

| Runtime | Issue | Workaround |
| --- | --- | --- |
| [MatchBox](https://matchbox.boxlang.io) | `x-bind:` and `:name` attributes give an empty value on a tag | `ViewCompiler` resolves the path or writes `name="#expr#"` |
| [MatchBox](https://matchbox.boxlang.io) | An inline closure in `#( e ) => 1#` stays a raw string | Lambdas are hoisted to `<bx:script>` |
| [MatchBox](https://matchbox.boxlang.io) | No `savecontent`, `silent` or `setting` component, so stray template text cannot be captured | `ViewCompiler` removes text between tags |
| [MatchBox](https://matchbox.boxlang.io) | Included templates do not see the variables of the including class | The scope goes in `request.bxtui.scope` and the template starts with `<bx:set>` lines |
| [MatchBox](https://matchbox.boxlang.io) | `bx:include` and `bx:savecontent` do not parse in script | Use `include path;` |
| [MatchBox](https://matchbox.boxlang.io) | Array index with a numeric string fails (`a[ "2" ]`) | `Ui::number` returns `value + 0` |
| [MatchBox](https://matchbox.boxlang.io) | `reReplace` has no `\1` backreferences | Token based code, no backreferences |
| [MatchBox](https://matchbox.boxlang.io) | `getFileInfo().lastModified` is missing | `directoryList( dir, false, "query", name )` and `dateLastModified` |
| [MatchBox](https://matchbox.boxlang.io) | `new Local()` without a dotted path fails; a method named by a variable cannot be called | Full dotted names, `invoke( obj, name, args )` |
| [MatchBox](https://matchbox.boxlang.io) | `<bx:log>` is the built-in component even when a module has one | The log control tag is `<bx:logview>` |
| [MatchBox](https://matchbox.boxlang.io) | The debug build draws about 0.9 s per frame at 44 by 16 | Slow tests only; the template app parity script takes about 1 minute |
| BoxLang 1.19 | `:name` and `@name` do not parse in tags | `ViewCompiler` |
| BoxLang 1.19 | `condition="a gt 1"` on `bx:if` fails | Use `condition="#a gt 1#"` |
| BoxLang 1.19 | `isStruct( instance )` is true for a class instance | Test `isObject` first |
| BoxLang 1.19 | A function reference to a static (`var f = Cls::fn`) loses the class, so self references fail | Use the full class path inside static functions |
| BoxLang 1.19 | A class method named `find` clashes with the BIF; a variable named `lt` is an operator | Use `locate` and `tagAt` |
| BoxLang 1.19 | `x ?: () => ...` in a class body does not parse | Ternary with `keyExists` |
| BoxLang 1.19 | `getBaseTagList()` includes tags that enclose a nested render | The renderer records its `depth` |
| Both | A named stdout shows non-ASCII box characters as `?` on BoxLang | Compare through `fileRead`, not stdout |
| BoxLang | A private method named like a BIF (`offset`) is replaced by the BIF when called without a scope | Pick another name |
| [MatchBox](https://matchbox.boxlang.io) | `array[ n ] ?: default` throws when `n` is past the end | Test `arrayLen` first |
| [MatchBox](https://matchbox.boxlang.io) | Classes that call each other's statics are a circular reference | One direction only |
| Both | A backslash in a string is not an escape | `char( 92 )` |
| [MatchBox](https://matchbox.boxlang.io) | An array literal of arrays (`[ a, b ]`) iterates copies, so `.sort()` on the loop variable is lost | `arraySort( arr, cb )` on the real variable (file picker) |
| [MatchBox](https://matchbox.boxlang.io) | `getFunctionList()` throws and `isDefined( "imageDecode" )` is false for a BIF | `Decoder` probes by calling the BIF on a missing file and reading the error text |
| [MatchBox](https://matchbox.boxlang.io) | A missing BIF reads "key [name] was not located in any scope" (or "Can only call functions" with arguments) | The probe matches both texts |
| Both | `server.rust` exists only on MatchBox, which has an empty `server.java` too (a MatchBox built before `server.rust` has neither key) | `core.Runtime::isJvm()` is the one check; it picks ImageIO, the streaming Pty and the TamboUI engine |
| Both | BoxLang file BIFs and `getCanonicalPath` resolve relative paths against the script folder, Java `File` against the working folder | Tests and the file picker use absolute paths |
| Both | In specs `session` is a reserved scope, and a function declared inside `describe` cannot see sibling `var`s | Other names and closure variables |
| BoxLang | A static called through a variable alias (`E = Event; E::key`) fails in a script | Call the class by its full name |
| BoxLang 1.19 | The `boxlang` launcher splits script arguments at spaces, so `-- sh -c "read x; echo $x"` reaches `server.cli.args` in pieces | `bxtui-record` takes `--shell` (the rest joined and run with `sh -c`) and `\s` for a space in `--keys` |
| BoxLang 1.19 | `server.cli.args` starts with the script path, [MatchBox](https://matchbox.boxlang.io)'s does not; there is no `exit()` function and no `asc()` | `RecordTool::parse` drops a leading `.bxs` argument, the script calls `java.lang.System.exit` on the JVM (`Runtime::isJvm()`), and ctrl keys use `find( letter, alphabet )` |
| [MatchBox](https://matchbox.boxlang.io) | A variable named `case` does not parse | Another name |
| [MatchBox](https://matchbox.boxlang.io) | A class that makes `new Itself()` inside its own static function is a circular class reference | Put the code that makes the object in another class (`TuiKitChecks` makes `TuiKitCompat`) |
| [MatchBox](https://matchbox.boxlang.io) | `variables.keyExists( name )` is not found (the variables scope has no member functions) | `structKeyExists( variables, name )` |
| [MatchBox](https://matchbox.boxlang.io) | `include` cannot be a variable name (`var include = ...` does not parse), although it can be an argument name | Another name |
| [MatchBox](https://matchbox.boxlang.io) | `getFunctionList()` throws, so a function is not found by listing | `Resources` calls `resourceExists( "" )` once and catches the error |
| [MatchBox](https://matchbox.boxlang.io) | `--module` does not load a module whose folders are symbolic links | Copy the folders, as `bin/build-native.sh` does |
| [MatchBox](https://matchbox.boxlang.io) | `include "/path"` resolves from the working folder, from source and in a native build (matchbox#323 keys the packed templates that way; before it a native build keyed them from the entry script's folder) | The baker includes the baked templates by their path under the working folder (`/examples/bxtop/baked/...`), so bake and build run from the same folder |
| BoxLang | The JVM has no `resourceRead`, `resourceExists` or `resourceList` | A baked app runs from the app folder there; `Assets` takes the resources as an object, so specs fake them |
| [MatchBox](https://matchbox.boxlang.io) | A class that calls its own static through its full dotted path is a circular class reference | Use the short name inside the class (`Self::fn`) and full paths only for other classes, one direction only |
| [MatchBox](https://matchbox.boxlang.io) | `import` of a class is not seen inside static functions of another class | Use the full dotted path in the call (`src.test.bx.support.ExampleCasesA::compare`) |
| [MatchBox](https://matchbox.boxlang.io) | A template (`.bxm`) cannot call a static by a dotted path (`bxModules...::fn`, `examples...::fn`) | Expose the helper through a model (`models.show`) |
| [MatchBox](https://matchbox.boxlang.io) | In `<bx:loop>` a tag nested in a tag (a row with gauges inside) repeats the last item on every pass, and a nested loop cannot see the outer item | Keep loop bodies flat, one tag per item (bxtop draws the core gauges as one flat loop inside a two column grid) |
| Both | A `bx:grid` with `gap` applies the gap to the rows too | No gap, a leading space in the right column |
| Both | In a string `"##"` is needed for a literal hash, also in a class (`"<Link##"`); one stray hash gives a misleading parse error on a later line | Double it |
| BoxLang | A closure declared in a `for` loop of a spec sees the last loop value, so every spec runs the last case | Declare the spec in a function that takes the case as an argument (`ExampleBxtopSpec.caseSpec`) |
| Both | `chr()` does not exist | `char( n )` |
| BoxLang | A local variable named `session` in a class function is the session scope when a spec runs | `tap` and other names |
| bx-tui | sixel and kitty output is for the fullscreen mode only | Inline mode forces both flags false and draws half blocks |
| bx-tui | tmux and screen drop graphics escapes without passthrough | Detection turns sixel off there; set `kitty` or `sixel` to true to force it |
| bx-tui | The Image control assumes a cell box of 8 by 16 pixels | A terminal with other cells shows a stretched picture; no cell size query yet |
| bx-tui | A graphic is sent again when a cell patch lands under it | Only when overlays changed or a patch touches an overlay rectangle |
| bx-tui | Ratatui `raw()` bytes leave right after the next `end_frame()` | A graphic shows one frame later than the cells on that engine |
| bx-tui | The autocomplete list is drawn inside the control area, not as an overlay | Give the control height for its suggestions |
| bx-tui | A Markdown table keeps at least 3 columns of width per column and drops trailing columns when it cannot fit | A column list that is too wide shows what is left |
| bx-tui | Theme and view hot reload poll the files on the run loop clock | No file watcher |
| bx-tui | The streaming Pty still needs python3 (the helper owns the pty); Windows has no live pty | `Pty::available()` and `PtyUnavailable` say why |
| bx-tui | A child that runs in a C locale echoes non-ASCII typed input as `?` | Set `LANG` in the `env` option |
| BoxLang | A local variable named `session` is the session scope, so `session.engine()` fails in a TestBox spec | Name it `ses` or `driver` |
| [MatchBox](https://matchbox.boxlang.io) | No `iif`, `de` or `arrayAvg`; `min` and `max` take exactly 2 arguments; the array member `.find()` fails | Use `?:` ternaries, a loop, nested `min`/`max` and `listFind` |
| bx-tui | Themes load in file name order and `extends` works only on an earlier loaded theme, so `dawn` cannot extend `night` | Name the parent so that it sorts first |
| bx-tui | The closure view builder (`ui.*`) has no polyfill controls such as form and input | Use `Elements::make` for those |
| bx-tui | A Wizard window closes during the next frame, so the last frame after Finish or Escape still shows it | Read the result, not the screen |
| bx-tui | The wizard step bar is cut at the 52 column window width | Use short step titles or a wider window |
| bx-tui | Toasts and timers follow the real clock | The examples have a `test` environment with long toasts and `toast` and `interval` settings; `DebugLog.setClock()` fixes the log clock |
| bx-tui | The palette lists every public handler method and cannot hide helpers | `labels` in `config/Tui.bx` renames them; keep helpers private |
| bx-tui | `tabs` has no API to set the active tab from code | Send the tab key |
| bx-tui | Examples resolve their classes from the working folder | Run them from the repository root |
| bx-tui | A live shell echoes the typed line differently per shell (macOS bash redraws it with readline) | Assert on the command output, not on the echo |
