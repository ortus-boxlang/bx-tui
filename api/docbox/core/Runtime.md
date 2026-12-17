---
title: "Runtime"
summary: "Tells which runtime runs bx-tui: BoxLang on the JVM or MatchBox."
tags: [api, docbox]
---

# Runtime

`core.Runtime` &middot; Class

Tells which runtime runs bx-tui: BoxLang on the JVM or MatchBox. It is the one place that decides it; the other classes
ask here instead of reading the server scope themselves.

  if ( bxModules.bxtui.core.Runtime::isJvm() ) { ... }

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

<div class="bx-filter-item" data-n="Boolean isJvm()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Boolean isJvm()`

Whether this is BoxLang on the JVM. MatchBox fills server.rust, which the JVM does not have. server.java alone is no
test: MatchBox has it too, empty. A MatchBox built before server.rust existed has neither key, so the JVM is the
runtime with a server.java and no server.rust.

- **Returns** True on the JVM, false on MatchBox.


</div>


<div class="bx-filter-item" data-n="Boolean isJvm()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Boolean isJvm()`

Whether this is BoxLang on the JVM. MatchBox fills server.rust, which the JVM does not have. server.java alone is no
test: MatchBox has it too, empty. A MatchBox built before server.rust existed has neither key, so the JVM is the
runtime with a server.java and no server.rust.

- **Returns** True on the JVM, false on MatchBox.


</div>



</div>


</div>

