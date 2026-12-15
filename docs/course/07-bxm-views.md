---
title: "bxm views"
order: 7
icon: phosphor-duotone:squares-four
summary: Describe the screen in a bxm template with tags.
description: Describe the screen in a bxm template with tags.
tags: [course, mvc]
---

# bxm views

A view is a template. In this lesson you write the Habits screen as bxm: a table of habits, a progress bar and a line that changes when the goal is reached.

## What you will learn

- bxm tags are named after the controls, and attributes are the attributes you know
- `#expr#` puts a value into an attribute
- `bx:script` runs code and `bx:if` and `bx:loop` branch and repeat

## The view

Replace `views/main.bxm`.

```html
<bx:script>
habits = models.habits
left   = settings.goal - habits.doneCount()
</bx:script>
<bx:panel title="#settings.title#" border="rounded">
	<bx:table rows="#habits.rows()#">
		<bx:column key="cursor" heading="" width="2" />
		<bx:column key="mark" heading="Done" width="6" />
		<bx:column key="name" heading="Habit" />
	</bx:table>
	<bx:progress value="#habits.doneCount()#" max="#settings.goal#" height="1" style="success" />
	<bx:if condition="#left gt 0#">
		<bx:label text="#left# to go" height="1" style="muted" />
	<bx:else>
		<bx:badge text="goal reached" kind="success" height="1" />
	</bx:if>
</bx:panel>
```

Read it from the top.

- The `bx:script` block runs first. It names the model and works out how many habits are left to do. The variables are in scope for the whole template.
- `bx:table` takes `rows`, the array from `habits.rows()`. The `bx:column` children say which key of a row each column shows, and how wide it is.
- `bx:progress` shows `value` out of `max`
- `bx:if` picks a label or a badge. A condition goes in `#...#`, and it uses `gt`, not `>`, because a `>` inside a tag would end the tag early.

The handler and the keymap are from lesson 6. The `habits.rows()` call is the model from lesson 5, which is why that method exists.

## What it draws

Play the keys of lesson 6 again: space, `j`, space, `j`, space and `q`. The keys still move the cursor of the model, and the first column of the table shows it. In the next lesson the table takes that job over.

```bx
app = new bxModules.bxtui.mvc.Launch( getDirectoryFromPath( getCurrentTemplatePath() ), "habits" ).make( { engine : "memory", width : 50, height : 11 } )
engine = app.terminal().engine()
for ( key in [ "space", "j", "space", "j", "space", "q" ] ) {
	engine.send( key )
}
app.run( "main" )
println( engine.toText( true ) )
```

```text
╭─ Habits ───────────────────────────────────────╮
│   Done   Habit                                 │
│------------------------------------------------│
│   [x]    Read                                  │
│   [x]    Walk                                  │
│>  [x]    Write                                 │
│                                                │
│                    ╭─ info ───────────────────╮│
│[===================│Goal reached. Well done.  ││
│<goal reached>      ╰──────────────────────────╯│
╰────────────────────────────────────────────────╯
```

All three habits are done, so the badge replaces the label, and the toast from the handler is on top.

## Loops

When you do not want a table, repeat a tag for each item with `bx:loop`.

```html
<bx:loop array="#habits.items()#" item="habit">
	<bx:label text="#habit.name#" height="1" />
</bx:loop>
```

Everything in a loop is plain bxm. Use a table when the rows are data and a loop when each item needs its own controls.

## Try it

Change the `bx:badge` kind from `success` to `warning`. Then add a `bx:column` for the `name` length, and see how the table shares the width.

## Check yourself

- Why does a condition use `gt` and not `>`?
- Where does the data of the table come from?
- What does `bx:script` do, and what is its scope?
