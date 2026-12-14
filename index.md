---
title: Home
order: 1
summary: The terminal UI module for BoxLang on the JVM and on MatchBox.
layout: home
---

<section class="bx-section" id="features" aria-labelledby="feat-h">
<div class="bx-wrap">

<h2 id="feat-h">One design, two runtimes</h2>

<p class="bx-section__lede">bx-tui is a BoxLang module for full screen terminal apps. The JVM is the reference, MatchBox follows it, and every behavior is proven by a TestBox spec on BoxLang and a small parity script on MatchBox.</p>

<div class="bx-cards">
<div class="bx-card"><div class="bx-card__icon" aria-hidden="true">[]</div><h3>Controls and layout</h3><p>Panels, tabs, lists, tables, data grids, gauges, sparklines, text areas, forms, Markdown and syntax views. Boxes are laid out with constraints, as tags in a template or as a closure API.</p></div>
<div class="bx-card"><div class="bx-card__icon" aria-hidden="true">&gt;_</div><h3>An app framework</h3><p>Models, a store, handlers and actions, a keymap, a command palette, windows, toasts, prompts and a wizard. Debug mode and hot reload while you work.</p></div>
<div class="bx-card"><div class="bx-card__icon" aria-hidden="true">##</div><h3>Native binaries</h3><p>Bake an app and build it with MatchBox as one binary: no BoxLang, no module folder, no compiler at run time. bxtop is built that way for five platforms.</p></div>
<div class="bx-card"><div class="bx-card__icon" aria-hidden="true">~</div><h3>Themes</h3><p>Colors and styles come from theme files you can switch at run time. Theme files switch the look of a whole app without code changes; bxtop and settings do it at run time.</p></div>
<div class="bx-card"><div class="bx-card__icon" aria-hidden="true">ok</div><h3>Testable without a terminal</h3><p>The memory engine draws into a buffer that you read back as text. Specs, screenshots of text and the recordings on this site all come from it.</p></div>
<div class="bx-card"><div class="bx-card__icon" aria-hidden="true">&gt;&gt;</div><h3>Terminal panes and recordings</h3><p>Run a real program in a pseudo-terminal inside your app, record a session as an asciicast and play it back, like the gallery does.</p></div>
</div>

<div class="bx-cta" style="margin-top:1.5rem">
<a class="bx-btn bx-btn--primary" href="gallery.md">See the eight examples run</a>
<a class="bx-btn" href="guides/index.md">Read the guides</a>
</div>

</div>
</section>

<section class="bx-section bx-section--alt" id="quick-start" aria-labelledby="qs-h">
<div class="bx-wrap">

<h2 id="qs-h">Quick start</h2>

<p class="bx-section__lede">bx-tui needs BoxLang 1.20 or later on JDK 21. Build the module from the repository, link it into a BoxLang home and draw a first screen.</p>

<div class="bx-split">
<div>

```bash
git clone https://github.com/ortus-boxlang/bx-tui
cd bx-tui
./gradlew shadowJar

mkdir -p /tmp/bxhome/modules
ln -s "$PWD/build/module" /tmp/bxhome/modules/bxtui
export BOXLANG_HOME=/tmp/bxhome
```

</div>
<div>

```boxlang
// hello.bxs
import bxModules.bxtui.core.Style;
import bxModules.bxtui.core.Color;

session = tui();
session.run(
	( frame ) => frame.write( 2, 1, "Hello from bx-tui. Press q.",
		new Style().bold().foreground( Color::named( "green" ) ) ),
	( event ) => event.type() == "key" && event.keyName() == "q" ? "quit" : ""
);
```

</div>
</div>

<p class="bx-note">Then run <code>boxlang hello.bxs</code>. The full walk through, with controls, an app folder and the tests, is in <a href="getting-started/index.md">Getting started</a>. Builds of the module are published to the Ortus downloads server as <code>bx-tui-VERSION.zip</code> (the folder of the version files below), and releases go to ForgeBox with the release workflow.</p>

</div>
</section>

<section class="bx-section" id="download" aria-labelledby="dl-h">
<div class="bx-wrap">

<h2 id="dl-h">Try bxtop without installing anything</h2>

<p class="bx-section__lede">bxtop is the system monitor in the first recording. It is built as one native binary per platform by the <a href="guides/native-binaries.md">native build</a>. It needs no BoxLang, no JDK and no module.</p>

| Platform | Latest (a push to `main`) | Snapshot (a push to `development`) |
|---|---|---|
| Linux x86_64 | [bxtop-linux-x86_64](https://downloads.ortussolutions.com/ortussolutions/boxlang-modules/bx-tui/bxtop/latest/bxtop-linux-x86_64) | `bxtop/VERSION/bxtop-linux-x86_64` |
| Linux arm64 | [bxtop-linux-arm64](https://downloads.ortussolutions.com/ortussolutions/boxlang-modules/bx-tui/bxtop/latest/bxtop-linux-arm64) | `bxtop/VERSION/bxtop-linux-arm64` |
| macOS arm64 | [bxtop-macos-arm64](https://downloads.ortussolutions.com/ortussolutions/boxlang-modules/bx-tui/bxtop/latest/bxtop-macos-arm64) | `bxtop/VERSION/bxtop-macos-arm64` |
| macOS x86_64 | [bxtop-macos-x86_64](https://downloads.ortussolutions.com/ortussolutions/boxlang-modules/bx-tui/bxtop/latest/bxtop-macos-x86_64) | `bxtop/VERSION/bxtop-macos-x86_64` |
| Windows x86_64 | [bxtop-windows-x86_64.exe](https://downloads.ortussolutions.com/ortussolutions/boxlang-modules/bx-tui/bxtop/latest/bxtop-windows-x86_64.exe) | `bxtop/VERSION/bxtop-windows-x86_64.exe` |

<p class="bx-note">Every folder has a <code>SHA256SUMS</code> file. The files are under <code>https://downloads.ortussolutions.com/ortussolutions/boxlang-modules/bx-tui/bxtop/</code>. The <code>latest</code> folder is written when <code>main</code> is built, so it fills with the first release. bxtop reads the real machine on Linux and macOS and shows a notice on Windows.</p>

The newest versions are in two small files, `version-snapshot.properties` (from `development`) and `version-latest.properties` (from `main`), in `https://downloads.ortussolutions.com/ortussolutions/boxlang-modules/bx-tui/`. Use them to find the folder of the snapshot:

```bash
BASE=https://downloads.ortussolutions.com/ortussolutions/boxlang-modules/bx-tui
VERSION=$(curl -fsS $BASE/version-snapshot.properties | grep '^version=' | cut -d= -f2)
curl -fLo bxtop $BASE/bxtop/$VERSION/bxtop-linux-x86_64 && chmod +x bxtop && ./bxtop
```

The keys of the files and how they are written are in [Version files](reference/version-files.md).

</div>
</section>

<section class="bx-section bx-section--alt" id="docs" aria-labelledby="docs-h">
<div class="bx-wrap">

<h2 id="docs-h">Documentation</h2>

<p class="bx-section__lede">Guides go from the core types up to whole apps, then to the tools. The API reference is generated from the DocBox comments of the source.</p>

<div class="bx-cards">
<div class="bx-card"><h3><a href="getting-started/index.md">Getting started</a></h3><p>Build the module, draw a first screen, run an example and the tests.</p></div>
<div class="bx-card"><h3><a href="guides/index.md">Guides</a></h3><p>Geometry, styling, layout, controls, the app framework, prompts, themes and native binaries.</p></div>
<div class="bx-card"><h3><a href="guides/examples.md">Examples</a></h3><p>Eight small apps and what each one shows, with the source in the repository.</p></div>
<div class="bx-card"><h3><a href="api/index.md">API reference</a></h3><p>Every class and function of the module, from the DocBox comments.</p></div>
<div class="bx-card"><h3><a href="commandbox/index.md">CommandBox</a></h3><p>What bx-tui can do for CommandBox modules today, and what is still to be tried.</p></div>
<div class="bx-card"><h3><a href="guides/replay-gallery.md">Add a recording</a></h3><p>How to add an example to the gallery and how to record it again.</p></div>
</div>

</div>
</section>

<div class="bx-prose">

## What it has

| Area | Types | Guide |
|---|---|---|
| Core | `Rect`, `Size`, `Color`, `Style`, `Text`, `Cell`, `Buffer`, `Layout` | [Geometry](guides/geometry.md), [Styling](guides/styling.md), [Buffer](guides/buffer.md), [Layout](guides/layout.md) |
| Engines | `MemoryEngine`, `TamboEngine` (JVM), `RatatuiEngine` (MatchBox), `tui()` | [Engines](guides/engines.md), [Running an app](guides/running-an-app.md) |
| Controls | Core, polyfill and tag controls, themes | [Controls](reference/controls.md), [Polyfill controls](reference/polyfill-controls.md), [Views](guides/views.md), [Themes](reference/themes.md) |
| App framework | Models, store, actions, keymap, windows, prompts, wizard, debug mode | [Models](guides/mvc.md), [Actions](guides/actions.md), [Windows](guides/windows.md), [Prompts](guides/prompts.md), [Debugging](guides/debugging.md) |
| Terminal | `Pty`, `Emulator`, `Input`, `Recorder`, the `terminal` control | [Terminal pane](guides/terminal.md) |
| Examples | Eight apps for both runtimes | [Examples](guides/examples.md) |
| Tools | `bxtui-record`, a TuiKit migration guide | [Recorder](reference/bxtui-record.md), [Migrating from TuiKit](guides/migrating.md) |
| Reference | Controls, themes, events and keys, the `tui()` function, configuration, the recorder tool | [Reference](reference/index.md) |

## The rule

BoxLang on the JVM is the reference. When MatchBox behaves differently, MatchBox changes to match, unless the feature can only exist on the JVM. Every behavior is proven by a TestBox spec on BoxLang and a small parity script on MatchBox. See [Testing](guides/testing.md).

## Where to go next

- [Getting started](getting-started.md)
- [Guides](guides/index.md)
- [Examples](guides/examples.md)
- [API reference](api/index.md)
- [Design](project/design.md) and [extensions](project/extensions.md)
- [Contributing](help/contributing.md)

</div>
