---
title: Themes
order: 4
summary: Named styles that controls ask for, and how to add your own.
---

# Themes

A control never holds a color. It asks the theme for a token such as `button.focus` and gets a `Style`.

```boxlang
themes = new bxModules.bxtui.core.Themes();
themes.register( "midnight", { primary : "##7aa2f7", danger : "##f7768e", "button.focus" : { reverse : true } } );
themes.extend( "tokyo", "midnight", { accent : "##bb9af7" } );
theme = themes.get( "tokyo" );
```

A token is a color string (the foreground) or a struct with `fg`, `bg`, `bold`, `dim`, `italic`, `underline`, `reverse` and `strike`. In BoxLang source a hash inside a string is written `##`.

## Fallback

Tokens are dotted. `button.focus` falls back to `button`, then to `text`, then to an empty style. A theme only needs the tokens it wants to change.

## Tokens the core controls use

| Token | Used by |
| --- | --- |
| `text`, `muted` | Everything, placeholders, scroll bars |
| `primary`, `success`, `warning`, `danger` | Progress, gauge, badge, spinner, heat, toast, text spans |
| `border`, `border.focus`, `title` | Box, divider, split, tabs |
| `button`, `button.focus`, `button.disabled` | Button, tabs, menu bar |
| `input`, `input.focus`, `input.disabled` | Check boxes, groups, select, text input |
| `selected` | The chosen row in lists, tables, menus |
| `cellgrid`, `cellgrid.cursor` | The cells of a cell grid with no style of their own, and its cursor (falls back to `selected`) |
| `header` | Table headings |
| `tooltip` | Tooltip |
| `syntax.*`, `md.*`, `error`, `calendar.*` | The [polyfill controls](polyfill-controls.md). They have built in defaults, so a theme only sets them to change them |

Registering, extending and loading a folder of themes is covered by `Themes`. Saving the chosen theme per app comes with the keymap work in M6.

## Theme files

An app folder may have a `themes` folder with JSON files `{ "name": "ocean", "extends": "dark", "tokens": { ... } }`. They are registered when the app starts. In debug mode the `Reloader` loads a changed or a new file again and keeps the old theme when the new file is bad (the problem goes to `tui.log`). `Themes::load( file )` and `Themes::loadFolder( folder )` do the same by hand.
