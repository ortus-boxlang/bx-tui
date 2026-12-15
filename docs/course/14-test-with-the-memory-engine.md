---
title: "Test with the memory engine"
order: 14
icon: phosphor-duotone:flask
summary: Drive the whole app with keys in a TestBox spec.
description: Drive the whole app with keys in a TestBox spec.
tags: [course, ship]
---

# Test with the memory engine

An app that draws into memory can be tested without a terminal. In this lesson you write a [TestBox](https://testbox.ortusbooks.com) spec for Habits that presses keys and reads the screen.

## What you will learn

- Run the whole app on the memory engine, with keys queued ahead
- Read state from the store and the screen from the engine
- Test a form, a chord and a confirm without a terminal

## The spec

The scaffold made `tests/specs/AppSpec.bx` for you. Add `tests/specs/HabitsSpec.bx` next to it.

```bx
/**
 * The habits app on the memory engine: no terminal, no timing. A spec presses keys, runs the app until it quits and reads
 * the screen back as text.
 */
class extends="testbox.system.BaseSpec" {

	/**
	 * The project folder: two folders above this file.
	 *
	 * @return The folder as an absolute path.
	 */
	private function projectFolder() {
		return getCanonicalPath( getDirectoryFromPath( getCurrentTemplatePath() ) & "../.." )
	}

	/**
	 * Makes an app on a memory screen, queues the keys and a final q, runs it and returns the app.
	 *
	 * @keys The keys to press, one per entry.
	 */
	private function play( required array keys ) {
		var app    = new bxModules.bxtui.cli.AppHost().make( projectFolder(), { engine : "memory", width : 70, height : 16 } )
		var engine = app.terminal().engine()
		for ( var key in arguments.keys ) {
			engine.send( key )
		}
		engine.send( "q" )
		app.run( "main" )
		return app
	}

	function run( testResults, testBox ) {
		describe( "the habits app", () => {

			it( "starts with nothing done", () => {
				var app = play( [] )
				expect( app.store().model( "habits" ).doneCount() ).toBe( 0 )
				expect( app.terminal().engine().toText( true ) ).toInclude( "3 to go" )
			} )

			it( "marks the selected habit with the space key", () => {
				var app = play( [ "down", "space" ] )
				var habits = app.store().model( "habits" )
				expect( habits.items()[ 2 ].done ).toBeTrue()
				expect( habits.doneCount() ).toBe( 1 )
			} )

			it( "shows a toast when the goal is reached", () => {
				var app = play( [ "space", "down", "space", "down", "space" ] )
				expect( app.terminal().engine().toText( true ) ).toInclude( "Goal reached" )
			} )

			it( "asks before it starts the day again", () => {
				var app = play( [ "space", "g", "r", "y" ] )
				expect( app.store().model( "habits" ).doneCount() ).toBe( 0 )
			} )

			it( "adds a habit from the form", () => {
				var keys = [ "n" ]
				for ( var character in "Stretch".listToArray( "" ) ) {
					keys.append( character )
				}
				keys.append( "tab" )
				keys.append( "tab" )
				keys.append( "enter" )
				var app = play( keys )
				expect( app.store().model( "habits" ).items() ).toHaveLength( 4 )
				expect( app.terminal().engine().toText( true ) ).toInclude( "Stretch" )
			} )

		} )
	}

}
```

The private method `play( keys )` is the whole technique.

1. It makes the app with `engine : "memory"` and a size
2. It queues the keys, and a last `q`, so the run ends by itself
3. It runs the app and returns it

After that the spec reads the result two ways. `app.store().model( "habits" )` gives the model, for checks on state. `app.terminal().engine().toText( true )` gives the screen as text, for checks on what the user sees.

- The chord test sends `g`, `r` and `y` as three keys
- The form test types the name one letter at a time, with `tab` to reach the submit button
- Nothing sleeps and nothing waits. The memory engine draws the frames the run needs and stops

## Run it

TestBox runs the specs. Install it with `box install` (the `box.json` of the project lists it), or in a checkout of bx-tui run `src/test/install-testbox.sh` and put it into `./testbox`. Then run, from the folder of the project:

```bash
bxtui test
```

`bxtui test` runs every spec under `tests/specs` in the same process and prints a summary. `bxtui test --update-golden` writes the golden screens that the scaffold spec compares. Without the command line, run TestBox yourself: `boxlang testbox/system/runners/BoxLangRunner.bx --directory=tests/specs --recurse=true --reporter=text`. The path to the runner depends on where you installed TestBox.

```text
√tests.specs.HabitsSpec
[Passed: 5] [Failed: 0] [Errors: 0] [Skipped: 0] [Suites/Specs: 1/5]

( √ ) the habits app
    ( √ ) starts with nothing done
    ( √ ) marks the selected habit with the space key
    ( √ ) shows a toast when the goal is reached
    ( √ ) asks before it starts the day again
    ( √ ) adds a habit from the form
```

A failing spec prints the text of the screen it saw, so you can see what went wrong.

## Try it

Write a spec for the theme key: press `t` and check `app.themeName()` is `dusk`. Then a spec that presses `n`, types a name of two letters and checks that the habit count is still 3.

## Check yourself

- What does `play` do before it returns the app?
- How do you read the screen in a spec?
- Why does the spec send `q` last?
