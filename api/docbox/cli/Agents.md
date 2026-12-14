---
title: "Agents"
summary: "`agents` keeps the instruction files for AI coding agents of a project: `AGENTS.md` and, if asked, `CLAUDE.md` and `.cursorrules`."
tags: [api, docbox]
---

# Agents

`cli.Agents` &middot; Class

`agents` keeps the instruction files for AI coding agents of a project: `AGENTS.md` and, if asked, `CLAUDE.md` and
`.cursorrules`. `agents sync` writes a short guide made from the project (its layout, its rules, its handlers and views) between
two markers, and on a later run replaces only the text between the markers, so notes you wrote stay. A file that exists
without the markers is left alone. See AgentsFile.

There is no `skills` verb: bx-agents installs skills from a registry it owns and bx-sites calls an npm tool, and bx-tui has
neither, so the guide is the one file an agent reads.

## Annotations

- `@extends` BaseVerb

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

<div class="bx-filter-item" data-n="Struct meta()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct meta()`

What this verb is: read by the dispatcher, the help, the completions and the reference page.


</div>


<div class="bx-filter-item" data-n="Any handleSync()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any handleSync()`

- **Returns** { exitCode, message, created, updated, unchanged, skipped }


</div>



</div>


</div>

