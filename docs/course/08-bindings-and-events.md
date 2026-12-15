---
title: "Bindings and events"
order: 8
icon: phosphor-duotone:target
summary: Bind controls to models and handlers with x-bind and x-on.
description: Bind controls to models and handlers with x-bind and x-on.
tags: [course, mvc]
---

# Bindings and events

The table of lesson 7 does not move the model cursor by itself. In this lesson you let the controls tell the handlers what happened, with `x-on`, and you let them follow the models with `x-bind`.

## What you will learn

- `x-on:click`, `x-on:change` and `x-on:activate` call an action
- `x-bind:value` reads a value from a model each frame
- A control with state, like a table, owns its selection

## The view

Replace `views/main.bxm`.

```html
<bx:script>
habits = models.habits
left   = settings.goal - habits.doneCount()
</bx:script>
<bx:panel title="#settings.title#" border="rounded">
	<bx:table id="habits" rows="#habits.rows()#" selectable="true" autofocus="true" x-on:change="habits.select" x-on:activate="habits.toggle">
		<bx:column key="mark" heading="Done" width="6" />
		<bx:column key="name" heading="Habit" />
	</bx:table>
	<bx:progress x-bind:value="models.habits.doneCount" max="#settings.goal#" height="1" style="success" />
	<bx:if condition="#left gt 0#">
		<bx:label text="#left# to go" height="1" style="muted" />
	<bx:else>
		<bx:badge text="goal reached" kind="success" height="1" />
	</bx:if>
</bx:panel>
```

- `selectable="true"` lets the table select a row. `autofocus="true"` gives it the keyboard at the start.
- `x-on:change="habits.select"` calls the action `habits.select` when the selected row changes. `x-on:activate="habits.toggle"` calls `habits.toggle` when you press enter on a row.
- `x-bind:value="models.habits.doneCount"` keeps the bar current. It reads `doneCount` from the model by path.

## The handler and the model

The table sends the row it moved to. `select` reads it from `context.event().value`. Replace the `next` and `previous` methods of the handler with this.

```bx
/**
 * Remembers the habit the table selected. The table sends the row it moved to.
 *
 * @context The call context.
 */
function select( context ) {
	context.model( "habits" ).select( context.event().value.id )
}
```

Each row has an `id`, its position in the list. Replace `rows()` and `move()` of the model with these two.

```bx
/**
 * The habits as table rows, each with its position as id. The rows are built again only when the model changed.
 */
function rows() {
	return cached( "rows", () => variables.items.map( ( habit, index ) => {
		return { id : index, mark : habit.done ? "[x]" : "[ ]", name : habit.name }
	} ) )
}
```

```bx
/**
 * Remembers which habit is selected, kept inside the list.
 *
 * @index The position of the habit, counted from 1.
 */
function select( required numeric index ) {
	variables.cursor = max( 1, min( variables.items.len(), arguments.index ) )
}
```

The keymap shrinks. The table handles up and down by itself, so do not bind those keys again.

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
			keymap   : { "space" : "habits.toggle", "q" : "app.quit" }
		}
	}

}
```

!!! warning
    A control that owns its selection and a keymap that moves the cursor will disagree. If the table has the arrow keys, keep them out of the keymap.

Press down, enter, down, space and `q`.

```bx
app = new bxModules.bxtui.mvc.Launch( getDirectoryFromPath( getCurrentTemplatePath() ), "habits" ).make( { engine : "memory", width : 50, height : 11 } )
engine = app.terminal().engine()
for ( key in [ "down", "enter", "down", "space", "q" ] ) {
	engine.send( key )
}
app.run( "main" )
println( engine.toText( true ) )
println( "cursor " & app.store().model( "habits" ).cursor() )
```

```text
╭─ Habits ───────────────────────────────────────╮
│  Done   Habit                                  │
│------------------------------------------------│
│  [ ]    Read                                   │
│  [x]    Walk                                   │
│> [x]    Write                                  │
│                                                │
│                                                │
│[===========================              ]  67%│
│1 to go                                         │
╰────────────────────────────────────────────────╯
cursor 3
```

Enter toggled Walk, space toggled Write, and the cursor of the model is on row 3. The table told the handler where it was, and the model remembered.

## Try it

Change `x-on:activate` to point at a new action that shows a toast with the name of the row. Write the handler method for it.

## Check yourself

- Which attribute calls an action when a row is chosen?
- Why was the `next` action removed?
- What does `x-bind:value` do that `value="#...#"` does not?
