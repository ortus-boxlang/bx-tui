---
title: "Scaffold with bxtui new"
order: 2
icon: phosphor-duotone:magic-wand
summary: Make the folders of an app with bxtui new, then turn the blank app into Habits.
description: Make the folders of an app with bxtui new, then turn the blank app into Habits.
tags: [course, getting-started]
---

# Scaffold with bxtui new

From this lesson on you build one app, **Habits**: a short list of daily habits that you tick off with the keyboard. In this lesson you make the folders of the app with `bxtui new`, change the blank app into Habits and run it. It is a model, a handler, a view and a config file.

## What you will learn

- The folders of an app and what each one holds
- How a key press reaches a handler, and the handler reaches the model
- How `App` finds your files by convention

## Make the app

`bxtui` is the command line of the module. If it is not on your PATH yet, `bxtui doctor` says what is missing and how to fix it. Then make the app:

```bash
bxtui new habits --template=blank
```

```text
Created habits from the blank template in /work/habits
Next:
  cd habits
  bxtui run
```

Without `--template` and in a terminal, `bxtui new habits` asks for the template. The templates `counter`, `dashboard`, `todo` and `wizard` are the examples of the module, so you can start from a bigger app. `blank` is the smallest app: a frame, one model, one handler and one key. The command never writes into a folder that already has files unless you give `--force`.

This is what it wrote:

```text
habits/
├── Application.bx
├── Launcher.bx
├── config/Tui.bx
├── models/Greeting.bx
├── handlers/Main.bx
├── views/main.bxm
├── tests/
│   ├── golden/start.txt
│   └── specs/AppSpec.bx
├── box.json
├── README.md
└── .gitignore
```

The app folders are in the root of the project, next to two files. `Launcher.bx` is the entry: a class with a `main( args )` method that makes the app and runs it. `bxtui run` runs it on the JVM, and `bxtui build` compiles the same file into a native binary (lesson 15). `Application.bx` holds the settings of the application, its name for now. `tests/` holds a spec that draws the first screen and compares it with `tests/golden/start.txt`. Try the blank app before you change it:

```bash
cd habits
bxtui run
```

Press `g` to greet and `q` to quit.

## Turn it into Habits

Habits needs its own model, handler, view and config. Delete `models/Greeting.bx` and `handlers/Main.bx`, and write these files in the project folder. The folders keep their names, because the loader finds the files by them.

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

`Launcher.bx` was written by `bxtui new` and needs no change. It makes the app with the engine `auto`, which means the same as in lesson 1: the terminal when there is one, the memory engine when there is not. `app.run( "main" )` runs the view `views/main.bxm`.

## Run it

```bash
bxtui run
```

Press `d` twice and `q`. `bxtui run` runs `Launcher.bx`, so `boxlang Launcher.bx` does the same. In a pipe the app draws one frame and prints it. This script queues the keys on the memory engine, so you can see the result without a terminal. Save it as `check.bxs` in the project folder and run `boxlang check.bxs`.

```bx
app = new bxModules.bxtui.mvc.Launch( getDirectoryFromPath( getCurrentTemplatePath() ), "habits" ).make( { engine : "memory", width : 50, height : 8 } )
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

- The `Launcher.bx` makes the app from the folders `config`, `models`, `handlers` and `views` next to it
- Every file in `models` becomes a model with the name of its file in lower case, so `models.habits` in the view
- Every public method of a class in `handlers` becomes an action, `habits.complete`
- Settings from `configure()` are in the view as `settings`

Nothing is registered by hand. This is the convention over configuration of the whole module.

## Try it

Add a fourth habit to the list in the model, and change `goal` in the config to 4. Run the script with the keys again, and with four `d` presses.

Then check your work with the command line. `bxtui lint` compiles every view and checks that the key `d` and the button name an action that exists, `bxtui actions` lists `habits.complete` with its key and button, and `bxtui test` fails until you run `bxtui test --update-golden` to accept the new first screen (it needs TestBox, see lesson 14).

## Check yourself

- Which file would you open to change what the `d` key does?
- Where does the name `habits.complete` come from?
- What does `app.run( "main" )` draw?
