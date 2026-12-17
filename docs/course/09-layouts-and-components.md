---
title: "Layouts and components"
order: 9
icon: phosphor-duotone:stack
summary: Share a frame between views and build your own tags.
description: Share a frame between views and build your own tags.
tags: [course, mvc]
---

# Layouts and components

Two things repeat in most apps: the frame around every screen, and small pieces like a stat card. In this lesson you move the frame into a layout and the card into a component.

## What you will learn

- A layout wraps every view and holds a `bx:slot` where the view goes
- A component is a template you call as a tag, with properties and a slot
- Settings choose the layout

## A layout

Make `layouts/frame.bxm`. The `bx:slot` is where the view is drawn.

```html
<bx:panel title="#settings.title#" border="rounded">
	<bx:slot />
	<bx:label text="up down  space toggle  q quit" height="1" style="muted" />
</bx:panel>
```

Turn it on in `config/Tui.bx` with `layout : "frame"` in the settings.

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
			settings : { title : "Habits", goal : 3, layout : "frame" },
			keymap   : { "space" : "habits.toggle", "q" : "app.quit" }
		}
	}

}
```

The view no longer needs its own panel or its own hint line.

## A component

Make `components/stat.bxm`. A component reads its attributes as `properties`, and draws its children where the `bx:slot` is.

```html
<bx:card title="#properties.title#" border="rounded" height="#properties.height ?: 4#">
	<bx:label text="#properties.value#" align="center" height="1" style="primary" />
	<bx:slot />
</bx:card>
```

`properties.height ?: 4` is a default. If the caller sets no `height`, the card is 4 high.

## Use them

Replace `views/main.bxm`. The `bx:use` tag calls a component by name.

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
</bx:table>
<bx:progress x-bind:value="models.habits.doneCount" max="#settings.goal#" height="1" style="success" />
```

The second stat card has a child label. It lands in the slot of the component, under the value.

```bx
app = new bxModules.bxtui.mvc.Launch( getDirectoryFromPath( getCurrentTemplatePath() ), "habits" ).make( { engine : "memory", width : 50, height : 16 } )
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
│╭─ Done ───────────────╮ ╭─ Goal ──────────────╮│
││          2           │ │          3          ││
││                      │ │       1 to go       ││
│╰──────────────────────╯ ╰─────────────────────╯│
│  Done   Habit                                  │
│------------------------------------------------│
│  [ ]    Read                                   │
│  [x]    Walk                                   │
│> [x]    Write                                  │
│                                                │
│                                                │
│                                                │
│[===========================              ]  67%│
│up down  space toggle  q quit                   │
╰────────────────────────────────────────────────╯
cursor 3
```

The panel and the hint line come from the layout. The two cards come from the component, one with a child. Change the layout and every screen of the app changes with it.

## Try it

Make a second component, `hint.bxm`, with one label, and use it in the layout for the hint line. Then give the `stat` component a `kind` property that sets the card border.

## Check yourself

- Where does a view appear inside a layout?
- How does a component read the attributes of the tag that called it?
- Which setting turns a layout on?
