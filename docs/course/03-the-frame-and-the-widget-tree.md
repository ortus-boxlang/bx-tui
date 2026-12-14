---
title: "The frame and the widget tree"
order: 3
icon: phosphor-duotone:tree-structure
summary: Build a tree of controls and draw it into a frame.
description: Build a tree of controls and draw it into a frame.
tags: [course, foundations]
---

# The frame and the widget tree

Before you write views, look at what a view makes. In this lesson you build a small tree of controls in code, draw it into a frame and read the frame back as text.

## What you will learn

- A frame is a grid of cells, and a `Buffer` is the frame you draw into
- A screen is a tree of elements: a root, and children inside it
- Two ways to build the tree: `Elements::make` and the closure API of `ViewBuilder`

## Build a tree

Save this as `tree.bxs`. It does not need an app folder.

```bx
import bxModules.bxtui.core.Elements
import bxModules.bxtui.core.Interaction
import bxModules.bxtui.core.Buffer

root = Elements::make( "panel", { title : "Habits", border : "rounded" }, [
	Elements::make( "label", { text : "1 of 3 done", height : 1 } ),
	Elements::make( "progress", { value : 1, max : 3, height : 1 } ),
	Elements::make( "button", { label : "Done", height : 1 } )
] )
frame = new Buffer( 40, 6 )
new Interaction( root ).draw( frame )
println( frame.toText( true ) )
println( root.type )
println( root.children.len() & " children" )
println( root.children[ 2 ].attributes.max )
```

`Elements::make( type, attributes, children )` makes one element. The first argument is the control, `panel`, `label`, `progress` or `button`. The attributes are plain values. The children are more elements. Here the panel is the root and holds three children.

`new Buffer( 40, 6 )` is a frame 40 cells wide and 6 high. `Interaction` lays the tree out inside the frame and draws it.

```text
╭─ Habits ─────────────────────────────╮
│1 of 3 done                           │
│[==========                     ]  33%│
│[ Done ]                              │
│                                      │
╰──────────────────────────────────────╯
panel
3 children
3
```

The last three lines of the output read the tree back: the root is a `panel`, it has three children, and the second one has `max` 3. A tree is data. You can read it, change it and draw it again.

## The same tree with the closure API

`ViewBuilder` builds the same tree with function calls. Each control is a method, and a panel takes a closure for its children. Save this as `tags.bxs`.

```bx
import bxModules.bxtui.core.Buffer
import bxModules.bxtui.core.Interaction
import bxModules.bxtui.core.ViewBuilder

root = new ViewBuilder().root( ( ui ) => ui.panel( "Habits", { border : "rounded" }, () => {
	ui.label( "1 of 3 done", { height : 1 } )
	ui.progress( { value : 1, max : 3, height : 1 } )
} ) )
frame = new Buffer( 40, 5 )
new Interaction( root ).draw( frame )
println( frame.toText( true ) )
```

```text
╭─ Habits ─────────────────────────────╮
│1 of 3 done                           │
│[==========                     ]  33%│
│                                      │
╰──────────────────────────────────────╯
```

Both ways give the same screen. The bxm tags of lesson 7 are a third way. A template is turned into this same tree.

## How a frame becomes a screen

1. A view makes the tree of elements
2. `Interaction` lays it out inside the frame, from the size of the terminal
3. The frame is a buffer of cells. The engine compares it with the last one and sends only what changed to the terminal

That is all the engine does. It is why a screen can be drawn into memory and read as text, as you did in lesson 1.

## Try it

Add a second `label` to the tree in `tree.bxs` and make the buffer 8 rows high. Where does it appear? Then set `border : "single"` on the panel and compare the corners.

## Check yourself

- What are the three arguments of `Elements::make`?
- What does `Interaction` do with the tree and the buffer?
- Which line of output proves that the tree is data?
