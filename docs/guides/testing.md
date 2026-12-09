---
title: Testing
order: 5
summary: TestBox specs on BoxLang and parity scripts on MatchBox.
---

# Testing

Two layers, both run by `src/test/run.sh`:

| Layer | Where | Runs on | Source of truth |
|---|---|---|---|
| TestBox specs | `src/test/bx/specs` | BoxLang | yes |
| Parity scripts | `src/test/bx/parity` | BoxLang and MatchBox | the same behavior, checked on both |

MatchBox cannot load TestBox (it is CFML based), so the parity scripts are small plain `.bxs` files that print `<name> ok` and throw on a mismatch.

## Run

```bash
src/test/install-testbox.sh      # TestBox 7.2.2 and globber 3.2.0 into ./testbox
./gradlew shadowJar              # builds build/module
src/test/run.sh                  # specs, then parity
src/test/run.sh specs            # only the specs
MATCHBOX=/path/to/matchbox src/test/run.sh parity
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

`tests.yml` runs the Gradle tests and `run.sh` on Linux, and a separate MatchBox job builds MatchBox `develop` and runs the parity scripts.
