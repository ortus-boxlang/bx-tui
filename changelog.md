# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

----

## [Unreleased]

* The `bxtui` command line (`boxlang.executable` in `box.json`): `new` (templates `blank`, `counter`, `dashboard`, `todo` and `wizard` built from `examples/`, `--repo`, `--forgebox`), `examples`, `doctor`, `completions`, `run`, `build` (native binary with MatchBox), `test`, `lint`, `actions`, `add`, `themes`, `record`, `replay` and `agents sync`. `ModuleConfig.main()` and `dispatch()` run it, each verb is a class in `src/main/bx/cli` that says what it is in `meta()`, and the help, the tab completion scripts in `completions/` and `docs/reference/cli.md` are made from that. Specs fail when the templates drift from the examples or the generated files drift from the verbs. The course lesson "Scaffold with bxtui new" uses the real command
* Docs site structure: the milestone plans (M1 to M10), the deferred items plan and the bx-ui-forms name clash page are no longer published (the facts that were still useful moved into the terminal guide and the design); new Help section (FAQ, troubleshooting, getting help, contributing, release notes), new Reference section (controls, polyfill controls, themes, events and keys, configuration, `bxtui-record`, version files), a Project section (design, extensions), and the API landing page; the docs tree starts closed (`navExpandAll: false`)
* Docs site header and footer: the standard Ortus product header and footer on every page (skip link, primary links, search, theme toggle, BoxLang ecosystem menu, four footer columns, social links), responsive and keyboard accessible
* `DocLinks::unlisted` takes a section, and `DocsSpec` checks the index of the reference, help and project sections
* First iteration of this module
* M7: component tags for every control, the `ui` closure API, template views, layouts and components, prompts, the wizard, debug mode with `tui.log`, the `f12` overlay and hot reload
* M8 polyfill controls: `textarea`, `number`, `masked`, `password`, `slider`, `datagrid`, `tree`, `datepicker`, `timepicker`, `form`, `markdown`, `syntax` and `image`
* M10: `Color.channels`, `toHex` and `mix`; `Ui::ellipsize`, `bytes` and `hints`; the `bxtui-record` tool (record, frames, info); the TuiKit migration guide, the examples, the recorder guide and a finished getting started; specs for DocBox coverage and doc links
* M10 recordings: `Cast`, `Tour` and `TourPlayer` play a scripted tour of an example into an asciicast v2 file without a terminal, `bin/cast2gif.py` turns a cast into a small GIF, `bin/record-examples.sh` makes them all, and every example has a `tour.txt`, a `.cast` and a `.gif` in `docs/assets/recordings`
* bxtop recording: `examples/bxtop/tour.txt`, a `bxtop` case in the recorder tool (seeded fake provider, manual sampling) and its `.cast`, `.gif` and `.mp4`
* Native binaries: `Baker` (`bin/bxtui-bake.bxs`) bakes an app, `AppLoader` and `ViewRenderer` run from a manifest, `Assets` and `Resources` read theme files from the app folder or the resources of a binary, `bin/build-native.sh` builds `examples/bxtop` as one native binary, and `src/test/run.sh native` runs it from an empty folder in a pseudo-terminal
* Native binaries: the baker includes the baked templates by their path under the working folder (`/examples/bxtop/baked/...`), the way MatchBox keys packed templates since matchbox#323, so the binary finds them from any folder. `/baked` only worked while MatchBox keyed them from the entry script's folder
* `native.yml` builds `examples/bxtop` as a native binary for Linux (x86_64, arm64), macOS (arm64, x86_64) and Windows (x86_64) on pushes to `development` and `main` and uploads the files to S3
* `pr.yml` builds the Linux x86_64 binary of `examples/bxtop` and starts it in a pseudo terminal on pull requests that change the module, the app, the build scripts or the pseudo-terminal test, so a change that breaks the native binary is found before it merges
* Build: Gradle tries a Maven Central mirror (`mavenCentralMirror` in `gradle.properties`) before Maven Central for plugins and dependencies, because Maven Central answers 429 to shared CI runner addresses now and then
* `native.yml` publishes `version-snapshot.properties` (push to `development`) and `version-latest.properties` (push to `main`) to the root of `.../boxlang-modules/bx-tui/` on S3, like BoxLang does, with `version`, `buildDate`, `matchbox` (the MatchBox snapshot the build used) and `boxlang`. `bin/version-properties.sh` writes and checks them, `pr.yml` runs the check, and the Version files guide says how to read them
* Site: a new home page (a hero that replays the bxtop recording, features, quick start and the bxtop download table with the version files), a gallery page that replays the recordings of all eight examples in the browser, a short and honest CommandBox page, and a bx-sites look with the BoxLang brand colors and a light theme. The gallery is the list `docs/data/recordings.yaml`, the player is `docs/assets/js/bxtui-replay.js` (xterm.js 5.5.0 from jsdelivr, lazy loaded, idle time limit, reduced motion respected, keyboard controls, scales to a phone), and the guide "The replay gallery" says how to add a recording and record again
* Docs workflow: the site is published for the custom domain `bxtui.boxlang.io` (`docs/CNAME` is copied into `site/`), `baseURL` of `bxsites.yaml` is that domain
