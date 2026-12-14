---
title: Testing
order: 23
summary: TestBox specs on BoxLang and parity scripts on the native runtime.
---

# Testing

Two layers, both run by `src/test/run.sh`:

| Layer | Where | Runs on | Source of truth |
|---|---|---|---|
| TestBox specs | `src/test/bx/specs` | BoxLang | yes |
| Parity scripts | `src/test/bx/parity` | BoxLang and [MatchBox](https://matchbox.boxlang.io) (RUST) | the same behavior, checked on both |

[MatchBox](https://matchbox.boxlang.io) cannot load TestBox (it is CFML based), so the parity scripts are small plain `.bxs` files that print `<name> ok` and throw on a mismatch.

## Run

```bash
src/test/install-testbox.sh      # TestBox 7.2.2 and globber 3.2.0 into ./testbox
./gradlew shadowJar              # builds build/module
src/test/run.sh                  # specs, then parity
src/test/run.sh specs            # only the specs
MATCHBOX=/path/to/matchbox src/test/run.sh parity
MATCHBOX=/path/to/matchbox src/test/run.sh native   # builds examples/bxtop as a native binary and runs it from an empty folder
```

`run.sh` exits 1 if a spec fails. The TestBox runner itself always exits 0, so the script reads the failure list it writes.

## Write a spec

```boxlang
class extends="testbox.system.BaseSpec" {
	function run( testResults, testBox ) {
		describe( "Rect", () => {
			beforeEach( () => { variables.frame = new Rect( 2, 3, 10, 4 ); } );
			it( "reports where it is", () => {
				expect( frame.x() ).toBe( 2 );
			} );
		} );
	}
}
```

Share state through `variables.x` in `beforeEach`. Do not name a local after an imported class, BoxLang rejects it.

## CI

`tests.yml` runs the Gradle tests and `run.sh` on Linux (Gradle gets plugins and dependencies from a Maven Central mirror first, `mavenCentralMirror` in `gradle.properties`, because Maven Central answers 429 to shared runner addresses now and then), and a separate [MatchBox](https://matchbox.boxlang.io) job builds [MatchBox](https://matchbox.boxlang.io) `develop` and runs the parity scripts.

## Conformance suite and golden files

Every engine must show the same screen for the same frame and follow the same contract. `src/test/bx/support/Conformance.bx` is that suite. It takes an engine and checks two things:

- **Scenes.** A named frame (`hello`, `wide`, `layout`, `clip`, `styles.ansi`) is drawn, shown on the engine and compared with a golden file in `src/test/resources/golden`. A scene whose name ends in `.ansi` compares `toAnsi()` with its escape sequences. The others compare `toText()`.
- **Contract.** `enter`, `present` with and without patches, `send`, `poll`, `resize` and `leave` behave as `Engine` says.

`ConformanceSpec` runs it on BoxLang once per engine. `parity/conformance.bxs` runs the same suite on [MatchBox](https://matchbox.boxlang.io) against the same golden files, so a golden written on one runtime must match on the other.

To change a scene on purpose, rewrite its golden file and review the diff:

```bash
UPDATE_GOLDEN=1 src/test/run.sh all
```

When TamboUI or ratatui land they are added to the engine list in `ConformanceSpec` and must pass the same goldens.

## The control matrix

`src/test/bx/support/ControlMatrix.bx` lists a case for each core control: a tree, a size and input steps (keys, presses, wheel, moves, ticks). A run draws the tree, applies each step and records the screen and the action after every one. The record is compared with `src/test/resources/golden/controls/<case>.txt`. It runs as a spec on BoxLang and as `parity/controls.bxs` on [MatchBox](https://matchbox.boxlang.io). `UPDATE_GOLDEN=1` rewrites the files, and the diff in review is the check that a change is wanted.
