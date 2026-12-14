---
title: "Rows, columns and grids"
order: 4
icon: phosphor-duotone:layout
summary: Place controls side by side, stacked, or in a grid.
description: Place controls side by side, stacked, or in a grid.
tags: [course, foundations]
---

# Rows, columns and grids

A panel stacks its children from top to bottom. In this lesson you place controls side by side with a row, and in a table of cells with a grid. You also change the Habits view.

## What you will learn

- `column` stacks, `row` places side by side, `grid` fills cells
- `height`, `width` and `gap` are the only sizing you need
- A control with no size takes the space that is left

## Three layout controls

Save this as `layout.bxs`.

```bx
import bxModules.bxtui.core.Elements
import bxModules.bxtui.core.Interaction
import bxModules.bxtui.core.Buffer

make = Elements::make
root = make( "column", { gap : 0 }, [
	make( "row", { height : 3, gap : 1 }, [
		make( "panel", { title : "Done", text : "2", border : "rounded" } ),
		make( "panel", { title : "Goal", text : "3", border : "rounded", width : 12 } )
	] ),
	make( "grid", { columns : 3, gap : 1 }, [
		make( "panel", { title : "Mon", text : "x" } ),
		make( "panel", { title : "Tue", text : "x" } ),
		make( "panel", { title : "Wed", text : "-" } ),
		make( "panel", { title : "Thu", text : "x" } ),
		make( "panel", { title : "Fri", text : "-" } ),
		make( "panel", { title : "Sat", text : "-" } )
	] )
] )
frame = new Buffer( 40, 12 )
new Interaction( root ).draw( frame )
println( frame.toText( true ) )
```

```text
╭─ Done ──────────────────╮ ╭─ Goal ───╮
│2                        │ │3         │
╰─────────────────────────╯ ╰──────────╯
+- Mon -----+ +- Tue -----+ +- Wed ----+
|x          | |x          | |-         |
|           | |           | |          |
+-----------+ +-----------+ +----------+

+- Thu -----+ +- Fri -----+ +- Sat ----+
|x          | |-          | |-         |
|           | |           | |          |
+-----------+ +-----------+ +----------+
```

- The `row` is 3 high. It holds two panels with a gap of 1 cell. The second panel has a `width` of 12, so the first one takes all the rest of the width.
- The `grid` has three columns. Six panels fill it in order, three to a row, and the rows share the height that is left.
- The outer `column` stacks the row above the grid.

Grid panels here use the default border, which draws with plus signs and dashes. Rounded corners need `border : "rounded"`.

## The same in bxm

Replace `views/main.bxm` of Habits. The tags are named after the controls, and attributes are the same as the ones you passed to `make`.

```html
<bx:script>
habits = models.habits
</bx:script>
<bx:panel title="#settings.title#" border="rounded">
	<bx:row height="4" gap="1">
		<bx:panel title="Done" text="#habits.doneCount()#" border="rounded" />
		<bx:panel title="Goal" text="#settings.goal#" border="rounded" width="12" />
	</bx:row>
	<bx:progress value="#habits.doneCount()#" max="#settings.goal#" height="1" style="success" />
	<bx:grid columns="3" gap="1">
		<bx:panel title="Read" text="[ ]" />
		<bx:panel title="Walk" text="[ ]" />
		<bx:panel title="Write" text="[ ]" />
	</bx:grid>
	<bx:button id="complete" label="Done" x-on:click="habits.complete" height="1" />
</bx:panel>
```

Run `boxlang run.bxs` from the folder of the project with the memory engine and a height of 16.

```text
╭─ Habits ───────────────────────────────────────╮
│╭─ Done ──────────────────────────╮ ╭─ Goal ───╮│
││0                                │ │3         ││
││                                 │ │          ││
│╰─────────────────────────────────╯ ╰──────────╯│
│[                                         ]   0%│
│+- Read -------+ +- Walk ------+ +- Write -----+│
│|[ ]           | |[ ]          | |[ ]          |│
│|              | |             | |             |│
│|              | |             | |             |│
│|              | |             | |             |│
│|              | |             | |             |│
│|              | |             | |             |│
│+--------------+ +-------------+ +-------------+│
│[ Done ]                                        │
╰────────────────────────────────────────────────╯
```

The two panels sit in a row, the progress bar fills the width, and the three habit panels share the grid. The habit panels are static for now. In lesson 7 they become a table that reads the model.

## Try it

Change `columns="3"` to `columns="2"` and add a fourth habit panel. Make the `Goal` panel `width="20"`. Draw again and look at what moved.

## Check yourself

- Which control places two panels side by side?
- How do you give one child of a row a fixed width?
- What does a grid do with six children and three columns?
