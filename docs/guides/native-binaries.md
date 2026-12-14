---
title: Native binaries
order: 18
summary: Build an app as one native binary, what is baked at build time and what is read at run time.
---

# Native binaries

A bx-tui app can ship as one native binary: no BoxLang, no module folder, no app folder, no parser and no compiler at run time. [MatchBox](https://matchbox.boxlang.io) (RUST) builds it. The JVM and [MatchBox](https://matchbox.boxlang.io) run from source keep the app folder, the view compiler and hot reload exactly as before. A binary is a second way to run the same app, chosen at build time.

## What is baked and what is read

| What | When it is prepared | In the binary |
| --- | --- | --- |
| Classes: `config/Tui.bx`, models, handlers, anything they use | Compiled by the [MatchBox](https://matchbox.boxlang.io) build | Instantiated through a factory (`Baked::factory`), never read |
| Views, layouts, components | Compiled by `ViewCompiler` in the baker, then by the [MatchBox](https://matchbox.boxlang.io) build | Included by path, never read |
| The `bxtui` module | Compiled by the [MatchBox](https://matchbox.boxlang.io) build (`--module`) | Part of the binary |
| The names a folder scan finds | Written by the baker into `Baked.bx` | `manifest()`; `AppLoader` scans nothing |
| Theme files (`themes/*.json`) | Copied by the baker to a resources folder | Read at run time through `resourceRead`, `resourceExists` and `resourceList` |
| The keys and theme the user saves | Never | A real file on disk, written by `app.save()` as on the JVM |

Only JSON and small resources are read. A class is never read and a view is never read: a binary has no compiler to turn text into either.

## Build

The module's own build recipe is one script, `bin/build-native.sh`. Run it from the root of the repository:

```bash
MATCHBOX=/path/to/matchbox bin/build-native.sh examples.bxtop      # writes build/native/bxtop
build/native/bxtop
```

The script does three things, which you can run by hand:

```bash
# 1. MatchBox names a module after its folder, so copy the module to a folder named bxtui
mkdir -p /tmp/stage/bxtui && cp -R src/main/bx/. /tmp/stage/bxtui/

# 2. bake the app: compiled templates, theme resources and Baked.bx go to examples/bxtop/baked
matchbox --module /tmp/stage/bxtui bin/bxtui-bake.bxs examples.bxtop

# 3. build, with the module embedded and the baked resources packed
matchbox --target native --module /tmp/stage/bxtui --resources examples/bxtop/baked/resources \
         --output build/native/bxtop examples/bxtop/run-native.bxs
```

`bin/bxtui-bake.bxs` runs on BoxLang too (`boxlang bin/bxtui-bake.bxs examples.bxtop`) and writes the same files. Bake again after every change of a view, layout, component, theme, model or handler. The output folder, `baked/`, is generated and git-ignored.

### What the baker writes

```text
examples/bxtop/baked/
  views/main.bxm            the view after ViewCompiler: a plain template
  layouts/frame.bxm
  components/...
  resources/examples/bxtop/themes/night.json     theme files, under the dotted path of the app
  Baked.bx                  manifest() and factory( className )
```

`Baked.bx` is a class with two static functions. `manifest()` returns the class names, the template names and the include path of the baked folder. `factory( className )` is a `switch` of literal `new` calls, so the [MatchBox](https://matchbox.boxlang.io) build sees every class and compiles it in ([MatchBox](https://matchbox.boxlang.io) only creates classes it saw at build time).

### The entry script

The entry script of the binary starts the app with the manifest and the factory:

```boxlang
import examples.bxtop.Example;
import examples.bxtop.baked.Baked;

app = Example::make( { start : true, factory : Baked::factory, manifest : Baked::manifest() } );
app.run( "main" );
```

`examples/bxtop/run-native.bxs` is a complete one. Without a `manifest` option the App scans the folder as always.

## How the pieces fit

- `Baker` writes the build folder. It is the only class that reads the app folder for a build.
- `AppLoader` uses the manifest when there is one: it creates the classes the manifest names through the factory and scans no directory.
- `ViewRenderer` returns the path of the baked template and runs `include` on it. The path goes through the one path resolver of [MatchBox](https://matchbox.boxlang.io), so the binary finds the template packed under that key from any folder.
- `Assets` answers `exists`, `read`, `names` and `stamp` for the small files. It reads the app folder when that folder exists, and the resources of the binary otherwise. `ThemeFiles` and `Themes` use it, so no other class decides between a disk and the resources.
- `Resources` is the only class that calls the resource functions. It finds out once, by calling one, whether the runtime has them. It never asks for the name of the runtime. The JVM has no resource functions yet, so a baked app runs from resources on [MatchBox](https://matchbox.boxlang.io) only; on the JVM `Assets` falls back to the folder.

A binary started inside the source tree sees the app folder and reads the themes from disk, so a theme edit shows without a rebuild. The same binary run anywhere else reads the packed ones.

## Test it

`src/test/run.sh native` builds `examples/bxtop`, moves the app folder and the module away, and runs the binary from an empty folder in a pseudo-terminal (100 by 30, the fake data provider): it checks that the alternate screen is entered, a frame is drawn, `t` switches to the colors of the second theme (so the theme file was read from the resources), `q` exits with code 0, the terminal is given back, and nothing was written next to the program. It needs `MATCHBOX` and Python 3 on Linux or macOS.

The specs `BakerSpec`, `BakedAppSpec` and `AssetsSpec` run on BoxLang and bake the template app of `src/test/resources`, run it from a manifest with a fake for the resources, and compare every screen with the same golden files as the app run from its folder. `parity/baked.bxs` does the same on BoxLang and [MatchBox](https://matchbox.boxlang.io), and on [MatchBox](https://matchbox.boxlang.io) it also reads real resources.

## Platforms

| Platform | State |
| --- | --- |
| Linux | Built and run from an empty folder in a pseudo-terminal (the native smoke test) |
| macOS | The same steps and the same script; not run on a Mac yet |
| Windows | `bin/build-native.sh` needs a POSIX shell (Git Bash); the three commands above are plain `matchbox` calls. [MatchBox](https://matchbox.boxlang.io) writes `bxtop.exe`. Not run on Windows yet |

## Published binaries

`.github/workflows/native.yml` builds `examples/bxtop` on five runners (Linux x86_64 and arm64, macOS arm64 and x86_64, Windows x86_64) on every push to `development` and `main`, and uploads the files to S3:

```
https://downloads.ortussolutions.com/ortussolutions/boxlang-modules/bx-tui/bxtop/<version>/bxtop-<os>-<arch>[.exe]
https://downloads.ortussolutions.com/ortussolutions/boxlang-modules/bx-tui/bxtop/<version>/SHA256SUMS
```

`<version>` is the version of `gradle.properties`, with `-snapshot` on `development`. A push to `main` also writes the same files to `.../bxtop/latest/`. Until the first release on `main`, the download buttons of the [bxtop page](https://bxtui.boxlang.io/bxtop/) link to the `development` snapshot, `.../bxtop/1.0.0-snapshot/`. The Windows build step adds `.exe` when [MatchBox](https://matchbox.boxlang.io) leaves it out. The runners get [MatchBox](https://matchbox.boxlang.io) from its `snapshot` release (refreshed by every push to [MatchBox](https://matchbox.boxlang.io) `develop`), because the resource functions and packed templates are not in a [MatchBox](https://matchbox.boxlang.io) release yet; switch to the release asset after the next [MatchBox](https://matchbox.boxlang.io) release. Linux and macOS runs also start the binary once in a pseudo-terminal.

`.github/workflows/pr.yml` is the pull request check: a pull request that changes `src/main`, `examples/bxtop`, `bin`, the pseudo-terminal test or the workflow builds the Linux x86_64 binary and starts it in a pseudo-terminal. It builds one platform and publishes nothing.

## Limits

- The baked templates are included by their path under the working folder, such as `/examples/bxtop/baked/views/main.bxm`. `/` is the working folder in a program run from source and in a [MatchBox](https://matchbox.boxlang.io) build, and the build keys the templates it packs by that path, so the binary finds them from any folder. Bake and build from the same folder (`bin/build-native.sh` does, from the root of the repository). A build folder outside the working folder has no such path: give the baker `--include`.
- `run-native.bxs` runs from source from the same folder, the root of the repository, with the same paths.
- The [MatchBox](https://matchbox.boxlang.io) build also packs the raw `views/*.bxm` of the app (it packs every template under the entry script's folder). They are not used.
- A template the program writes while it runs cannot be compiled: the runner has no compiler. That is why the baker exists.
- Hot reload of views and `debug` mode work only from source. A binary has no files to watch for views.
- [MatchBox](https://matchbox.boxlang.io) with the resource functions and packed templates is needed: matchbox#315 and #316, in [MatchBox](https://matchbox.boxlang.io) `develop`.
