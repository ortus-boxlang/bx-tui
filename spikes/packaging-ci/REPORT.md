# Spike D: installers of a bx-tui app with jpackage and Liberica JDK Lite 21 on CI

Spike report, not for merge until the user decides. Branch `spike/packaging-ci`, PR 59, workflow `.github/workflows/spike-jpackage.yml`.

Final run, every leg on the same commit (9181523): https://github.com/ortus-boxlang/bx-tui/actions/runs/49430063655

## Verdict per leg

| Leg | Runner | Verdict |
|---|---|---|
| linux-x64 | ubuntu-latest | Works: app-image, tar.gz, deb, rpm (run on Fedora), AppImage (also run on Arch Linux) |
| linux-arm64 | ubuntu-24.04-arm | Works: app-image, tar.gz, deb, rpm (run on Fedora), AppImage |
| macos-arm64 | macos-latest | Works, caveats: app-image/tar.gz, dmg, pkg, own pkg with `/usr/local/bin/demo`. Unsigned. Slow starts. |
| macos-x64 | macos-15-intel | Same as macos-arm64 |
| windows-x64 | windows-latest | Fails on the unchanged module: the app cannot start on any Windows (plain JDK too). Not a packaging problem. |
| windows-x64-jlinefix | windows-latest | Works with a one line experiment in `build.gradle` (do not relocate `org.jline.nativ`): zip, app-image, msi, exe |

"Works" means: the packaged result was installed or unpacked, then launched headless as a normal user (no terminal, `BXTUI_ENGINE=memory`), exit code 0, a frame containing `Goal` was printed, and `java.vendor=BellSoft` with `java.home` inside the package (so the bundled Liberica Lite ran, not the runner JDK). Each check starts as a fresh user (the per-user data folder is deleted first).

## What was built

The app is made in CI by the CLI of the module checked out in the PR: `bxtui new demo --template=counter --yes` (BoxLang runtime jar plus the module built by `./gradlew shadowJar`). The package holds:

- `demo-launcher.jar` (`DemoMain.java`, 40 lines) as main jar and the BoxLang runtime jar (1.20.0-snapshot, 8.6 MB) on the class path.
- `content/bxhome` (the module, 4.7 MB) and `content/demo-app` (the generated app plus `main.bxs`), added with `--app-content`.
- The runtime: Liberica JDK Lite 21.0.13.1 found through the BellSoft API (newest GA, sorted by version because the API does not return the newest first), unpacked 99 to 104 MB, passed as `--runtime-image`.

jpackage runs on a full Liberica JDK 21 from `actions/setup-java` (`distribution: liberica`).

## Findings that changed the design (all observed in CI)

1. Lite works as `--runtime-image`, on all five runners. Lite 21.0.13.1 even contains `jpackage` and `jlink` and lists the same 69 modules as the full Liberica JDK of setup-java. So here Lite is not smaller in module count; its size is about 100 MB unpacked, 76 to 78 MB as download. The runtime is the largest part of every installer.
2. jpackage `--arguments` are only defaults that any user argument replaces, and the BoxLang home can only be set by the `BOXLANG_HOME` environment or `--bx-home` (the `-Dboxlang.home` property did not load the module, run 49417665909). So the launcher main class is a small `DemoMain` that puts `--bx-home <home> <script>` before the user's arguments. A launcher that only passes `$APPDIR/...` as argument would lose the script as soon as the user types an argument.
3. BoxLang writes into its home at start (`version.properties`, class cache). Installed folders are read only for the user: `/Applications`, a mounted dmg and the pkg failed with `Could not copy resource ... Read-only file system` or `AccessDenied` (run 49419393758, job macos-arm64). Fix used: `DemoMain` copies the shipped home once per user and per app version into the data folder (`~/.local/share/demo`, `~/Library/Application Support/demo`, `%LOCALAPPDATA%\demo`) and uses that copy. First start copies about 5 MB.
4. `new App( "app" )` resolves the folder through a mapping of the current directory and a jpackage launcher does not choose the directory. `main.bxs` passes `directory = <absolute app folder>` as option instead.
5. `--app-content <dir>` copies the folder by its own name next to the runtime: `lib/content` (Linux), `Contents/content` (macOS), `content` (Windows). The launcher reaches it with `$APPDIR/../content`.
6. A directory named `runtime` inside the app content makes the Linux launcher fail with `Failed to find JVM in ... runtime directory` (seen when a class cache of BoxLang was packaged by accident, run 49419393758). Do not package a used BoxLang home.
7. `--linux-shortcut` makes the stock deb postinst call `xdg-desktop-menu`, which fails on a machine without a desktop menu directory (`dpkg: error processing package demo`, job 152112514264). Without the flag the stock deb installs.
8. Windows: the module jar relocates `org.jline` (shadow plugin). JLine's Windows JNI natives are looked up under the original class names, so `Kernel32.<clinit>` throws `UnsatisfiedLinkError: 'void ortus.boxlang.modules.tui.shaded.org.jline.nativ.Kernel32.init()'` (probe in job 152152553149). `TerminalBridge.isInteractive()` catches only `IOException` and `RuntimeException`, so the Error kills the start, even on the memory engine, even on the plain runner JDK with no packaging (`host-java-run` FAIL). Excluding `org.jline.nativ.**` from the relocation (`relocate(...) { exclude 'org.jline.nativ.**' }`) fixes it in the `windows-x64-jlinefix` leg. The reason for the symbol mismatch is an inference from the error and the JNI naming rule; the fix itself is verified.
9. macOS `pkgbuild` treats a `.app` in the payload as a relocatable bundle and installs it over the `demo.app` of the other pkg in `/Applications`. The own CLI pkg must pin it with a component plist (`BundleIsRelocatable false`); the first two tries failed with a missing `/usr/local/lib/demo.app`.

## Results per artifact (final run 49430063655)

Sizes in MB (bytes / 1,000,000), from the step summaries. Build time is the jpackage call only.

| Leg | Artifact | Size MB | Build s | Installed and ran headless |
|---|---|---|---|---|
| linux-x64 | app-image folder | 119.5 (dir) | 0 | yes |
| linux-x64 | tar.gz | 89.5 | 3 | yes, extracted |
| linux-x64 | deb (stock) | 83.5 | 14 | yes, `/opt/demo/bin/demo` as normal user |
| linux-x64 | deb (custom postinst, `/usr/bin/demo`) | 83.5 | 12 | yes, both paths, and prerm removes the link |
| linux-x64 | rpm | 83.5 | 29 | yes, Fedora container, dnf, user 4242 |
| linux-x64 | AppImage | 89.0 | 3 | yes on the runner and in an Arch Linux container |
| linux-x64 | tar.gz in Arch Linux container | 89.5 | | yes |
| linux-arm64 | tar.gz / deb / rpm / AppImage | 88.9 / 82.9 / 89.0 / 88.4 | 3 / 15 / 8 / 2 | yes, all four (rpm on Fedora) |
| macos-arm64 | app-image folder (tar.gz) | 116.4 dir (86.4) | 3 | yes |
| macos-arm64 | dmg | 89.1 | 42 | yes, mounted read only, run from the dmg |
| macos-arm64 | pkg (jpackage) | 86.5 | 9 | yes, `/Applications/demo.app/Contents/MacOS/demo` |
| macos-arm64 | pkg (own, `/usr/local/bin/demo` wrapper and symlink) | 86.5 | 4 | yes, both |
| macos-x64 | tar.gz / dmg / pkg / own pkg | 87.6 / 90.4 / 87.7 / 87.7 | 4 / 84 / 17 / 8 | yes, all (wrapper and symlink too) |
| windows-x64-jlinefix | zip | 88.8 | 3 | yes, extracted |
| windows-x64-jlinefix | msi | 90.1 | 29 | yes, `msiexec /qn`, run from Program Files, then uninstalled |
| windows-x64-jlinefix | exe (WiX bootstrapper) | 90.6 | 28 | yes, `/quiet`, run from Program Files |
| windows-x64 (module as is) | everything | | | no: the app fails to start (finding 8) |

WiX 3.14 was already on `windows-latest`; no install step was needed. Start time of a launch: 3 to 4 s on Linux and Windows; about 20 to 40 s on macOS runners (each `verify` makes two launches: 75 to 130 s per check). The cause of the slow macOS starts was not investigated.

## The terminal app questions

| Question | Observed |
|---|---|
| Does `--runtime-image` accept Liberica Lite? | Yes, all legs. Which JDK runs jpackage: setup-java Liberica full JDK 21. |
| Real terminal (tambo engine) | Linux and macOS: the app-image runs in a pseudo-terminal (`script`, rows 40, cols 120, key `q`), prints the TUI box drawing and `Goal`. Check name `PTY-OK`, a weak check (only that the frame text appeared and the exit code was 0). Without the size set the app drew nothing and left at once. Windows: not tested, no pty tool in the job. |
| Windows `--win-console` | The app-image, msi and exe were built with it. A build without it (GUI subsystem) also gave its output through a pipe in this job. What a person sees double clicking, and keyboard input in a console, are unverified. |
| macOS .app and dmg for a terminal app | The launcher inside runs from a shell and from the mounted dmg. A person double clicking demo.app does not get a terminal: unverified, and a .app is the wrong shape for a command. The pkg with `/usr/local/bin/demo` is the right one. |
| deb and rpm: runnable `/opt/demo/bin/demo`? | Yes, as a normal user. Not on the PATH unless the custom postinst makes `/usr/bin/demo` (done, works). The jpackage deb depends on `libasound2t64, libx11-6, libxau6, libxcb1, libxdmcp6, libxext6, libxi6, libxrender1, libxtst6, xdg-utils, zlib1g`: heavy for a console program. |
| Arch Linux | The tar.gz and the AppImage run in `archlinux:latest` (x86_64 only). No pacman package built. |

## Commands

```bash
./gradlew downloadBoxLang && ./gradlew shadowJar -x test     # runtime jar and build/module
# api.bell-sw.com/v1/liberica/releases?version-feature=21&bundle-type=jdk-lite&os=<linux|macos|windows>&arch=<x86|arm>&bitness=64&package-type=<tar.gz|zip>&output=json
java -cp boxlang.jar ortus.boxlang.runtime.BoxRunner module:bxtui new demo --template=counter --yes   # with BOXLANG_HOME=<home with modules/bxtui>
jpackage --type <app-image|deb|rpm|msi|exe|dmg|pkg> --name demo --app-version 1.0.0 \
  --input input --main-jar demo-launcher.jar --main-class DemoMain \
  --java-options '-Ddemo.appdir=$APPDIR' --java-options -Dfile.encoding=UTF-8 --java-options --enable-native-access=ALL-UNNAMED \
  --app-content content --runtime-image <liberica-lite-home> [--win-console]
```

All steps are in `spikes/packaging-ci/build.sh`, one function per step. The AppImage is made with `appimagetool` (continuous release, `--appimage-extract-and-run`) from an AppDir whose `AppRun` execs the app-image launcher.

## Verified and not verified

| Claim | Status |
|---|---|
| jpackage with Liberica Lite 21 as runtime image works on the five runners | Verified |
| deb, rpm, AppImage, tar.gz run headless as a normal user on Linux x64 and arm64 | Verified |
| rpm installs and runs on Fedora, tar.gz and AppImage run on Arch Linux | Verified (x86_64 only for Arch; arm64 rpm on Fedora arm64 verified) |
| dmg, pkg, own pkg run on macOS arm64 and x64 | Verified headless |
| msi and exe install silently and run on Windows | Verified only with the jline relocation experiment |
| The module starts on Windows as it is in `development` | Verified false (plain JDK and packaged) |
| Cause of the Windows failure is the relocation of the JNI package | Inferred; the exclusion fixed it |
| The TUI really draws and takes keys in the packaged app | Linux and macOS only, weak check |
| Windows console behaviour, double click behaviour, Windows ARM | Not verified |
| macOS Gatekeeper on a downloaded dmg or pkg, Linux desktop shortcuts, upgrade and uninstall paths other than msi uninstall and deb remove | Not verified |
| Signing and notarization | Not attempted (no secrets) |

## Signing and notarization, not attempted

- macOS: an Apple Developer ID Application certificate (jpackage `--mac-sign --mac-signing-key-user-name`) for the app, a Developer ID Installer certificate for the pkg, and notarization with `notarytool` plus `stapler`, using an App Store Connect API key. Needed for a download that a person double clicks; an unsigned pkg is blocked by Gatekeeper until the user allows it.
- Windows: a code signing certificate, ideally an EV or cloud signing service (Azure Trusted Signing), signing the exe launcher, the msi and the exe with `signtool`. Without it SmartScreen warns.
- Linux: optional GPG signature of the deb and rpm repository or the files; AppImage can be signed with `--sign`.

## Recommendation for a terminal app, cheapest first

- Linux: 1. tar.gz (works everywhere, Arch included). 2. AppImage (one file, run on Arch). 3. deb and rpm with the custom postinst that links `/usr/bin/demo`; drop `--linux-shortcut`. Arch: tar.gz or AppImage; a pacman package from the tar.gz with a PKGBUILD is easy but was not built.
- macOS: 1. tar.gz of the app folder, 2. the own pkg that installs to `/usr/local/lib` and writes `/usr/local/bin/demo`. Skip dmg and the plain jpackage pkg for a command line app. A Homebrew formula is another option, not tested. Signing and notarization are the real cost here.
- Windows: 1. zip (works once the module bug is fixed), 2. msi, with `--win-console`. The exe bootstrapper adds nothing for a console app. A PATH entry is not done by jpackage and was not tested.
- First, fix the module for Windows (do not relocate `org.jline.nativ`, or catch `Throwable` in `isInteractive`), then the Windows legs can pass without the experiment.
