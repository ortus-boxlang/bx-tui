---
title: Styling
order: 2
summary: Color, Style and Ansi.
---

# Styling

## Color

Four kinds, created with static functions:

| Function | Kind | Example |
|---|---|---|
| `Color::none()` | none | leaves the terminal default |
| `Color::named( name )` | named | `"red"`, `"bright-blue"` (16 names, see `Color::names()`) |
| `Color::index( n )` | index | 256 color palette, `208` |
| `Color::rgb( r, g, b )` / `Color::hex( "#ff8800" )` | rgb | true color |

Named colors map to the 16 standard terminal codes, so the user's own palette decides the exact shade.

## Style

A set of flags (`bold`, `dim`, `italic`, `underline`, `reverse`, `strike`) plus a foreground and background. Immutable and chainable.

```boxlang
look = new Style().bold().foreground( Color::named( "red" ) ).background( Color::named( "black" ) );
look.bold( false );                      // turn a flag off
base.merge( look );                      // look wins wherever it sets something
look.isEmpty();                          // false
```

## Ansi

`Ansi::codes( style )` returns the SGR parameters, for example `"1;31;40"`. `Buffer.toAnsi()` uses it. Order is flags first, then foreground, then background.
