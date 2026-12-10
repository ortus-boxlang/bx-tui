---
title: "Engines"
summary: "Which engine a session uses."
tags: [api, docbox]
---

# Engines

`core.Engines` &middot; Class

Which engine a session uses. tui( engine = "auto" ) asks here, so the rule lives in one place and can be tested
without a terminal.

The rule: a real terminal engine when one exists on this runtime and the process is attached to a terminal,
otherwise the memory engine. Forcing an engine the runtime does not have is an error, never a silent switch.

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

<div class="bx-filter-item" data-n="Any available()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any available()`

The real terminal engines this runtime has. tamboui needs the JVM. ratatui is the MatchBox engine and needs a MatchBox built with the tui feature.

- **Returns** An array of engine names.


</div>


<div class="bx-filter-item" data-n="Any choose( required string requested, required array available, required boolean interactive )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any choose( required string requested, required array available, required boolean interactive )`

Pick the engine for a session.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `requested` | `string` | yes | &mdash; | "auto", "memory", "tamboui" or "ratatui". |
| `available` | `array` | yes | &mdash; | The names of the real engines this runtime has, from available(). |
| `interactive` | `boolean` | yes | &mdash; | True when a real terminal is on both ends. |

- **Returns** "memory", "tamboui" or "ratatui".
- **@throws** EngineUnavailableException When a real engine was forced and this runtime does not have it.


</div>


<div class="bx-filter-item" data-n="Any available()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any available()`

The real terminal engines this runtime has. tamboui needs the JVM. ratatui is the MatchBox engine and needs a MatchBox built with the tui feature.

- **Returns** An array of engine names.


</div>


<div class="bx-filter-item" data-n="Any choose( required string requested, required array available, required boolean interactive )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any choose( required string requested, required array available, required boolean interactive )`

Pick the engine for a session.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `requested` | `string` | yes | &mdash; | "auto", "memory", "tamboui" or "ratatui". |
| `available` | `array` | yes | &mdash; | The names of the real engines this runtime has, from available(). |
| `interactive` | `boolean` | yes | &mdash; | True when a real terminal is on both ends. |

- **Returns** "memory", "tamboui" or "ratatui".
- **@throws** EngineUnavailableException When a real engine was forced and this runtime does not have it.


</div>



</div>


</div>

