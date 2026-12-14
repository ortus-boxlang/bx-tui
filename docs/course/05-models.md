---
title: "Models"
order: 5
icon: phosphor-duotone:cube
summary: Keep the state of the app in a model and a store.
description: Keep the state of the app in a model and a store.
tags: [course, mvc]
---

# Models

A model keeps the state of the app. In this lesson you give the Habits model a selected habit, a history and a list of rows for a table, and you watch the store notice every change.

## What you will learn

- A model extends `Model`, and any change inside it marks the store dirty
- A store holds the models of the app and tells the run loop when to draw again
- `cached()` builds a derived value once for each change

## The model

Replace `models/Habits.bx`.

```bx
/**
 * The habits of the day and which one is selected. A change to any of it marks the store dirty, so the next frame draws
 * again.
 */
class extends="bxModules.bxtui.mvc.Model" {

	/**
	 * Three habits, none of them done, the first one selected.
	 *
	 * @return This model.
	 */
	function init() {
		super.init()
		variables.items   = [
			{ name : "Read", done : false },
			{ name : "Walk", done : false },
			{ name : "Write", done : false }
		]
		variables.cursor  = 1
		variables.history = [ 0 ]
		return this
	}

	/**
	 * The habits, each a struct with a name and a done flag.
	 */
	function items() { return variables.items }

	/**
	 * The position of the selected habit, counted from 1.
	 */
	function cursor() { return variables.cursor }

	/**
	 * The selected habit.
	 */
	function selected() { return variables.items[ variables.cursor ] }

	/**
	 * How many habits were done after each change, oldest first.
	 */
	function history() { return variables.history }

	/**
	 * How many habits are done.
	 */
	function doneCount() {
		return variables.items.filter( ( habit ) => habit.done ).len()
	}

	/**
	 * The habits as table rows. The rows are built again only when the model changed.
	 */
	function rows() {
		return cached( "rows", () => variables.items.map( ( habit, index ) => {
			return {
				cursor : index == variables.cursor ? ">" : " ",
				mark   : habit.done ? "[x]" : "[ ]",
				name   : habit.name
			}
		} ) )
	}

	/**
	 * Moves the selection by a step and keeps it inside the list.
	 *
	 * @step 1 for the next habit, -1 for the previous one.
	 */
	function move( required numeric step ) {
		variables.cursor = max( 1, min( variables.items.len(), variables.cursor + arguments.step ) )
	}

	/**
	 * Marks the selected habit done, or not done again.
	 *
	 * @return True when the habit is done now.
	 */
	function toggle() {
		var habit = selected()
		habit.done = !habit.done
		variables.history.append( doneCount() )
		return habit.done
	}

}
```

- `cursor` is the selected habit, counted from 1. `selected()` returns it.
- `history` keeps how many habits were done after each change. A chart uses it in lesson 12.
- `toggle()` flips the done flag of the selected habit, adds to the history and returns the new state.
- `rows()` turns the habits into rows for a table. It wraps the work in `cached( "rows", ... )`, so the rows are built again only when the model changed. Reads are not tracked, so a cached value depends on the whole model.

!!! warning
    The handler of lesson 2 calls `completeNext()`, which this model no longer has. You replace the handler in the next lesson, so do not press `d` until then.

## Watch the store

A model alone does not draw anything. The app puts every model into a store. Save this as `check.bxs`, next to the `app` folder of the project.

```bx
habits = new app.models.Habits()
store = new bxModules.bxtui.mvc.Store()
store.register( "habits", habits )
println( "after register, dirty: " & store.dirty() )
store.clean()
println( "after clean, dirty: " & store.dirty() )
habits.toggle()
println( "after toggle, dirty: " & store.dirty() )
println( "done " & habits.doneCount() & ", history " & habits.history().toList() )
println( habits.rows()[ 1 ].mark & " " & habits.rows()[ 1 ].name )
```

The store keeps a dirty flag. Run it: the flag is false after `clean()` and true again after `toggle()` changed the model.

```text
after register, dirty: true
after clean, dirty: false
after toggle, dirty: true
done 1, history 0,1
[x] Read
```

The run loop does what the script does by hand. After each frame it calls `clean()`. When a key press runs a handler and the handler changes a model, `dirty()` is true again, and the next frame is drawn. You never call a redraw.

## Try it

Call `habits.toggle()` twice and print `history().toList()`. Then check that `rows()` returns the same rows twice, without a change between the calls.

## Check yourself

- What makes a model mark the store dirty?
- Why does `rows()` use `cached()`?
- Who calls `clean()` in a running app?
