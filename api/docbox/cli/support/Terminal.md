---
title: "Terminal"
summary: "What the command line knows about the terminal it runs in, and the plain questions it asks there."
tags: [api, docbox]
---

# Terminal

`cli.support.Terminal` &middot; Class

What the command line knows about the terminal it runs in, and the plain questions it asks there.

Every question goes through one reader, so a spec gives answers with the `_answers` option (an array of lines) and
`_interactive` (true or false) instead of a real terminal. Without a terminal to answer, `canAsk()` is false and a verb
must refuse instead of guessing.

  var terminal = new Terminal( options )
  if ( terminal.canAsk() ) { name = terminal.ask( "App name?", "myapp" ) }

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `options` | `struct` | &mdash; | The options of the command: _interactive, _answers and _tty are the test seams. |
| `pending` | `array` | &mdash; | The lines the questions still have to read, when a spec gave them. |
| `reader` | `any` | &mdash; | The Java reader of the standard input, made when the first real question is asked. |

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
<button type="button" class="bx-filter-chip" :class="{ 'bx-filter-chip-on': k==='constructor' }" @click="k='constructor'">Constructor</button>
<button type="button" class="bx-filter-chip" :class="{ 'bx-filter-chip-on': k==='public' }" @click="k='public'">Public</button>
<button type="button" class="bx-filter-chip" :class="{ 'bx-filter-chip-on': k==='private' }" @click="k='private'">Private</button>
</div>


<div x-show="(k==='all'||k==='constructor')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Constructor

<div class="bx-filter-item" data-n="Any init( struct options = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( struct options = {} )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `options` | `struct` | no | `{}` | The options of the command. |

- **Returns** This object.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Boolean isTerminal()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Boolean isTerminal()`

- **Returns** True when both the standard input and the standard output are a terminal


</div>


<div class="bx-filter-item" data-n="Boolean canAsk()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Boolean canAsk()`

- **Returns** True when a person can answer a question: a terminal, or the answers a spec gave


</div>


<div class="bx-filter-item" data-n="Struct size()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct size()`

- **Returns** The width and the height of the terminal as { columns, rows }, or zeros when they cannot be told


</div>


<div class="bx-filter-item" data-n="Boolean truecolor()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Boolean truecolor()`

- **Returns** True when COLORTERM says the terminal shows 24 bit color


</div>


<div class="bx-filter-item" data-n="String ask( required string question, string default )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String ask( required string question, string default )`

Asks a question and reads an answer. An empty answer gives the default.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `question` | `string` | yes | &mdash; | What to ask. |
| `default` | `string` | no | &mdash; | What an empty answer means. |

- **Returns** The answer, trimmed.
- **@throws** BxTui.NoAnswer When the input ended before an answer came.


</div>


<div class="bx-filter-item" data-n="String choose( required string question, required array choices, string default )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String choose( required string question, required array choices, string default )`

Asks to pick one of a few choices, by name or by number, until the answer is one of them.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `question` | `string` | yes | &mdash; | What to ask. |
| `choices` | `array` | yes | &mdash; | The names to pick from. |
| `default` | `string` | no | &mdash; | The choice an empty answer means. |

- **Returns** The chosen name.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any readLine()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any readLine()`

Reads one answer line. A spec gives its lines through `_answers`; otherwise the standard input is read.

- **Returns** The line without the line break, or null when the input has ended


</div>



</div>


</div>

