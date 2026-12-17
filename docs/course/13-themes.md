---
title: "Themes"
order: 13
icon: phosphor-duotone:palette
summary: Write a theme, extend another and switch at run time.
description: Write a theme, extend another and switch at run time.
tags: [course, polish]
---

# Themes

Colors and styles are not in the views. They come from a theme, a JSON file with names for styles. In this lesson you write two themes and switch between them while the app runs.

## What you will learn

- A theme is a JSON file in `themes/`, made of tokens
- A theme can extend another and change only a few tokens
- `context.setTheme` switches at run time

## Two themes

Make `themes/dawn.json`. It extends `default`, the built-in theme, and sets the tokens it wants to change. A token is a color or a style, like `primary` or `border.focus`.

```json
{
	"name": "dawn",
	"extends": "default",
	"tokens": {
		"primary": { "fg": "#7aa2f7", "bold": true },
		"success": "#9ece6a",
		"warning": "#e0af68",
		"danger": "#f7768e",
		"muted": "#565f89",
		"border": "#3b4261",
		"border.focus": "#7aa2f7",
		"title": { "fg": "#c0caf5", "bold": true },
		"button": { "fg": "#c0caf5", "bg": "#292e42" },
		"button.focus": { "fg": "#1a1b26", "bg": "#7aa2f7", "bold": true },
		"selected": { "fg": "#1a1b26", "bg": "#bb9af7" }
	}
}
```

Make `themes/dusk.json`. It extends `dawn` and overrides five tokens, so the two themes stay close.

```json
{
	"name": "dusk",
	"extends": "dawn",
	"tokens": {
		"primary": { "fg": "#ff9e64", "bold": true },
		"border": "#6b4e3d",
		"border.focus": "#ff9e64",
		"button.focus": { "fg": "#1a1b26", "bg": "#ff9e64", "bold": true },
		"selected": { "fg": "#1a1b26", "bg": "#e0af68" }
	}
}
```

!!! note
    Theme files are loaded in the order of their file names, and a theme has to come after the one it extends. `dawn` sorts before `dusk`, so the pair works.

Set the first theme in `config/Tui.bx`, and bind a key and a label for the switch.

```bx
/**
 * The configuration of the habits app: settings, the keys and the labels the command palette shows.
 */
class {

	/**
	 * Settings, keymap and palette labels.
	 *
	 * @return A struct the app loader reads.
	 */
	function configure() {
		return {
			settings : { title : "Habits", goal : 3, layout : "frame" },
			theme    : "dawn",
			keymap   : {
				"space"  : "habits.toggle",
				"n"      : "habits.add",
				"t"      : "habits.theme",
				"g r"    : "habits.reset",
				"q"      : "app.quit"
			},
			labels   : {
				"habits.toggle" : "Mark the habit done or not done",
				"habits.reset"  : "Start the day again",
				"habits.add"    : "Add a habit",
				"habits.theme"  : "Switch theme"
			}
		}
	}

}
```

## Switch at run time

The handler reads the name of the current theme and sets the other one.

```bx
/**
 * Switches between the two themes of the app.
 *
 * @context The call context.
 */
function theme( context ) {
	context.setTheme( context.themeName() == "dawn" ? "dusk" : "dawn" )
}
```

Add the key to the hint line of the layout. Then press `t`.

```bx
app = new bxModules.bxtui.mvc.Launch( getDirectoryFromPath( getCurrentTemplatePath() ), "habits" ).make( { engine : "memory", width : 70, height : 16 } )
println( app.themeName() )
engine = app.terminal().engine()
engine.send( "t" )
engine.send( "q" )
app.run( "main" )
println( app.themeName() )
```

```text
dawn
dusk
```

The app starts on `dawn` and ends on `dusk`. In a terminal the colors change on the next frame, because every control asks the theme for its style.

## Try it

Make a third theme that extends `dusk` and changes `success` to a color you like. Add it to the switch: cycle through the three names instead of two.

## Check yourself

- What does `"extends"` do in a theme file?
- Why must `dusk` sort after `dawn`?
- Which call changes the theme while the app runs?
