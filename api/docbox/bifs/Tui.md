---
title: "Tui"
summary: "The tui() function: the one global function of bx-tui."
tags: [api, docbox]
---

# Tui

`bifs.Tui` &middot; Class

The tui() function: the one global function of bx-tui. It starts an app session and returns it.

Every argument is optional.

  tui( engine = "memory" )                              for tests
  tui( debug = true, theme = "tokyo" ).run( view )      a quick script

Engines: "auto" picks the real terminal engine of the runtime when the process is attached to a terminal, and the
MemoryEngine otherwise. "memory" always gives the MemoryEngine. "tamboui" (JVM) gives the TamboEngine. "ratatui"
(MatchBox) is planned. Forcing an engine this runtime does not have throws EngineUnavailableException, and any other
name throws InvalidArgument. See Engines.

## Annotations

- `@BoxBIF` tui

<style>
.bx-filter-toolbar { display: flex; flex-wrap: wrap; align-items: center; gap: 0.5rem; margin: 1.5rem 0; }
.bx-filter-search { flex: 1 1 12rem; min-width: 8rem; padding: 0.4rem 0.75rem; border: 1px solid var(--bxsites-border); border-radius: 999px; background: var(--bxsites-bg); color: var(--bxsites-text); font-size: 0.9rem; }
.bx-filter-chip { padding: 0.35rem 0.9rem; border: 1px solid var(--bxsites-border); border-radius: 999px; background: transparent; color: var(--bxsites-muted); font-size: 0.85rem; cursor: pointer; transition: all 0.15s ease; }
.bx-filter-chip:hover { border-color: var(--bxsites-accent); color: var(--bxsites-text); }
.bx-filter-chip.bx-filter-chip-on { background: var(--bxsites-accent); border-color: var(--bxsites-accent); color: var(--bxsites-bg); }
</style>

<div class="bx-filter" x-data="{ q: '', k: 'all' }">

<div class="bx-filter-toolbar">
<input type="search" class="bx-filter-search" x-model="q" placeholder="Search...">
<button type="button" class="bx-filter-chip" :class="{ 'bx-filter-chip-on': k==='all' }" @click="k='all'">All</button>
<button type="button" class="bx-filter-chip" :class="{ 'bx-filter-chip-on': k==='public' }" @click="k='public'">Public</button>
</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any invoke( boolean debug = false, string engine = &quot;auto&quot;, string mode = &quot;fullscreen&quot;, string theme = &quot;default&quot;, string color = &quot;auto&quot;, any unicode = auto, any sixel = auto, any kitty = auto, any keymap = {}, numeric width = 80, numeric height = 24, string logLevel = &quot;info&quot;, string logFile = &quot;tui.log&quot; )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any invoke( boolean debug = false, string engine = "auto", string mode = "fullscreen", string theme = "default", string color = "auto", any unicode = auto, any sixel = auto, any kitty = auto, any keymap = {}, numeric width = 80, numeric height = 24, string logLevel = "info", string logFile = "tui.log" )`

Start an app session.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `debug` | `boolean` | no | `false` | True turns on debug mode: the tui.log file, the f12 log overlay and hot reload of views. |
| `engine` | `string` | no | `auto` | "auto", "memory", "tamboui" or "ratatui". |
| `mode` | `string` | no | `fullscreen` | "fullscreen" (the alternate screen) or "inline" (the scrollback). |
| `theme` | `string` | no | `default` | The starting theme name. Stored in the options. |
| `color` | `string` | no | `auto` | "auto", "truecolor", "256", "16" or "none". "auto" gives "none" when the NO_COLOR variable is set. |
| `unicode` | `any` | no | `auto` | "auto", true or false. "auto" means true. |
| `sixel` | `any` | no | `auto` | "auto", true or false. Whether the terminal draws sixel graphics. "auto" asks the environment (false on the memory engine). |
| `kitty` | `any` | no | `auto` | "auto", true or false. The same for the kitty graphics protocol. |
| `keymap` | `any` | no | `{}` | A struct of shortcut to action name. Stored in the options. |
| `width` | `numeric` | no | `80` | The screen columns of the memory engine. A real terminal reports its own size. Defaults to 80. |
| `height` | `numeric` | no | `24` | The screen rows of the memory engine. A real terminal reports its own size. Defaults to 24. |
| `logLevel` | `string` | no | `info` | With debug, the log level: error, info, debug or trace. Defaults to info. |
| `logFile` | `string` | no | `tui.log` | With debug, the log file. Defaults to tui.log. |

- **Returns** A Tui app session.
- **@throws** InvalidArgument            When engine, mode or color is not one of the allowed words.


</div>



</div>


</div>

