---
title: The ratatui engine
order: 7
summary: Real terminal apps on MatchBox.
---

# The ratatui engine

On MatchBox, `tui()` draws through the built-in `tui.TUI` object (the `matchbox-tui` crate, built on ratatui and crossterm). It needs a MatchBox built with the `bif-tui` feature.

```boxlang
app = tui( engine = "ratatui" );
app.run(
    ( frame ) => frame.write( 1, 0, "hello" ),
    ( event ) => event.keyName() == "q" ? "quit" : ""
);
```

`engine = "auto"` picks it when the process is attached to a terminal (`cliIsTerminal()`). Forcing it on the JVM, or on a MatchBox without the feature, throws `EngineUnavailableException`.

## Headless

```boxlang
engine = new bxModules.bxtui.engines.RatatuiEngine( { headless : true, width : 20, height : 3 } );
engine.enter( "fullscreen" );
engine.present( frame );
println( engine.toText() );
```

Nothing touches a terminal. This is how the conformance scenes are checked.

## Limits today

These are limits of `matchbox-tui`, listed in [m3.md](../m3.md).

| Gap | Effect |
|---|---|
| No inline mode | `mode = "inline"` throws `EngineUnavailableException` |
| No mouse release or drag | Only press, scroll and move arrive |
| No reverse or strike | Reverse swaps the colors when both are set, strike is dropped |
