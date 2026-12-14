---
title: "Hello terminal"
order: 1
icon: phosphor-duotone:terminal-window
summary: Draw a first screen with tui() and run it without a terminal.
description: Draw a first screen with tui() and run it without a terminal.
tags: [course, getting-started]
---

# Hello terminal

In this lesson you draw your first screen with one function, `tui()`, and run it twice: once in a real terminal and once with no terminal at all. By the end you know what a view function and an event function are.

!!! info "Before you start"
    You need the bx-tui module built and linked, so that `bxModules.bxtui` resolves. The steps are in [Build the module](../getting-started.md#build-the-module). The course runs on BoxLang 1.20 or later on the JVM. Lesson 15 uses [MatchBox](https://matchbox.boxlang.io) (RUST).

## What you will learn

- What `tui()` returns and how it picks an engine
- The two functions you give to `run()`: a view and an event handler
- How to run a screen with no terminal and read it back as text

## Draw a screen

Save this as `hello.bxs`.

```bx
import bxModules.bxtui.core.Style
import bxModules.bxtui.core.Color

screen = tui()
result = screen.run(
	( frame ) => frame.write( 2, 1, "Hello from bx-tui. Press q.", new Style().bold().foreground( Color::named( "green" ) ) ),
	( event ) => event.type() == "key" && event.keyName() == "q" ? "quit" : ""
)
println( "stopped: " & result.reason )
```

`tui()` starts a screen on the right engine. In a real terminal it is the terminal engine. When there is no terminal (a pipe, a build server, a test) it is the memory engine, which draws into a buffer instead.

`run()` takes two functions. The view function draws into a frame, a grid of cells, every time the screen needs it. The event function sees every key and mouse event. It returns `"quit"` to stop, and an empty string to carry on.

Run it in a terminal.

```bash
boxlang hello.bxs
```

You see the text in bold green. Press `q` and it prints `stopped: quit`. Run the same file with the output piped, `boxlang hello.bxs | cat`, and there is no terminal to draw on, so the memory engine takes over and the run ends at once.

```text
stopped: drained
```

## Run it with no terminal

The memory engine is the reason bx-tui apps are easy to test. Ask for it by name, give it a size, and queue the key presses before you run. Save this as `headless.bxs`.

```bx
screen = tui( engine = "memory", width = 40, height = 3 )
screen.engine().send( "q" )
result = screen.run(
	( frame ) => frame.write( 2, 1, "Hello from bx-tui. Press q." ),
	( event ) => event.type() == "key" && event.keyName() == "q" ? "quit" : ""
)
println( screen.engine().toText( true ) )
println( "stopped: " & result.reason )
```

`engine().send( "q" )` queues a key. `toText( true )` reads the screen back as text, and the `true` keeps the blank rows.

```text

  Hello from bx-tui. Press q.

stopped: quit
```

The screen is 40 cells wide and 3 high. The text starts at column 2 of row 1, inside the blank row above and below. The run stopped with `quit` because the queued `q` arrived.

## Try it

Change the position in `frame.write( 2, 1, ... )` to `10, 2`, and run `headless.bxs` again. Where does the text land? Then change `height = 3` to `height = 1` and see what happens to a write on row 1.

## Check yourself

- What does `tui()` choose between, and when?
- What does the event function return to stop the run?
- Why can you print the screen of `headless.bxs` but not the screen of `hello.bxs` in a pipe?

Next, you give the app a proper folder, and the whole thing becomes an app with models, handlers and views.
