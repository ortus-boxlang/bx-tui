---
title: "Tables, lists and charts"
order: 12
icon: phosphor-duotone:table
summary: Show rows in a table and trends in a gauge, a sparkline and a heat strip.
description: Show rows in a table and trends in a gauge, a sparkline and a heat strip.
tags: [course, polish]
---

# Tables, lists and charts

The Habits app has a table and a progress bar. In this lesson you add a card with a gauge, a sparkline of the history and a heat strip, and you meet sorting and lists.

## What you will learn

- `gauge`, `sparkline` and `heat` show numbers as a picture
- The history of a model feeds a sparkline
- `sortable` and `listbox` on their own

## A strip for the heat map

Add one method to the model. It returns one number for each habit: 1 when it is done, 0 when not.

```bx
/**
 * One value from 0 to 1 for each habit: 1 when it is done. The heat strip draws them.
 */
function strip() {
	return variables.items.map( ( habit ) => habit.done ? 1 : 0 )
}
```

## The view

The table and a new card sit in a row. The card holds three charts.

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
<bx:row gap="1">
	<bx:table id="habits" rows="#habits.rows()#" selectable="true" autofocus="true" x-on:change="habits.select" x-on:activate="habits.toggle">
		<bx:column key="mark" heading="Done" width="6" />
		<bx:column key="name" heading="Habit" />
		<bx:column key="when" heading="When" width="12" />
	</bx:table>
	<bx:card title="Progress" border="rounded" width="26">
		<bx:gauge label="Goal" value="#habits.doneCount()#" max="#settings.goal#" height="1" />
		<bx:label text="history" height="1" style="muted" />
		<bx:sparkline values="#habits.history()#" max="#settings.goal#" height="1" />
		<bx:label text="today" height="1" style="muted" />
		<bx:heat values="#habits.strip()#" height="1" />
	</bx:card>
</bx:row>
```

- `gauge` is a labelled meter, with a value out of a max
- `sparkline` draws the values as a small chart. `habits.history()` is the list the model fills with every toggle, from lesson 5.
- `heat` draws one cell for each number, brighter for a larger one

Mark two habits and look at the card.

```bx
app = new bxModules.bxtui.mvc.Launch( getDirectoryFromPath( getCurrentTemplatePath() ), "habits" ).make( { engine : "memory", width : 70, height : 16 } )
engine = app.terminal().engine()
for ( key in [ "space", "down", "space", "q" ] ) {
	engine.send( key )
}
app.run( "main" )
println( engine.toText( true ) )
```

```text
╭─ Habits ───────────────────────────────────────────────────────────╮
│╭─ Done ─────────────────────────╮ ╭─ Goal ────────────────────────╮│
││               2                │ │               3               ││
││                                │ │            1 to go            ││
│╰────────────────────────────────╯ ╰───────────────────────────────╯│
│  Done   Habit               When         ╭─ Progress ─────────────╮│
│----------------------------------------- │ Goal [=======    ] 2/3 ││
│  [x]    Read                morning      │ history                ││
│> [x]    Walk                afternoon    │  -+                    ││
│  [ ]    Write               evening      │ today                  ││
│                                          │ @@                     ││
│                                          │                        ││
│                                          │                        ││
│                                          ╰────────────────────────╯│
│up down  space toggle  n new  g r reset  ctrl+p palette  q quit     │
╰────────────────────────────────────────────────────────────────────╯
```

## Sorting and lists

`sortable` lets a table sort by a column. Press `s` on the table to cycle the sort. A `listbox` shows a list of options. Save this as `sort.bxs`. It draws a table and a list, presses `s` twice, and draws again.

```bx
import bxModules.bxtui.core.Elements
import bxModules.bxtui.core.Interaction
import bxModules.bxtui.core.Buffer
import bxModules.bxtui.core.Event

make = Elements::make
rows = [
	{ id : 1, name : "Read", minutes : 20 },
	{ id : 2, name : "Walk", minutes : 45 },
	{ id : 3, name : "Write", minutes : 30 }
]
root = make( "column", {}, [
	make( "table", { id : "log", rows : rows, selectable : true, sortable : true, autofocus : true }, [
		make( "column", { key : "name", heading : "Habit" } ),
		make( "column", { key : "minutes", heading : "Min", width : 5 } )
	] ),
	make( "listbox", { id : "pick", options : [ "morning", "afternoon", "evening" ], height : 3 } )
] )
ui = new Interaction( root )
frame = new Buffer( 30, 9 )
ui.draw( frame )
ui.handle( Event::key( "s" ) )
ui.handle( Event::key( "s" ) )
ui.draw( frame )
println( frame.toText( true ) )
```

```text
  Habit                  Min ^
------------------------------
> Read                   20
  Write                  30
  Walk                   45

> morning
  afternoon
  evening
```

The header shows `^` on the sorted column, and the rows follow. Habits does not use `sortable`, because the model owns the order of its rows and the cursor index. A sort in the table would move the rows and leave the cursor behind. Sort in the model when an app has a cursor.

## Try it

Make the sparkline taller, `height="3"`, and see how the card shares its space. Then swap the heat strip for a second gauge.

## Check yourself

- Which model method feeds the sparkline?
- What does the `max` attribute of a gauge decide?
- Why is Habits not sortable in the table?
