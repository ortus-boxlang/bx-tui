# ⚡︎ BoxLang Module: BoxLang TUI

```
|:------------------------------------------------------:|
| ⚡︎ B o x L a n g ⚡︎
| Dynamic : Modular : Productive
|:------------------------------------------------------:|
```

<blockquote>
	Copyright Since 2023 by Ortus Solutions, Corp
	<br>
	<a href="https://www.boxlang.io">www.boxlang.io</a> |
	<a href="https://www.ortussolutions.com">www.ortussolutions.com</a>
</blockquote>

<p>&nbsp;</p>

**The terminal UI module for BoxLang.** One design and one API that behave the same on the JVM (`boxlang`) and on native binaries built with MatchBox (Rust).

> Status: milestones M1 to M10 are built (core, engines, app framework, controls, views and tags, polyfill controls, terminal pane, examples, docs). Nothing is published yet: build the module from this repository. The design is in [docs/project/design.md](docs/project/design.md).

What it is for:

- Full-screen and inline terminal apps: layout, styled text, controls, keyboard, mouse, resize, images.
- An app framework: models, a store, handlers and actions, a keymap, windows, a command palette, prompts, a wizard, template views with tags, themes, debug mode and hot reload.
- Headless rendering: draw an app into a cell buffer, assert on it in tests, turn it into text.
- Pseudo-terminals and terminal emulation: run a program in a pty, read its screen, record it, replay it.

## Quick start

```bash
./gradlew shadowJar                     # assembles build/module
mkdir -p /tmp/bxhome/modules && ln -s "$PWD/build/module" /tmp/bxhome/modules/bxtui
BOXLANG_HOME=/tmp/bxhome boxlang examples/counter/Launcher.bx
matchbox --module build/module examples/counter/Launcher.bx
```

```boxlang
session = tui();
session.run(
	( frame ) => frame.write( 2, 1, "Hello from bx-tui. Press q." ),
	( event ) => event.type() == "key" && event.keyName() == "q" ? "quit" : ""
);
```

## Documentation

| Read | For |
| --- | --- |
| [Getting started](docs/getting-started.md) | Build, a first screen, the examples, the tests |
| [Guides](docs/guides/index.md) | Every part of the module |
| [Examples](docs/guides/examples.md) | Seven apps in `examples/` that run on both runtimes |
| [Migrating from TuiKit](docs/guides/migrating.md) | BxOS screens and the terminal code of bx-agents |
| [The recorder tool](docs/reference/bxtui-record.md) | `bin/bxtui-record.bxs`: record, frames, info |
| [Design](docs/project/design.md) and [extensions](docs/project/extensions.md) | The plan, the rules and the known issues |
| [Contributing](docs/help/contributing.md) | How to work on the module |

The site is built from `docs/` with bx-sites and published to GitHub Pages; the API reference is generated from the DocBox comments.

## Directory structure

- `.github/workflows` - CI: tests, the docs site, snapshots and releases
- `bin` - `bxtui-record.bxs`, the recorder tool
- `docs` - the documentation site: guides, the design and the milestone plans
- `examples` - the example apps, one folder each
- `src/main/bx` - the module: `core` (buffer, colors, events, layout, controls registry), `controls`, `components` (tags), `engines`, `mvc` (app framework), `polyfill`, `terminal`, `bifs`
- `src/main/java` - the bridge to the real terminal on the JVM
- `src/test` - TestBox specs (`bx/specs`), parity scripts for BoxLang and MatchBox (`bx/parity`), goldens (`resources/golden`), the pty tests (`pty`)
- `box.json`, `build.gradle`, `settings.gradle` - the module and its build

## Gradle tasks

| Task | Description |
| --- | --- |
| `shadowJar` | Builds the jar with the real terminal engine and assembles `build/module` |
| `build` | The default lifecycle task: compile, test, package |
| `clean` | Deletes the `build` folders |
| `downloadBoxLang` | Downloads the BoxLang binary the Java tests use |
| `spotlessCheck`, `spotlessApply` | Check or fix the formatting of the Java code |
| `javadoc` | Generates the Javadocs |
| `tasks` | Lists every task |

## Tests

```bash
src/test/install-testbox.sh
src/test/run.sh                          # TestBox specs on BoxLang, parity scripts on BoxLang and MatchBox
MATCHBOX=/path/to/matchbox src/test/run.sh all
```

Every behavior has a TestBox spec on BoxLang and a small parity script on MatchBox, and every control has a golden screen. See [docs/guides/testing.md](docs/guides/testing.md).

## Install the project skills

If you use the Copilot agent workflow, restore the project skills from `skills-lock.json` from the project root:

```bash
npx skills experimental_install
```

## Github Actions

The workflows test every pull request, build and publish the docs site to GitHub Pages from `development`, publish snapshots and release the module to ForgeBox and the Ortus S3 account. They need the organization secrets `FORGEBOX_TOKEN`, `AWS_ACCESS_KEY` and `AWS_ACCESS_SECRET`.

## Ortus Sponsors

BoxLang is a professional open-source project and it is completely funded by the [community](https://patreon.com/ortussolutions) and [Ortus Solutions, Corp](https://www.ortussolutions.com). Ortus Patreons get many benefits like a cfcasts account, a FORGEBOX Pro account and so much more. If you are interested in becoming a sponsor, please visit our patronage page: [https://patreon.com/ortussolutions](https://patreon.com/ortussolutions)

### THE DAILY BREAD

> "I am the way, and the truth, and the life; no one comes to the Father, but by me (JESUS)" Jn 14:1-12
