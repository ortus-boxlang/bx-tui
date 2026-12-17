---
title: "Keymap and command palette"
order: 10
icon: phosphor-duotone:keyboard
summary: Bind keys and chords, and let the palette find every action.
description: Bind keys and chords, and let the palette find every action.
tags: [course, polish]
---

# Keymap and command palette

Every action of the app is already reachable from the keyboard. In this lesson you add a chord, give each action a label, and let the command palette find them.

## What you will learn

- A key can be a chord, two or more keys in a row, like `g r`
- `labels` name actions for the command palette
- `confirm` asks a question before the handler goes on

## A reset action

Add `reset()` to the model.

```bx
/**
 * Marks every habit not done and starts the history again.
 */
function reset() {
	variables.items.each( ( habit ) => { habit.done = false } )
	variables.history = [ 0 ]
}
```

The handler asks before it clears the list. `context.confirm( question, callback )` opens a window with yes and no, and runs the callback on yes.

```bx
/**
 * Asks before it marks every habit not done.
 *
 * @context The call context.
 */
function reset( context ) {
	if ( context.model( "habits" ).doneCount() == 0 ) {
		return
	}
	context.confirm( "Start the day again?", ( ctx ) => {
		ctx.model( "habits" ).reset()
		ctx.toast( "All habits cleared", "info" )
	} )
}
```

The early `return` skips the question when there is nothing to clear.

## A chord and labels

A key with a space in it is a chord. Press `g`, then `r`. The `labels` struct gives each action a name that the palette shows.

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
			keymap   : {
				"space"  : "habits.toggle",
				"g r"    : "habits.reset",
				"q"      : "app.quit"
			},
			labels   : {
				"habits.toggle" : "Mark the habit done or not done",
				"habits.reset"  : "Start the day again"
			}
		}
	}

}
```

Add the new keys to the hint line of `layouts/frame.bxm`, so you can see them.

```html
<bx:panel title="#settings.title#" border="rounded">
	<bx:slot />
	<bx:label text="up down  space toggle  g r reset  ctrl+p palette  q quit" height="1" style="muted" />
</bx:panel>
```

## The palette

`ctrl+p` opens the command palette, bound to the action `app.palette`. Type a few letters of a label and press enter. This script marks a habit, opens the palette, types `reset`, chooses the action and answers `y`.

```bx
app = new bxModules.bxtui.mvc.Launch( getDirectoryFromPath( getCurrentTemplatePath() ), "habits" ).make( { engine : "memory", width : 50, height : 16 } )
engine = app.terminal().engine()
for ( key in [ "space", "ctrl+p" ] ) {
	engine.send( key )
}
for ( character in "reset".listToArray( "" ) ) {
	engine.send( character )
}
engine.send( "enter" )
engine.send( "y" )
engine.send( "q" )
app.run( "main" )
println( engine.toText( true ) )
println( "done " & app.store().model( "habits" ).doneCount() )
for ( binding in app.keys().list() ) {
	println( binding.keys & " -> " & binding.action )
}
println( "conflicts " & app.keys().conflicts().len() )
```

```text
╭─ Habits ───────────────────────────────────────╮
│╭─ Done ───────────────╮ ╭─ Goal ──────────────╮│
││          0           │ │          3          ││
││                      │ │       3 to go       ││
│╰──────────────────────╯ ╰─────────────────────╯│
│  Done   Habit                                  │
│------------------------------------------------│
│> [ ]    Read                                   │
│  [ ]    Walk                                   │
│  [ ]    Write                                  │
│                                                │
│                                                │
│                          ╭─ info ─────────────╮│
│[                         │All habits cleared  ││
│up down  space toggle  g r╰────────────────────╯│
╰────────────────────────────────────────────────╯
done 0
ctrl+p -> app.palette
space -> habits.toggle
q -> app.quit
g r -> habits.reset
conflicts 0
```

All habits are cleared and a toast says so. The list at the end comes from `app.keys().list()`, which returns every binding. `conflicts()` returns the keys that are bound twice, and there are none.

## A chord on its own

The chord works without the palette too. `g` and then `r`, with `y` to confirm, resets the day, and `r` alone does nothing.

## Try it

Bind `ctrl+r` to `habits.reset` and add a label for it. Check `app.keys().conflicts()` stays empty.

## Check yourself

- How do you bind a chord?
- What does the command palette list?
- What does `confirm` do with its callback?
