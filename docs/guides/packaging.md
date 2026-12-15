---
title: Packaging an app
order: 19
summary: The two targets of bxtui new and bxtui build: a native binary made by MatchBox (RUST), and a BoxLang module for ForgeBox. The commands, the layout of each and what works where.
---

# Packaging an app

A bx-tui app ships in one of two ways. You choose when you make it, with `--target`, and the app folders (`config/`, `models/`, `handlers/`, `views/`) are the same in both.

| | `--target=native` (the default) | `--target=module` |
|---|---|---|
| What you ship | One executable, `build/<name>` | One zip, `build/<slug>-<version>.zip` |
| Needs on the other machine | Nothing: no BoxLang, no module, no app folder | BoxLang with the `bx-tui` module (installed for you as a dependency) |
| Built with | [MatchBox](https://matchbox.boxlang.io) (RUST) | This module alone, no other program |
| Started by | `build/<name>`, or `bxtui run` from source | `<name>` (a command made by `bx-module install`), or `boxlang module:<name>` |
| The entry is | `Launcher.bx` | `Launcher.bx`, called by `ModuleConfig.main( args )` |
| Runs on | [MatchBox](https://matchbox.boxlang.io) (RUST) and the JVM | The JVM, and [MatchBox](https://matchbox.boxlang.io) (RUST) from source (see below) |

A module is the way Ortus projects ship command line tools today (`bx-sites` and `bx-agents` are modules). A native binary is for people who have no BoxLang at all.

`Launcher.bx` is the one class that holds the entry of the app in both targets. It has an instance method `main( args )` that makes the app, runs the `main` view and, without a terminal, prints one frame of the memory engine.

## The native binary

```bash
bxtui new habits --template=counter     # the same as --target=native
cd habits
bxtui run                               # Launcher.bx on the JVM
bxtui build                             # build/habits, a native binary
```

```text
habits/
├── Application.bx     the settings of the application
├── Launcher.bx        class { function main( args ) }, the entry of the binary
├── .bvmrc             the MatchBox version that builds it
├── config/ models/ handlers/ views/ ...
├── tests/
└── box.json
```

`bxtui build` needs [MatchBox](https://matchbox.boxlang.io) (RUST): the version the `.bvmrc` asks for (see below), or the `matchbox` on the PATH when the project has no `.bvmrc`. [Native binaries](native-binaries.md) explains what is baked into the binary and what is read at run time.

### Pin the version with a `.bvmrc`

A native build needs a [MatchBox](https://matchbox.boxlang.io) (RUST) that has the features the build uses, so the project says which one in a one line file in its root, like `.nvmrc` does for Node:

```text
snapshot
```

| The line | Means |
|---|---|
| `1.0.0` | Exactly that release. `1.0.0-snapshot` is the development build of a version |
| `latest` | The newest stable release |
| `snapshot` | The newest development build |

Blank lines and lines that start with `#` are ignored, and a leading `v` on a version is ignored. A file with two lines, or a line that is none of the above, stops `bxtui build` with a sentence that says what to write.

`bxtui new` writes `snapshot` for a native project, because the native build needs a [MatchBox](https://matchbox.boxlang.io) that takes a class as its entry and packs resources, and the stable release (0.13) does not have those yet. When MatchBox 1.0.0 is published, pin `1.0.0` instead. A module project has no `.bvmrc`: BoxLang builds it, and the version it needs is the `boxlang.minimumVersion` in its `box.json`.

What `bxtui build` does with it:

1. It turns `latest` and `snapshot` into a version: `snapshot` reads `version-snapshot.properties`, and `latest` reads `version-latest.properties` ([MatchBox](https://matchbox.boxlang.io) has not published that file for a stable release yet, so `latest` falls back to `latest/version.json`). Both are on `https://downloads.ortussolutions.com/ortussolutions/matchbox/`. A version you write is used as it is. This is the only network call when the version is already on the machine.
2. If the `matchbox` on the PATH answers `matchbox --version` with that version, it builds with it. For `snapshot` that means the exact build number, so the newest snapshot is fetched when yours is older.
3. Else it uses the copy kept in `~/.bxtui/matchbox/<version>/` (set `BXTUI_HOME` to keep it elsewhere).
4. Else it downloads `matchbox-<os>-<arch>` for this machine from the folder of that version, checks it against the `SHA256SUMS` of the same folder, makes it executable and keeps it there. A download that does not match its checksum is deleted and never run.

A version that [MatchBox](https://matchbox.boxlang.io) has not published, or no network, stops the build with exit code 2 and says which address answered what. `bxtui doctor` reports the pin of the folder you run it in, and which `matchbox` is on the PATH.

## Build for another operating system or processor

A native binary is made from the runner of one platform, so `bxtui build` makes the binary of the machine it runs on. Two flags pick another platform, or several:

```bash
bxtui build --os=windows                       # build/habits-windows-x86_64.exe
bxtui build --os=all --arch=all --output=dist  # every platform, one file each in dist/
bxtui build --os=all --arch=all --dry-run      # what would be built, and with which MatchBox
```

| `--os` | `--arch` | The file | Rust target (what `matchbox --target` takes) |
|---|---|---|---|
| `linux` | `x86_64` | `habits-linux-x86_64` | `x86_64-unknown-linux-gnu` |
| `linux` | `aarch64` | `habits-linux-aarch64` | `aarch64-unknown-linux-gnu` |
| `macos` | `x86_64` | `habits-macos-x86_64` | `x86_64-apple-darwin` |
| `macos` | `aarch64` | `habits-macos-aarch64` | `aarch64-apple-darwin` |
| `windows` | `x86_64` | `habits-windows-x86_64.exe` | `x86_64-pc-windows-msvc` |

These are the five platforms [MatchBox](https://matchbox.boxlang.io) (RUST) builds its own command line for. A flag you leave out means this machine, so `--os=windows` on an x86_64 machine is windows x86_64, and `--os=windows` on an Apple Silicon Mac is the pair windows aarch64, which does not exist and is refused with the list of the pairs that do. `all` is every value: `--os=all` is every operating system for this machine's processor, `--arch=all` is every processor for this machine's operating system, and both together are all five pairs. `--os=all --arch=aarch64` skips the pairs that do not exist (there is no Windows runner for aarch64 yet).

**The file names.** One target without a flag keeps the old name, `build/habits`. A flag that picks the pair names the file `<project>-<os>-<arch>` (`.exe` for Windows) in `build/`. With more than one target, `--output` is a folder (default `build/`) that gets one file per pair, and a `--output` that is a file is refused. With one target, `--output` is the file.

**`--dry-run`** prints the app, the [MatchBox](https://matchbox.boxlang.io) that would be used (with `.bvmrc`: what it pins and where it would come from, and whether it would be downloaded), each target with its file and the `matchbox --target` it would run. It builds, downloads and signs nothing (with `--sign` it lists the signing steps, with every secret hidden), and it fails with the same exit code a build would when MatchBox or the signing tools are missing.

### What works today, honestly

`bxtui build` builds every pair with the one `matchbox` it has. The pair of this machine always works: it runs `matchbox --target native`. For another pair it runs `matchbox --target <Rust target>`, which the [MatchBox](https://matchbox.boxlang.io) command line accepts but does not document, and which works only for the platforms whose runner that `matchbox` carries. Measured with the Linux x86_64 snapshot (`1.0.0-snapshot+355`) on a Linux x86_64 machine:

| Built on Linux x86_64 | Result |
|---|---|
| linux x86_64 | Built, and run: it starts and draws the app |
| macos x86_64, macos aarch64 | Built (the files are valid Mach-O files). Not run: there is no Mac here |
| linux aarch64, windows x86_64 | Refused by `matchbox`: "runner stub for target ... is not embedded" |

When `matchbox` refuses a pair, `bxtui` names the pair and the Rust target, still builds the others, exits with 1 and points at the next section. It never writes a file for a pair that `matchbox` did not write. The one way that works for all five on every `matchbox` is a build on a machine of each platform, which is what the recipe does. The features that [MatchBox](https://matchbox.boxlang.io) would need for one machine to build all five are written down in [Cross target native builds](../design/cross-target-native-builds.md).

### Build every platform in CI

One job on a machine of each platform builds that platform with `--target native`, which always works. Put this in `.github/workflows/binaries.yml` of your app (it is a recipe: it has not been run on GitHub from here, only checked for YAML syntax):

```yaml
name: Binaries

on:
  push:
    tags: [ "v*" ]
  workflow_dispatch:

permissions:
  contents: read

jobs:
  build:
    name: ${{ matrix.os }} ${{ matrix.arch }}
    runs-on: ${{ matrix.runner }}
    strategy:
      fail-fast: false
      matrix:
        include:
          - { os: linux, arch: x86_64, runner: ubuntu-latest }
          - { os: linux, arch: aarch64, runner: ubuntu-24.04-arm }
          - { os: macos, arch: aarch64, runner: macos-latest }
          - { os: macos, arch: x86_64, runner: macos-15-intel }
          - { os: windows, arch: x86_64, runner: windows-latest }
    defaults:
      run:
        shell: bash
    steps:
      - uses: actions/checkout@v4

      - name: Set up BoxLang and bx-tui
        uses: ortus-boxlang/setup-boxlang@1.6.0
        with:
          modules: bx-tui

      # the version in .bvmrc is downloaded and checked by bxtui build
      - name: Build the binary of this platform
        run: boxlang module:bxtui build --os=${{ matrix.os }} --arch=${{ matrix.arch }}

      - uses: actions/upload-artifact@v4
        with:
          name: habits-${{ matrix.os }}-${{ matrix.arch }}
          path: build/habits-*
          if-no-files-found: error

  checksums:
    needs: build
    runs-on: ubuntu-latest
    steps:
      - uses: actions/download-artifact@v4
        with:
          path: dist
          merge-multiple: true
      - name: SHA256SUMS
        run: cd dist && sha256sum habits-* | tee SHA256SUMS
      - uses: actions/upload-artifact@v4
        with:
          name: release-files
          path: dist/*
```

The pair is named by `--os` and `--arch`, so the file is `build/habits-<os>-<arch>` (`.exe` on Windows). Change `habits` in the two `habits-` patterns to the name of your project folder.

## Sign the binaries

An unsigned binary runs, but the system warns about it when it came from the internet:

- **macOS.** A file downloaded with a browser carries a quarantine mark, and Gatekeeper refuses to open it unless it is signed with a Developer ID certificate and notarized by Apple ("cannot be opened because the developer cannot be verified"). A file you built yourself, or fetched with `curl`, is not marked and runs.
- **Windows.** SmartScreen shows "Windows protected your PC" for an unsigned `.exe` that came from the internet. The person can choose More info and Run anyway. A signature with a certificate makes the publisher known, and a new certificate may still warn until it has built a reputation.
- **Linux.** There is no system check to satisfy. Publish a `SHA256SUMS` next to the files, or sign them with your own tool (`cosign` or `gpg`).

`bxtui build --sign` carries out the signing for macOS and Windows binaries. **You bring your own certificate and identity: nothing is bundled and `bxtui` carries the process, not a key.** They are read from environment variables only, never from an argument (the shell would keep it in its history), and `bxtui` never writes one to a file or prints one: every message hides them as `***`.

| Variable | For | Meaning |
|---|---|---|
| `BXTUI_MACOS_SIGN_IDENTITY` | macOS | The signing identity: `Developer ID Application: Your Name (TEAMID)`, or the hash of the certificate in the keychain |
| `BXTUI_MACOS_NOTARY_PROFILE` | macOS | The keychain profile that `xcrun notarytool store-credentials` made. The best way to give `notarytool` its credentials |
| `BXTUI_MACOS_NOTARY_APPLE_ID`, `BXTUI_MACOS_NOTARY_TEAM_ID`, `BXTUI_MACOS_NOTARY_PASSWORD` | macOS | The other way: an Apple ID, its team and an app specific password. All three or none |
| `BXTUI_WINDOWS_CERT_FILE`, `BXTUI_WINDOWS_CERT_PASSWORD` | Windows | A `.pfx` file and its password (leave the password out when the file has none) |
| `BXTUI_WINDOWS_CERT_THUMBPRINT` | Windows | A certificate in the Windows certificate store, instead of the file (`signtool` only) |
| `BXTUI_TIMESTAMP_URL` | Windows | The timestamp server. Default `http://timestamp.digicert.com` |

What it runs, in this order, for each binary:

| Platform | Steps |
|---|---|
| macOS | `codesign --force --options runtime --timestamp --sign <identity> <binary>`, then `codesign --verify --strict --verbose=2 <binary>`. With notarization credentials: `ditto -c -k --keepParent <binary> <zip>` and `xcrun notarytool submit <zip> --wait`, which must answer `Accepted`. Then `spctl --assess --type execute --verbose <binary>`, printed for information |
| Windows | `signtool sign /fd SHA256 /td SHA256 /tr <timestamp> /f <file> /p <password> <binary>` (or `/sha1 <thumbprint>`), then `signtool verify /pa <binary>`. Where there is no `signtool` (not Windows): `osslsigncode sign -h sha256 -ts <timestamp> -pkcs12 <file> -pass <password> -in <binary> -out <binary>.signed`, put in place of the binary, then `osslsigncode verify` |
| Linux | Nothing is signed, and the message says so |

Three things to know:

- **A bare command line binary cannot be stapled.** Apple staples a notarization ticket into an app, a package or a disk image, not into a bare Mach-O file. So `bxtui` notarizes a zip of the binary and does not claim a staple: the ticket stays with Apple, and Gatekeeper asks for it online the first time the file is opened. If you need the check to work offline, ship the binary inside a package or a disk image.
- **`spctl` is for information.** It often answers "rejected (the code is valid but does not seem to be an app)" for a command line tool that is signed and notarized, so its answer is printed and does not decide.
- **Passwords reach the tools as arguments.** `notarytool`, `signtool` and `osslsigncode` take the password on the command line, so a process list on that machine can show it for the seconds the tool runs. Prefer the keychain profile for notarization, and run on a build machine that is yours (a CI job is).

**Where it can run.** macOS binaries are signed on macOS (`codesign` and `notarytool` exist only there). Windows binaries are signed on Windows with `signtool`, or on any system with `osslsigncode` and the certificate as a file. A machine that cannot sign what you asked for fails the command **before anything is built**, with exit code 2, says which tool, variable or platform is missing and points at the next section. It never skips a signature quietly, and a binary that fails to sign is deleted, so a file that looks signed and is not never reaches your `build/` folder.

**The program inside the binary.** A native binary finds its program by reading the end of its own file, and a signature changes the end of a file. After the step that signs, `bxtui` checks that the end of the file is still the marker of [MatchBox](https://matchbox.boxlang.io) (RUST), and when it is not it fails and deletes the binary, because a file that starts and has no program is the worst result. Whether a signed binary keeps working is not known: the signing tools were never run for this guide (there is no Mac or Windows machine with a certificate where it was written). If the check fails for you, the fix is in [MatchBox](https://matchbox.boxlang.io) and is written down in [Cross target native builds](../design/cross-target-native-builds.md).

The commands, their order, the redaction and the refusals are tested with fake programs on the PATH. `bxtui build --os=macos --arch=aarch64 --sign --dry-run` prints the steps it would run (with every secret hidden) and runs none of them.

### Sign in CI

Signing needs the platform of the binary, so signing happens in the same one job per platform as the build. Change the build job of the workflow above like this: add the three blocks around the build step, and keep the rest. The certificates are secrets of your repository (`MACOS_CERTIFICATE_P12` and `WINDOWS_CERTIFICATE_PFX` are the base64 of the files), and nothing is written to the log.

```yaml
      - name: Import the macOS certificate
        if: matrix.os == 'macos'
        uses: apple-actions/import-codesign-certs@v3
        with:
          p12-file-base64: ${{ secrets.MACOS_CERTIFICATE_P12 }}
          p12-password: ${{ secrets.MACOS_CERTIFICATE_PASSWORD }}

      - name: Save the Windows certificate
        if: matrix.os == 'windows'
        env:
          WINDOWS_CERTIFICATE_PFX: ${{ secrets.WINDOWS_CERTIFICATE_PFX }}
        run: echo "$WINDOWS_CERTIFICATE_PFX" | base64 --decode > "$RUNNER_TEMP/cert.pfx"

      - name: Build and sign the binary of this platform
        env:
          BXTUI_MACOS_SIGN_IDENTITY: ${{ secrets.MACOS_SIGN_IDENTITY }}
          BXTUI_MACOS_NOTARY_APPLE_ID: ${{ secrets.MACOS_NOTARY_APPLE_ID }}
          BXTUI_MACOS_NOTARY_TEAM_ID: ${{ secrets.MACOS_NOTARY_TEAM_ID }}
          BXTUI_MACOS_NOTARY_PASSWORD: ${{ secrets.MACOS_NOTARY_PASSWORD }}
          BXTUI_WINDOWS_CERT_FILE: ${{ runner.temp }}/cert.pfx
          BXTUI_WINDOWS_CERT_PASSWORD: ${{ secrets.WINDOWS_CERTIFICATE_PASSWORD }}
        run: boxlang module:bxtui build --os=${{ matrix.os }} --arch=${{ matrix.arch }} --sign

      - name: Remove the Windows certificate
        if: always() && matrix.os == 'windows'
        run: rm -f "$RUNNER_TEMP/cert.pfx"
```

`--sign` on the Linux jobs prints that Linux binaries are not signed and builds as usual, so the same step serves all five jobs. The three macOS notarization variables are all or none: leave them out to sign without notarizing, and the output then says the binary is not notarized.

## The module

```bash
bxtui new habits --template=counter --target=module
cd habits
bxtui run                               # boxlang module:habits, from this folder
bxtui build --target=module             # build/habits-0.1.0.zip
```

```text
habits/                   the module folder: the zip holds its files at the top level
├── ModuleConfig.bx       this.mapping = "habits", this.dependencies = [ "bxtui" ], main( args )
├── Launcher.bx           class { function main( args ) }, the same entry as the native one
├── box.json              type boxlang-modules, slug, version, the command, dependencies
├── config/ models/ handlers/ views/ ...
└── tests/
```

A module project has no `Application.bx`: `ModuleConfig.bx` is what BoxLang reads.

### The name of the module

The name of a module is its mapping: BoxLang makes the module reachable as `bxModules.<name>`, and `boxlang module:<name>` looks it up by that name. So it is made of lower case letters and digits and starts with a letter. `bxtui new` makes it from the name of the app and tells you: `My_Habits` becomes the module `myhabits` (and the slug `my-habits`). A name with no letters, a name that starts with a digit and `bxtui` (the module you depend on) are refused with a sentence that says why.

The classes of the app are reached through the mapping (`bxModules.habits.models.Counter`), so the `Launcher.bx` of a module gives `Launch` the root `bxModules.habits`. That is the only difference from the native `Launcher.bx`, which has no root and reaches its classes by relative names.

### What `box.json` says

| Key | Value |
|---|---|
| `type` | `boxlang-modules` |
| `slug` | The name of the package and of the zip, `habits` |
| `version` | `0.1.0`. Keep it equal to `this.version` in `ModuleConfig.bx`: the build checks it |
| `boxlang.moduleName` | The mapping, the same as `this.mapping` |
| `boxlang.executable` | The command that `bx-module install` makes, `habits` |
| `boxlang.minimumVersion` | `1.20.0`, the version `bx-tui` asks for |
| `dependencies` | `bx-tui`: installed next to the module, as a nested module |

`bxtui build --target=module` checks all of this before it writes anything, and lists every problem it finds.

### Build

`bxtui build --target=module` writes `build/<slug>-<version>.zip`. `--output=dist` writes it in another folder, and `--output=out/habits.zip` names the file. The files of the module are at the top level of the zip, as in every module zip, because the installer unzips it into `modules/<slug>`. The zip holds the module and its app, and leaves out `build/`, `testbox/`, `tests/` (add them with `--tests`), `tui.log` and every hidden file or folder. The same project gives the same zip, byte for byte.

### Run and install

`bxtui run` runs a module project the way a person runs the installed module: `boxlang module:habits`. It makes a temporary folder with a link named `habits` that points at your project, adds it to the module folders of the child process and starts it. Hot reload (`--debug`) sees the files you edit, and nothing is left behind. Where the system refuses a link, the project is copied instead.

Once the zip is published on ForgeBox (`box publish`), anyone installs it with:

```bash
bx-module install habits       # installs bx-tui as well, makes the habits command
habits
boxlang module:habits --version
```

`--version` and `-v` are answered by `ModuleConfig.main()`. Nothing is published yet, so this installation step was tried with the installer's own helper functions on a local zip, not with ForgeBox.

### The module on MatchBox (RUST)

`ModuleConfig.main()` cannot be called on [MatchBox](https://matchbox.boxlang.io) (RUST) today, and there is no `module:<name>` verb. The entry lives in the plain `Launcher` class for that reason: a script calls it. [MatchBox](https://matchbox.boxlang.io) names a module after its folder, so the two folders must be called `bxtui` and the mapping of your module:

```bash
# run.bxs holds one line: new bxModules.habits.Launcher().main( [] )
matchbox --module path/to/bxtui --module path/to/habits run.bxs
```

That runs the app from source. A native binary made from a module does not work yet: the views are compiled when the app starts, and a binary has no compiler. For a native binary use the native target, which bakes the views first.

## What works where

| Verb | native project | module project |
|---|---|---|
| `bxtui run` | `Launcher.bx` in a child BoxLang process | `boxlang module:<name>` with the folder registered as the module |
| `bxtui build` | a native binary | a zip |
| `test`, `lint`, `actions`, `add`, `record` | yes | yes: they read the app folders, which sit in the root in both |
| `bxtui new --repo`, `--forgebox` | yes | the downloaded app is used as it is, `--target` does not change it |

See the [command line guide](command-line.md) for every verb and the [reference](../reference/cli.md) for every option.
