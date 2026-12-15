---
title: "Handlers"
order: 6
icon: phosphor-duotone:lightning
summary: Turn a key press into a change of the model.
description: Turn a key press into a change of the model.
tags: [course, mvc]
---

# Handlers

A handler turns a key press into a change of the model. In this lesson you replace the single `complete` action with three: next, previous and toggle, and you open a toast when the goal is reached.

## What you will learn

- Every public method of a handler is an action named `handler.method`
- The `context` argument gives you the models, the settings and the screen
- The keymap binds keys to actions

## The handler

Replace `handlers/Habits.bx`.

```bx
/**
 * The actions of the habits app. Every public method is an action named habits.<method>, so a key, a button and the
 * command palette all reach the same code.
 */
class {

	/**
	 * Marks the selected habit done or not done. A toast says so when the goal is reached.
	 *
	 * @context The call context.
	 */
	function toggle( context ) {
		var habits = context.model( "habits" )
		var done   = habits.toggle()
		if ( done && habits.doneCount() >= context.getSetting( "goal" ) ) {
			context.toast( "Goal reached. Well done.", "info" )
		}
	}

	/**
	 * Selects the next habit.
	 *
	 * @context The call context.
	 */
	function next( context ) {
		context.model( "habits" ).move( 1 )
	}

	/**
	 * Selects the previous habit.
	 *
	 * @context The call context.
	 */
	function previous( context ) {
		context.model( "habits" ).move( -1 )
	}

}
```

- `context.model( "habits" )` returns the model, the same object the view reads
- `context.getSetting( "goal" )` reads a setting from `config/Tui.bx`
- `context.toast( message, kind )` shows a short message in a box at the bottom right. It goes away by itself

A handler keeps no state of its own. It reads the context, changes a model and returns. The store sees the change and the next frame draws it.

## The keymap

Replace the keymap in `config/Tui.bx`.

```bx
/**
 * The configuration of the habits app: settings and keys.
 */
class {

	/**
	 * Settings and keymap.
	 *
	 * @return A struct the app loader reads.
	 */
	function configure() {
		return {
			settings : { title : "Habits", goal : 3 },
			keymap   : {
				"j"     : "habits.next",
				"down"  : "habits.next",
				"k"     : "habits.previous",
				"up"    : "habits.previous",
				"space" : "habits.toggle",
				"q"     : "app.quit"
			}
		}
	}

}
```

A key maps to an action name. Two keys can reach the same action, as `j` and `down` do. The key `q` maps to `app.quit`, an action the module provides.

## The view

The view shows the selected habit, so you see the effect of the keys. Replace `views/main.bxm`.

```html
<bx:script>
habits = models.habits
</bx:script>
<bx:panel title="#settings.title#" border="rounded">
	<bx:label text="selected: #habits.selected().name#" height="1" />
	<bx:label text="#habits.doneCount()# of #settings.goal# done" height="1" />
	<bx:progress value="#habits.doneCount()#" max="#settings.goal#" height="1" style="success" />
	<bx:button id="toggle" label="Toggle" x-on:click="habits.toggle" height="1" />
</bx:panel>
```

Press space, `j`, space, `j`, space and `q`. The script below does it on the memory engine.

```bx
app = new bxModules.bxtui.mvc.Launch( getDirectoryFromPath( getCurrentTemplatePath() ), "habits" ).make( { engine : "memory", width : 50, height : 8 } )
engine = app.terminal().engine()
for ( key in [ "space", "j", "space", "j", "space", "q" ] ) {
	engine.send( key )
}
app.run( "main" )
println( engine.toText( true ) )
```

```text
╭─ Habits ───────────────────────────────────────╮
│selected: Write                                 │
│3 of 3 done                                     │
│[=========================================] 100%│
│[ Toggle ]          ╭─ info ───────────────────╮│
│                    │Goal reached. Well done.  ││
│                    ╰──────────────────────────╯│
╰────────────────────────────────────────────────╯
```

All three habits are done, the bar is full, and the toast says the goal is reached. The toast comes from the handler, and nothing in the view mentions it.

## Try it

Bind the key `x` to `habits.toggle` as well, and change the text of the toast. Run the keys again and read the frame.

## Check yourself

- Which part of the app knows about keys: the view, the handler or the config?
- What does a handler do when it needs to change state?
- Where does `habits.next` get its name?
