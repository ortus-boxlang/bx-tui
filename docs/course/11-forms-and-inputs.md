---
title: "Forms and inputs"
order: 11
icon: phosphor-duotone:textbox
summary: Open a form in a window and read what the user typed.
description: Open a form in a window and read what the user typed.
tags: [course, polish]
---

# Forms and inputs

So far the habits are fixed. In this lesson you open a window with a form, so the user can add one. The form checks the input before it sends it.

## What you will learn

- `context.openWindow` opens a window with any content
- A `form` holds inputs and selects, validates them and submits
- The handler of `onsubmit` receives the values as a struct

## The model

Give each habit a time of day, and add a method that appends a habit.

```bx
/**
 * Three habits, none of them done, the first one selected.
 *
 * @return This model.
 */
function init() {
	super.init()
	variables.items   = [
		{ name : "Read", when : "morning", done : false },
		{ name : "Walk", when : "afternoon", done : false },
		{ name : "Write", when : "evening", done : false }
	]
	variables.cursor  = 1
	variables.history = [ 0 ]
	return this
}
```

```bx
/**
 * Adds a habit that is not done yet, at the end of the list.
 *
 * @name The name of the habit.
 * @when When in the day it belongs: morning, afternoon or evening.
 */
function add( required string name, string when = "morning" ) {
	variables.items.append( { name : arguments.name, when : arguments.when, done : false } )
}
```

`rows()` also returns `when`, so the table can show it.

```bx
/**
 * The habits as table rows, each with its position as id. The rows are built again only when the model changed.
 */
function rows() {
	return cached( "rows", () => variables.items.map( ( habit, index ) => {
		return { id : index, mark : habit.done ? "[x]" : "[ ]", name : habit.name, when : habit.when }
	} ) )
}
```

## The form

The window is built with `Elements::make`, as in lesson 3. A form has a submit label and an `onsubmit` action. Its children are the inputs.

```bx
/**
 * Opens a window with a form: a name and a time of day. The form checks the name before it submits.
 *
 * @context The call context.
 */
function add( context ) {
	var make = bxModules.bxtui.core.Elements::make
	context.openWindow( {
		id      : "newhabit",
		kind    : "popover",
		title   : "New habit",
		width   : 48,
		height  : 8,
		content : make( "form", { id : "newhabit", submit : "Add habit", labelwidth : 10, onsubmit : "habits.create" }, [
			make( "input", { id : "name", name : "name", label : "Name", required : true, minlength : 3, placeholder : "what to do" } ),
			make( "select", { id : "when", name : "when", label : "When", options : [ "morning", "afternoon", "evening" ], value : "morning", height : 1 } )
		] )
	} )
}
```

- `required` and `minlength` are checked when you submit. A name with fewer than 3 letters shows an error under the field and the form does not submit.
- `select` takes the list of `options` and a start `value`
- `kind : "popover"` draws the window on top, with a title

When the form is valid, the action named in `onsubmit` runs and `context.event().value` holds the fields by name.

```bx
/**
 * Adds the habit of the form and closes the window.
 *
 * @context The call context.
 */
function create( context ) {
	var values = context.event().value
	context.model( "habits" ).add( values.name, values.when ?: "morning" )
	context.closeWindow()
	context.toast( "Added: " & values.name, "info" )
}
```

Bind the key `n` to `habits.add`, with a label, in `config/Tui.bx`.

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
				"n"      : "habits.add",
				"g r"    : "habits.reset",
				"q"      : "app.quit"
			},
			labels   : {
				"habits.toggle" : "Mark the habit done or not done",
				"habits.reset"  : "Start the day again",
				"habits.add"    : "Add a habit"
			}
		}
	}

}
```

Add a column for `when` to the table of the view.

```html
<bx:script>
habits = models.habits
left   = settings.goal - habits.doneCount()
</bx:script>
<bx:row height="4" gap="1">
	<bx:use component="stat" id="done" title="Done" value="#habits.doneCount()#" />
	<bx:use component="stat" id="goal" title="Goal" value="#settings.goal#">
		<bx:label text="#left gt 0 ? left & ' to go' : 'reached'#" align="center" height="1" style="muted" />
	</bx:use>
</bx:row>
<bx:table id="habits" rows="#habits.rows()#" selectable="true" autofocus="true" x-on:change="habits.select" x-on:activate="habits.toggle">
	<bx:column key="mark" heading="Done" width="6" />
	<bx:column key="name" heading="Habit" />
	<bx:column key="when" heading="When" width="12" />
</bx:table>
<bx:progress x-bind:value="models.habits.doneCount" max="#settings.goal#" height="1" style="success" />
```

## Run it

The script presses `n`, types `Stretch`, tabs twice to the submit button and presses enter.

```bx
app = new bxModules.bxtui.mvc.Launch( getDirectoryFromPath( getCurrentTemplatePath() ), "habits" ).make( { engine : "memory", width : 60, height : 17 } )
engine = app.terminal().engine()
engine.send( "n" )
for ( character in "Stretch".listToArray( "" ) ) {
	engine.send( character )
}
engine.send( "tab" )
engine.send( "tab" )
engine.send( "enter" )
engine.send( "q" )
app.run( "main" )
println( engine.toText( true ) )
println( app.store().model( "habits" ).items().len() & " habits" )
```

```text
╭─ Habits ─────────────────────────────────────────────────╮
│╭─ Done ────────────────────╮ ╭─ Goal ───────────────────╮│
││             0             │ │            3             ││
││                           │ │         3 to go          ││
│╰───────────────────────────╯ ╰──────────────────────────╯│
│  Done   Habit                                When        │
│----------------------------------------------------------│
│> [ ]    Read                                 morning     │
│  [ ]    Walk                                 afternoon   │
│  [ ]    Write                                evening     │
│  [ ]    Stretch                              morning     │
│                                                          │
│                                                          │
│                                        ╭─ info ─────────╮│
│[                                       │Added: Stretch  ││
│up down  space toggle  n new  g r reset ╰────────────────╯│
╰──────────────────────────────────────────────────────────╯
4 habits
```

The new habit is in the list, with the toast from the handler.

## Try it

Add a third input, a number input for minutes, and show it in a column. Look in the [controls reference](../reference/polyfill-controls.md) for the name and attributes.

## Check yourself

- Which action receives the values of the form?
- What does `minlength` do on submit?
- How does a handler close the window?
