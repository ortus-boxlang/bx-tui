---
title: "Completions"
summary: "`completions` prints the tab completion script of a shell."
tags: [api, docbox]
---

# Completions

`cli.Completions` &middot; Class

`completions` prints the tab completion script of a shell. The scripts are generated from the verb definitions by
`tools/generate-completions.bxs` and ship in the module's `completions` folder; this verb reads them from there.

`install-bx-module` registers the bash script when the module is installed (`boxlang.completions` of box.json), so bash
has completion with no step of yours. For the other shells, and for a bash that was set up by hand, put the script where
the shell reads it:

  bxtui completions bash > ~/.local/share/bash-completion/completions/bxtui
  bxtui completions zsh  > ~/.zsh/completions/_bxtui          (and: autoload -U compinit && compinit)
  bxtui completions fish > ~/.config/fish/completions/bxtui.fish
  bxtui completions powershell >> $PROFILE

There is no `completions install`: where a shell reads its completions differs between systems and setups, and a command that
writes into a home folder on a guess does more harm than a line to copy.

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


<div class="bx-filter-item" data-n="Any handle()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any handle()`

- **Returns** { exitCode, message }


</div>


<div class="bx-filter-item" data-n="String completionsFolder()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String completionsFolder()`

- **Returns** The folder with the scripts: next to the cli folder in an installed module, or in the repository.


</div>


<div class="bx-filter-item" data-n="Array shells()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array shells()`

- **Returns** The shells that have a script


</div>


<div class="bx-filter-item" data-n="Array shells()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array shells()`

- **Returns** The shells that have a script


</div>



</div>


</div>

