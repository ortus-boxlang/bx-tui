# Spike report: packaging a bx-tui app for the JVM

Status: spike, not for merge until the user decides. Nothing here changes the module.

Base: `origin/development` at a5951f2 (has the `bxtui` CLI). Machine: Linux x86_64, 4 cores, BoxLang 1.19.0+67 (the module asks for 1.20.0, see risks), OpenJDK 21.0.13.1 (Ubuntu), no real terminal, no macOS, no Windows, no Docker run.

Everything below was observed unless the table at the end says otherwise. "Pty" means a pseudo terminal made by `pty-drive.py` (Python `pty.fork`, 80x24, TERM=xterm-256color). It proves the real terminal engine enters the alternate screen, draws the frames and quits on `q` with exit code 0. It is not a person at a real terminal: keys that change app state (arrows, `+`) were sent but the count did not visibly change in the captured output, so key effects on app state are unproven.

## What was done

1. Made a worktree and assembled the module folder the way `./gradlew shadowJar` does (`assemble-module.sh`: the Java jar is reused from an older build because `git diff 0a604fd a5951f2 -- src/main/java` is empty, the `.bx` files are copied with the version token replaced).
2. Scaffolded the sample app with the CLI: `BOXLANG_HOME=<home with modules/bxtui> boxlang module:bxtui new sampleapp --template=counter --name=sampleapp`.
3. Spike A, B, C as below. Scripts and the sample app are in this folder.

Files:

| File | Purpose |
|---|---|
| `sampleapp/` | App made by `bxtui new` (counter template), plus a `.bvmrc` |
| `assemble-module.sh` | Builds the bx-tui module folder without Gradle |
| `make-module.sh` | Spike A: turns the app into an app module (what `--target=module` would write) |
| `install-local.sh` | Spike A: emulates `bx-module install` from a local zip with the installer's own functions |
| `run-module.bxs` | Spike A: runs the same app module under [MatchBox](https://matchbox.boxlang.io) (RUST) |
| `PackageApp.bx` | Spike B: the packager (`boxlang PackageApp.bx ...`) |
| `make-deb.sh` | Spike B: wraps the Linux folder into a `.deb` |
| `jar/` | Spike C: `Main.java`, `run.bxs`, `build-jar.sh` |
| `pty-drive.py` | Runs a command in a pseudo terminal, sends keys, reports |

## Spike A: the app as a BoxLang module

Verdict: works on the JVM. Works under MatchBox (RUST) with a caveat. The installer path is partly emulated, so it is unproven end to end.

### Layout (made by `make-module.sh sampleapp <out> sampleapp`)

```
sampleapp/                 <- the module folder, installed as modules/sampleapp
  ModuleConfig.bx          this.mapping = "sampleapp", this.dependencies = [ "bxtui" ], main( args )
  Launcher.bx              run( args ): builds bxtui App( "bxModules.sampleapp.app" ) and runs it
  box.json                 slug, boxlang.moduleName, boxlang.executable, dependencies { "bx-tui": "*" }
  app/                     the app folders from `bxtui new` (config, models, handlers, views ...)
```

`ModuleConfig.main()` is one line: `new bxModules.sampleapp.Launcher().run( arguments.args )`. The logic is in `Launcher.bx` because MatchBox (RUST) has no `module:<name>` verb and cannot call `main()` of a `ModuleConfig` (see the MatchBox result).

### Mechanics learned from bx-sites and the installer (`/usr/local/bin/bx-module`, v1.41.0)

- `box.json` keys that matter: `slug` (the installed folder name, lower cased), `boxlang.moduleName` (the name `boxlang module:<name>` looks up; it must equal `this.mapping`), `boxlang.executable` (the command name; `boxlang.executables` is a plural form that writes each value as the script body), `dependencies` (installed as nested modules, see below), `type: boxlang-modules`, `location` (download URL). `boxlang.completions` copies a bash completion script. bx-sites: slug `bx-sites`, moduleName `bxsites`, executable `bxSites`. bx-agents: moduleName `bxagents`, executable `bxAgents`.
- The installer only reads ForgeBox (`https://forgebox.io/api/v1/entry/<slug>/...`). It downloads the zip, unzips to `$BOXLANG_HOME/modules/<slug>`, and writes `$BOXLANG_HOME/bin/<executable>`. That launcher is `module:<moduleName> "$@"` run through the boxlang binary, with `BOXLANG_PROCESS_PATH` resolved first (see `~/.boxlang/bin/bxSites`). `$BOXLANG_HOME/bin` must be on `PATH`.
- Dependencies in `box.json` are installed nested, inside `modules/<slug>/modules/<dep>`, not as siblings. So the app module carries its own copy of bx-tui.
- `main( args )` receives only the words after the module name. `--help`, `-h` and `--version` reach the module on 1.18 and later.

### Results

| Check | Result |
|---|---|
| `boxlang module:sampleapp --version` | prints `sampleapp v0.1.0` |
| `BXTUI_ENGINE=memory boxlang module:sampleapp` | prints the counter screen (Count, Goal, History, key bar) in 2.2 s |
| Same through a pty (real terminal engine) | alternate screen entered, frames drawn, `q` exits 0 |
| Installed layout: module in `modules/sampleapp`, bx-tui nested in `modules/sampleapp/modules/bx-tui`, launcher `bin/sampleapp` made by the installer's own `create_module_launcher` | `sampleapp --version` and `sampleapp` render. `bx-tui` here is the real ForgeBox snapshot, downloaded with `bx-module install bx-tui` into a scratch home |
| MatchBox (RUST) snapshot `1.0.0-snapshot+331` (commit d5c75a5, 54 MB, already on this disk at `/tmp/mbsnap/matchbox`, nothing downloaded, not deleted): `matchbox --module mods/bxtui --module mods/sampleapp run-module.bxs` | renders in memory mode (2.0 s), and through a pty enters the alternate screen and exits 0 on `q` |

MatchBox (RUST) caveats, learned from failures:

- `--module` names a module after its folder (the readme says so). The folders had to be called `bxtui` and `sampleapp`.
- `new bxModules.sampleapp.ModuleConfig().main( [] )` fails with `Class not found: bxModules.sampleapp.ModuleConfig`. `new bxModules.sampleapp.Launcher().run( [] )` works. So the module needs a plain class that holds the entry logic. `bxtui build` already needs `--module` plus a native entry script (`run-native.bxs`), so this fits.
- No `module:<name>` verb and no executable generation exist in MatchBox (RUST) as far as this run shows (`matchbox --help` lists none).

What was not proven: a real `bx-module install sampleapp` (nothing is published on ForgeBox; the install was emulated from a local zip), and what happens when a user also has a global bx-tui next to the nested one (two `bxModules.bxtui` mappings, untested).

### What `bxtui new --target=module` would need to emit

1. `ModuleConfig.bx` with `this.mapping = <name>` (lower case, letters and digits), `this.dependencies = [ "bxtui" ]`, `configure()` and a `main( args )` that calls the launcher.
2. `Launcher.bx` with `run( args )`: `--version`, then `new bxModules.bxtui.mvc.App( "bxModules.<name>.app", { engine : ... } )` and `run( "main" )`. Same file runs under MatchBox (RUST).
3. `box.json` with `type: boxlang-modules`, `slug`, `location`, `boxlang.moduleName`, `boxlang.executable`, `boxlang.minimumVersion`, `dependencies: { "bx-tui": "*" }`.
4. Keep `run.bxs` and `tests/` so `bxtui run` and `bxtui test` keep working. Whether `bxtui run` accepts the module-shaped folder was not tested.
5. A `bxtui build --target=module` that zips the module folder for ForgeBox or the Ortus downloads site.

## Spike B: folder and archive with a small JRE

Verdict: works for linux-x86_64 (built, run, archived, packaged as .deb). Windows x86_64 and aarch64 were built and their layout checked, not run. Other targets resolve, but were not built.

### The script

`PackageApp.bx`, run with `boxlang` (no semicolons, DocBox comments). Options: `--app`, `--os`, `--arch`, `--target=all`, `--local`, `--jar`, `--module-dir`, `--out`, `--cache`, `--zip`, `--keep-folder`, `--keep-downloads`, `--dry-run`.

```
# one target, local BoxLang jar (the jar that runs the script), local module build
boxlang PackageApp.bx --app=sampleapp --os=linux --arch=x86_64 --local --module-dir=<module folder> --out=<dir>
# CI style: version from sampleapp/.bvmrc, bx-tui from ForgeBox, every target
boxlang PackageApp.bx --app=sampleapp --target=all
# nothing downloaded: resolve everything with HEAD requests
boxlang PackageApp.bx --app=sampleapp --target=all --dry-run
```

`.bvmrc` format (one line, read and trimmed): `1.19.0`, or `latest`, or `snapshot`. The jar URL is `https://downloads.ortussolutions.com/ortussolutions/boxlang/<v>/boxlang-<v>.jar` for a version and `.../boxlang/boxlang-<latest|snapshot>.jar` for the two words. The core jar is used, not the MiniServer zip from `boxlang-runtimes/` that `Package.bx` in the Electron starter downloads (that zip holds a web server).

Layout of `dist/<app>-<version>-<os>-<arch>/`:

```
bin/<app>            sh launcher (follows symlinks, so /usr/local/bin/<app> can link to it)
<app>.cmd            Windows launcher
lib/boxlang.jar
jre/                 Liberica JDK Lite 21
home/modules/bxtui   the module
app/                 the app folder
VERSION
```

Archives: `.tar.gz` for Linux and macOS (system `tar`, keeps the executable bit), `.zip` for Windows, plus `.zip` on Linux and macOS with `--zip` (the `zip` program when present, else the zip component). `--zip` on Linux and macOS was not run.

### Bugs found in the reference scripts

- `PackageJRE.bx` takes `releases[ 1 ]` of the Liberica answer. The list has no order: for linux x86_64 the first entry is `21.0.1+12`, an old release. The newest is `21.0.13.1+5`. `PackageApp.bx` sorts on `featureVersion`, `interimVersion`, `updateVersion`, `patchVersion`, `buildVersion` and takes the largest, then checks the `sha1` from the API.
- The Liberica `downloadUrl` is on `github.com/bell-sw/Liberica/releases/download/...`, which redirects to `release-assets.githubusercontent.com`. Not `download.bell-sw.com`.

### Findings that changed the design

1. The app finds its folders from the working directory: `new App( "app" )` runs `expandPath( "/app" )`. First run of the packaged folder from `dist/<x>/` failed with `No template [main] in .../app/views` because `app/` was the project folder. The launcher now does `cd "$ROOT/app"` and keeps the caller's folder in `APP_CALLER_DIR`. Better fix for the scaffold: `run.bxs` should build the app from its own location with `new bxModules.bxtui.cli.AppHost().make( getDirectoryFromPath( getCurrentTemplatePath() ), ... )`, as spike C does.
2. BoxLang writes its home on first run (`config/`, `global/`, `maven.md`, `pom.xml`, `logs/`, 5 MB). A read-only install folder with `BOXLANG_HOME=$ROOT/home` failed for a non-root user: `Could not read runtime home seed file ... AccessDeniedException .../home/config`. The launcher now sets `BOXLANG_HOME` to `${XDG_DATA_HOME:-$HOME/.local/share}/<app>/home` and symlinks the bundled module into it. Verified as user `nobody` on a read-only folder. The `.cmd` does the same with `%LOCALAPPDATA%` and `mklink /J` (a junction, no admin right needed): written, not run.
3. Dependencies of the JRE: the Lite JRE has no `jmods`, so `jlink` against it is not possible (see below).

### Results (linux-x86_64, the one that was run)

| Item | Value |
|---|---|
| Liberica Lite 21.0.13.1+5 archive | 78,380,717 bytes (74.7 MB) |
| `jre/` | 101 MB, 69 modules, no CDS archive (`classes.jsa` absent) |
| `lib/boxlang.jar` | 8.4 MB (the 1.19.0 core jar) |
| `home/modules/bxtui` | 4.3 MB |
| `app/` | about 100 KB |
| Folder | 112.6 MB |
| `.tar.gz` | 84.5 MB (88,626,916 bytes) |
| Build time with downloads (JRE only; boxlang jar and module local) | 9.0 to 11 s |
| Extract the `.tar.gz` elsewhere, run `bin/<app>` | works, executable bits survive |
| `bin/<app> --version` | prints `VERSION` (answered by the launcher, before Java starts) |
| Run on the bundled JRE, memory engine, first run | 6.2 s (creates the home) |
| Run, later runs | 2.4 to 2.5 s. The same app on the system JDK (which has CDS): 2.6 s |
| Pty run of `bin/<app>` | alternate screen, frames, `q` exits 0 |
| `.deb` (`make-deb.sh`, `/opt/<app>` plus `/usr/bin/<app>` symlink, gzip) | 88.6 MB. `dpkg -i`, ran through `/usr/bin/<app>` (launcher resolves the symlink), pty works, `dpkg -r` ok. Removal leaves `/opt/<app>/home` because the first (root) run wrote there, which the new launcher no longer does |

Other targets (built, not run):

| Target | Built | Folder | Archive |
|---|---|---|---|
| windows-x86_64 | yes, with `.bvmrc` 1.19.0, boxlang jar and bx-tui from the real download URLs (3 downloads, 11 s) | 107.7 MB | zip 84.3 MB (814 files) |
| windows-aarch64 | yes, local jar | 104 MB | zip 82.1 MB |
| linux-aarch64, macos-x86_64, macos-aarch64 | no (disk and time). `--dry-run` resolves them: HEAD 200 on every JRE URL and the jar URL | sizes from the API: 73 to 75 MB archive | |

HEAD results (`--target=all --dry-run`, from this network): Liberica 21.0.13.1+5 linux amd64 78.4 MB, linux aarch64 77.8 MB, macOS amd64 76.8 MB, macOS aarch64 75.9 MB, Windows amd64 78.0 MB, Windows aarch64 75.6 MB; `boxlang-1.19.0.jar` 8,444,957 bytes. A ranged read of the macOS aarch64 archive shows the top folder is `jdk-21.0.13.1-lite.jdk/` with `bin/`, `lib/` and so on directly inside (no `Contents/Home`). The script handles both layouts, the `Contents/Home` branch was never exercised.

No host was blocked. Reachable: `api.bell-sw.com`, `github.com` (and its redirect to `release-assets.githubusercontent.com`), `downloads.ortussolutions.com`, `forgebox.io`, `matchbox.boxlang.io`. CI needs these allowed. `download.bell-sw.com` answers 301 and is not used. A directory URL such as `.../boxlang-runtimes/` answers 404; only file URLs resolve.

### jlink trim (cheap, done once)

`jdeps` on the BoxLang jar and the module jar gave `java.base, java.compiler, java.desktop, java.management, java.net.http, java.scripting, java.sql.rowset, jdk.jdi, jdk.jfr`. I added `java.logging, java.sql, java.xml, java.naming, java.prefs, jdk.unsupported, jdk.crypto.ec, jdk.zipfs, jdk.httpserver, jdk.charsets, jdk.localedata` and ran `jlink --strip-debug --no-header-files --no-man-pages --compress=zip-6` against the Ubuntu JDK's `jmods`.

| | Folder | tar.gz |
|---|---|---|
| Liberica Lite `jre/` | 101 MB | about 77 MB (archive as downloaded: 78.4 MB) |
| jlink runtime | 70 MB | 50.4 MB |

The sample app rendered on the jlink runtime. Caveats: it is the Ubuntu build, not Liberica; per target it needs a full JDK with `jmods` (about 190 MB download each, not measured), because Lite ships none. The saving is about 30 MB per archive. Verdict: works, and worth it only if size matters more than build simplicity.

### Electron Forge versus a terminal app

From `forge.config.cjs` of the starter (read from raw.githubusercontent.com):

| OS | What Forge makes | Notes in the file |
|---|---|---|
| all | `maker-zip` | fallback, also used for auto update |
| macOS | `maker-dmg` (ULFO), `maker-pkg` only when `MAC_SIGNING_IDENTITY` is set | CI builds are unsigned, so a `mac-open.sh` helper is put in the zip for Gatekeeper |
| Windows | `maker-squirrel` (Setup.exe, no admin) | `win-unblock.ps1` for SmartScreen on unsigned builds |
| Linux | `maker-deb`, `maker-rpm`, `maker-flatpak` | the file says there is no official AppImage maker; flatpak skipped in Docker |

Those are GUI installers: an app bundle, icons, a start menu entry. A TUI app needs a terminal, so the smallest equivalent is what this spike builds: one folder with its own JRE, a command launcher, and an archive. Installers only add "put it on the PATH".

Proposal per OS (status is what this spike proved):

| OS | Format | What it is | Status |
|---|---|---|---|
| Linux | tar.gz | unpack anywhere, `ln -s .../bin/<app> /usr/local/bin` | verified (built, extracted, ran) |
| Linux | deb | `/opt/<app>` and a `/usr/bin` link | verified (`dpkg -i`, ran, `dpkg -r`) |
| Linux | rpm | same layout with `rpmbuild` | plausible (`rpmbuild` not installed here) |
| Linux | AppImage | needs `appimagetool`; a terminal app inside it only works when started from a terminal | unknown |
| Linux | Arch package | a `PKGBUILD` that unpacks the tar.gz into `/opt` | plausible (`makepkg` not run) |
| macOS | tar.gz | same folder with the macOS JRE | plausible (JRE URL resolves, never run on macOS) |
| macOS | pkg with `/usr/local/bin` link | `pkgbuild` runs on macOS only; an unsigned pkg is blocked by Gatekeeper | unknown |
| macOS | Homebrew formula | formula downloads the tar.gz and links `bin/<app>` | plausible (not tried) |
| Windows | zip | unzip, run `<app>.cmd` | plausible (zip built and listed, `.cmd` text checked, never run on Windows) |
| Windows | msi | needs WiX on Windows | unknown |

macOS and Windows also need signing and notarization for a clean first run; not evaluated.

## Spike C: a single jar

Verdict: `java -jar <app>.jar` works only as a self extracting jar (works with caveats). BoxLang cannot load the module or `.bx` and `.bxm` files from inside a jar. The fallback is spike B, which this does not replace.

### What was built

`jar/build-jar.sh <boxlang.jar> <module> <app> <out.jar>` (plain `unzip` plus `javac` plus `jar`; Gradle `shadowJar` was not used: this repo's `shadowJar` builds the module jar and BoxLang is `compileOnly` there, so an app jar would need a second Gradle project). The jar holds all BoxLang classes, `Main.class`, and a `bundle/` folder with `home/modules/bxtui` (the whole module including its shaded JLine and TamboUI jar) and `app/`. The manifest `Main-Class` is `Main`. `Main` extracts `bundle/` once to `${XDG_CACHE_HOME:-~/.cache}/bxtui-spike-jar/<size>-<mtime>/`, then calls `BoxRunner.main( "--bx-home", <cache>/home, <cache>/app/run.bxs, args... )`. `jar/run.bxs` builds the app from its own folder with `AppHost`, not from the working directory.

### Results

| Check | Result |
|---|---|
| Jar size | 11.1 MB (BoxLang 8.4 MB plus the bundle) |
| `java -jar app.jar`, memory engine, first run (extract 9.6 MB) | renders, 5.7 s |
| Later runs | 2.3 s |
| Pty run | alternate screen, frames, `q` exits 0 |
| With the bundled Liberica Lite JRE from spike B (`jre/bin/java -jar app.jar`) | renders, pty ok |
| JLine native library | `libjlinenative.so` is extracted to `/tmp` by JLine at run time (seen in `/tmp`); the bundled `.so` files exist for Linux, macOS, Windows, FreeBSD inside the module jar. Linux only was run |

Negative experiments (what does not work):

- N1: module and classes only in the jar, script on disk, `java -cp app.jar ortus.boxlang.runtime.BoxRunner --bx-home <empty dir> neg.bxs` fails: `The requested class [bxModules.bxtui.mvc.App] has not been located in any class resolver`. The module is not found from the classpath.
- N2: `--bx-home jar:file:.../app.jar!/bundle/home` fails: `bxModules.bxtui.cli.AppHost` not located. A jar URL is not a module home.
- The Java side works from the classpath (the module's Java classes are ordinary classes). It is the BoxLang source side (`.bx`, `.bxm`, `.bxs`, module discovery, mappings and `expandPath`) that needs real folders.

Costs of the self extracting jar: needs a writable cache folder, first run is slower, a new jar means a new cache folder (old ones are not cleaned), the cache copy is the code that runs, so a modified cache is not detected.

Not tried: precompiled BoxLang classes in the jar (so the `.bx` source would not be needed), a custom classloader, or MatchBox (RUST) `--build-module` bundles. They are the only ways I can name to get a true no-extract jar; none is evidence.

## Verified and unverified

| Claim | Status | Evidence |
|---|---|---|
| `boxlang module:<name>` runs the app module on the JVM | verified | memory engine and pty |
| The installer creates `bin/<executable>` from `box.json` and nests dependencies | verified by reading the script and running its launcher function | emulated install |
| `bx-module install <app>` end to end from ForgeBox | unverified | nothing published |
| Same module layout loads under MatchBox (RUST) with `--module` | verified for a script that calls a `Launcher` class | snapshot 1.0.0-snapshot+331, memory and pty |
| `ModuleConfig.main()` callable under MatchBox (RUST) | failed | class not found |
| Packaged Linux x86_64 folder runs with its bundled JRE | verified | run from the extracted tar.gz and from the `.deb` |
| Runs when the install folder is read only, as a normal user | verified | user `nobody`, read-only folder |
| Folder, tar.gz and zip sizes | measured | table above |
| Windows build runs | unverified | no Windows host; launcher text and layout only |
| macOS and Linux aarch64 builds | unverified | resolved with HEAD, never built |
| `Contents/Home` branch for macOS | unverified | the lite archive has no such folder |
| `--zip` on Linux and macOS | unverified | not run (Windows zip used the same code) |
| JLine on Windows and macOS terminals | unverified | native libs are present in the jar, never loaded |
| Real terminal behavior, key input effect on the app | unverified | pty only; keys sent, state change not seen in the capture |
| Single jar loads modules and `.bx` from inside the jar | failed | N1, N2 |
| Single jar works by self extraction, also on the bundled JRE | verified | memory and pty |
| deb | verified | installed and removed |
| rpm, AppImage, pacman, pkg, brew, msi | unverified or plausible | see the table |

## Risks

- The module says `minimumBoxLangVersion 1.20.0`, but 1.19.0 ran it. Either the check is not enforced or the settings key is not the check. A BoxLang 1.20.0 snapshot jar and 1.20.0 release URL both resolve (HEAD 200); I ran only 1.19.0.
- The ForgeBox bx-tui snapshot is old (no `cli/`, no executable): an app that depends on `bx-tui: "*"` today gets that one. Publishing a current bx-tui comes before anything else.
- An app depends on the working directory today (`new App( "app" )`). Scaffold `run.bxs` should use `AppHost` (spike B finding 1).
- BoxLang writes its home; every launcher must point `BOXLANG_HOME` at a writable folder (spike B finding 2).
- Nested bx-tui inside each app module and a global bx-tui can clash (untested).
- Download hosts: GitHub releases are the real source of the JRE. Rate limits and outages in CI are not handled (no retry, no checksum for the jar).
- Windows: console input and ANSI depend on the terminal host and on JLine providers; nothing was run.
- Unsigned downloads on macOS and Windows are blocked or warned; installers need signing.
- The Lite JRE has no CDS archive; warm start measured the same as the system JDK, but this is one machine.
- Size: 85 MB per archive, 80% of it the JRE.

## Recommendation and order

1. Publish a current bx-tui (with the CLI and `boxlang.executable`) to ForgeBox, and make the scaffold's `run.bxs` independent of the working directory (`AppHost`). Both unblock everything else.
2. Build the folder plus archive packager (spike B) into `bxtui build --target=jvm`: it is the only option that works on every OS without a JDK, and it was proven on Linux. Ship tar.gz and zip first; add the deb for Linux (a 30 line script, verified). Take the `APP_CALLER_DIR`, writable home and sha1 check from `PackageApp.bx`.
3. Add `bxtui new --target=module` and `bxtui build --target=module` (spike A) for users who already have BoxLang: smallest download, one command, but needs an installed BoxLang and, today, a published app on ForgeBox. Add a `Launcher` class so [MatchBox](https://matchbox.boxlang.io) (RUST) can run it too.
4. Add macOS and Windows CI jobs that run the packager on real runners and run `<app> --version` and the memory engine, to turn the unverified rows into verified ones. Then consider rpm, Homebrew and an MSI.
5. Do not build the single jar as a product. If a one file download is wanted, the self extracting jar works today (11 MB, needs a JVM); a true no-extract jar needs BoxLang support that was not found.
6. jlink trimming only if the 85 MB archive is a problem.

## Disk and cleanup

Free space was 650 MB at the start and never went below 331 MB. The JRE archives, built folders, `.deb`, caches, the assembled module, scratch BOXLANG homes and the scratch `bx-tui` install were deleted. The MatchBox binary at `/tmp/mbsnap/matchbox` was already there and was left alone. `dpkg -i` and `dpkg -r` touched this container's package database once (`sampleapp`, removed again).
