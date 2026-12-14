---
title: "Scaffold with bxtui new"
order: 2
icon: phosphor-duotone:magic-wand
summary: Create the folders of an app, with the CLI that is coming or by hand.
description: Create the folders of an app, with the CLI that is coming or by hand.
tags: [course, getting-started]
---

# Scaffold with bxtui new

From this lesson on you build one app, **Habits**: a short list of daily habits that you tick off with the keyboard. In this lesson you make the folders of the app and run it. It is a model, a handler, a view and a config file.

!!! info "The bxtui CLI is coming"
    A `bxtui new` command will make these folders for you. It is not built yet. The steps below make the same folders by hand, and they are the real thing: the scaffold is only a shortcut for them.

## What you will learn

- The folders of an app and what each one holds
- How a key press reaches a handler, and the handler reaches the model
- How `App` finds your files by convention

## The command that is coming

```bash
bxtui new habits
```

When the CLI is ready it will write the folders of the next section, filled with a small counter app. Skip this command for now. Make the folders yourself.

## Make the folders by hand

```text
habits/
├── config/Tui.bx
├── models/Habits.bx
├── handlers/Habits.bx
├── views/main.bxm
└── run.bxs
```

Make a folder `habits` and create these files. The folder name is the app name.

`config/Tui.bx` holds settings and the keymap. The method `configure()` returns a struct.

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
			keymap   : { "d" : "habits.complete", "q" : "app.quit" }
		}
	}

}
```

`models/Habits.bx` keeps the state. It extends the `Model` class of the module, and `super.init()` starts it watching its own changes.

```bx
/**
 * The habits of the day. A change to any of it marks the store dirty, so the next frame draws again.
 */
class extends="bxModules.bxtui.mvc.Model" {

	/**
	 * Three habits, none of them done.
	 *
	 * @return This model.
	 */
	function init() {
		super.init()
		variables.items = [
			{ name : "Read", done : false },
			{ name : "Walk", done : false },
			{ name : "Write", done : false }
		]
		return this
	}

	/**
	 * The habits, each a struct with a name and a done flag.
	 */
	function items() { return variables.items }

	/**
	 * How many habits are done.
	 */
	function doneCount() {
		return variables.items.filter( ( habit ) => habit.done ).len()
	}

	/**
	 * Marks the first habit that is not done yet.
	 */
	function completeNext() {
		for ( var habit in variables.items ) {
			if ( !habit.done ) {
				habit.done = true
				return
			}
		}
	}

}
```

`handlers/Habits.bx` holds the actions. Every public method is an action named `habits.<method>`, so `complete` is `habits.complete`. The keymap above points the `d` key at it.

```bx
/**
 * The actions of the habits app. Every public method is an action named habits.<method>.
 */
class {

	/**
	 * Marks the next habit done.
	 *
	 * @context The call context.
	 */
	function complete( context ) {
		context.model( "habits" ).completeNext()
	}

}
```

`views/main.bxm` is the screen, written as a bxm template. You write more of these in lesson 7. For now read it as: a panel with a line of text, a progress bar and a button.

```html
<bx:script>
habits = models.habits
</bx:script>
<bx:panel title="#settings.title#" border="rounded">
	<bx:label text="#habits.doneCount()# of #settings.goal# done" height="1" />
	<bx:progress value="#habits.doneCount()#" max="#settings.goal#" height="1" style="success" />
	<bx:button id="complete" label="Done" x-on:click="habits.complete" height="1" />
</bx:panel>
```

Last, `run.bxs` starts the app. Put it next to the `habits` folder, not inside it.

```bx
app = new bxModules.bxtui.mvc.App( "habits", { engine : "auto", width : 50, height : 8 } )
app.run( "main" )
// Without a terminal (a pipe, CI) the memory engine draws one frame: print it
if ( app.terminal().engine().name() == "memory" ) {
	println( app.terminal().engine().toText( true ) )
}
```

`engine = "auto"` means the same as in lesson 1: the terminal when there is one, the memory engine when there is not. `app.run( "main" )` runs the view `views/main.bxm`.

## Run it

```bash
boxlang run.bxs
```

Press `d` twice and `q`. In a pipe the app draws one frame and prints it. This script queues the keys on the memory engine, so you can see the result without a terminal.

```bx
app = new bxModules.bxtui.mvc.App( "habits", { engine : "memory", width : 50, height : 8 } )
engine = app.terminal().engine()
engine.send( "d" )
engine.send( "d" )
engine.send( "q" )
app.run( "main" )
println( engine.toText( true ) )
```

```text
╭─ Habits ───────────────────────────────────────╮
│2 of 3 done                                     │
│[===========================              ]  67%│
│[ Done ]                                        │
│                                                │
│                                                │
│                                                │
╰────────────────────────────────────────────────╯
```

Two habits are done, so the label says `2 of 3 done` and the bar is at 67 percent.

## How the files find each other

- `App( "habits", ... )` looks for the folders `config`, `models`, `handlers` and `views` under `habits`
- Every file in `models` becomes a model with the name of its file in lower case, so `models.habits` in the view
- Every public method of a class in `handlers` becomes an action, `habits.complete`
- Settings from `configure()` are in the view as `settings`

Nothing is registered by hand. This is the convention over configuration of the whole module.

## Try it

Add a fourth habit to the list in the model, and change `goal` in the config to 4. Run the script with the keys again, and with four `d` presses.

## Check yourself

- Which file would you open to change what the `d` key does?
- Where does the name `habits.complete` come from?
- What does `app.run( "main" )` draw?
