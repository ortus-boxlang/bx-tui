---
title: Events and keys
order: 5
summary: Event, the record of what happened, and Key, which reads and writes shortcut strings.
---

# Events and keys

An `Event` is an immutable record of something that happened. Engines produce events and the run loop hands them to the app. `Key` turns shortcut text such as `ctrl+k` into key events and back.

```boxlang
import bxModules.bxtui.core.Event;
import bxModules.bxtui.core.Key;

Event::key( "ctrl+k" );                     // a key press
Event::mouse( "press", 12, 4, "left" );    // a mouse action at column 12, row 4
Event::resize( 120, 40 );
Event::paste( "hello" );
Event::focus( true );
Event::tick( 250 );
```

## Reading an event

Every accessor works on every event. One that does not apply to the type returns an empty value: `""` for text, `0` for numbers, `false` for a flag, `[]` for modifiers.

| Accessor | Applies to | Meaning |
|---|---|---|
| `type()` | all | `key`, `mouse`, `resize`, `paste`, `focus` or `tick` |
| `keyName()` | key | `k`, `enter`, `f5`, `up` |
| `modifiers()` / `has( name )` | key, mouse | held `ctrl`, `alt`, `shift`, `meta`, always in that order |
| `mouseType()`, `button()`, `x()`, `y()` | mouse | `press`, `release`, `move`, `drag`, `scrollup`, `scrolldown`; `left`, `middle`, `right`, `none` |
| `width()`, `height()` | resize | the new size |
| `text()` | paste | the pasted text |
| `gained()` | focus | true when focus was gained |
| `milliseconds()` | tick | time since the last tick |

The key accessor is `keyName()` because `key` is the builder.

## Shortcut strings

A shortcut is one or more key presses separated by spaces. A key press is modifiers and a key joined by `+`.

| Text | Meaning |
|---|---|
| `k` | the k key |
| `ctrl+k` | k with control held |
| `ctrl+alt+up` | the up arrow with control and alt |
| `g g` | a chord: g, then g again |
| `ctrl+k ctrl+s` | a two step chord |
| `K` | shift plus k |
| `ctrl++` | control and the plus key |

Modifiers: `ctrl`, `alt`, `shift`, `meta`. Aliases: `control`, `option`/`opt`, `cmd`/`command`/`super`/`win`.

Keys: one character, or `enter`, `tab`, `escape`, `backspace`, `delete`, `insert`, `home`, `end`, `pageup`, `pagedown`, `up`, `down`, `left`, `right`, `space`, `f1` to `f24`. Aliases: `esc`, `return`, `del`, `ins`, `pgup`, `pgdn`/`pgdown`.

Names are not case sensitive.

## Key

```boxlang
Key::parse( "ctrl+k ctrl+s" );        // an array of two key events
Key::format( Event::key( "esc" ) );   // "escape"
```

`format` always writes the canonical text, so two spellings of the same shortcut compare equal as text: `parse` then `format` of `Ctrl+Option+Left` gives `ctrl+alt+left`. A bad modifier, an unknown key, an empty shortcut or a repeated modifier throws `InvalidArgument`.

The shortcut table is `src/test/resources/key-cases.json`. `KeySpec` runs it on BoxLang and `src/test/bx/parity/events.bxs` runs it on [MatchBox](https://matchbox.boxlang.io) (RUST).
