---
title: "BaseVerb"
summary: "What every command line verb shares."
tags: [api, docbox]
---

# BaseVerb

`cli.BaseVerb` &middot; Class

What every command line verb shares. A verb is a small controller: it says what it is in `meta()`, and does its work in
`handle()`, or in `handle<Action>()` when the first word after the verb picks an action (`agents sync`).

  class extends="BaseVerb" {
      function meta() { return { name : "doctor", group : "GET STARTED", description : "...", usage : "...", examples : [ "doctor" ] } }
      function handle() { return done( "Fine" ) }
  }

What the base does so a verb does not:

- the action is read from the first word, checked against `meta().actions` and sent to `handle<Action>()`
- `--json` is answered once, by `asJson()`, so a verb only writes the text form
- help, tab completion and the CLI reference page are built from `meta()`, so a flag is described once, next to the code that reads it

Exit codes: 0 is success, 1 is a usage or user error (`fail()`), 2 is a problem of the environment (`envFail()`).

Static state lives here, not in the verbs: a static scope is not inherited, so definitions are read through
`BaseVerb::definitionOf( name )`, which asks a verb for its `meta()` once and keeps the answer.

`meta()` keys: name, group, position (in its group), description, usage, actions ([ { name, description } ]),
actionsHeading, options ([ { name, display, description, takesValue, hidden, choices } ]), optionsHeading, examples, note,
subcommand (the first word is not a folder), dispatch (default true; false when handle() reads the words after the verb itself).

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
<button type="button" class="bx-filter-chip" :class="{ 'bx-filter-chip-on': k==='private' }" @click="k='private'">Private</button>
</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Struct meta()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct meta()`

- **Returns** What this verb is: see the key list above


</div>


<div class="bx-filter-item" data-n="Struct run( struct options = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct run( struct options = {} )`

Runs the verb.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `options` | `struct` | no | `{}` | What was typed: { cwd, _positional, _positionals, and each flag } |

- **Returns** { exitCode, message }


</div>


<div class="bx-filter-item" data-n="Struct handle()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct handle()`

What a verb does when it has no actions.

- **Returns** { exitCode, message }


</div>


<div class="bx-filter-item" data-n="Any option( required string name, any default )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any option( required string name, any default )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | A flag, without the dashes |
| `default` | `any` | no | &mdash; | What to give when it was not typed |

- **Returns** What was typed, as the parser gave it


</div>


<div class="bx-filter-item" data-n="Boolean isOptionSet( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Boolean isOptionSet( required string name )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | A flag, without the dashes |

- **Returns** Whether it was typed as an on switch, such as --json


</div>


<div class="bx-filter-item" data-n="Boolean hasOption( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Boolean hasOption( required string name )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | A flag, without the dashes |

- **Returns** Whether it was typed at all, with a value or without


</div>


<div class="bx-filter-item" data-n="String firstArgument()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String firstArgument()`

- **Returns** The first word after the verb, trimmed: an action, a name or a folder


</div>


<div class="bx-filter-item" data-n="String workingDirectory()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String workingDirectory()`

- **Returns** The folder the command was typed in, without a trailing slash


</div>


<div class="bx-filter-item" data-n="String resolvePath( string path )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String resolvePath( string path )`

Turns what was typed for a folder into an absolute path: relative to the folder the command was typed in.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `path` | `string` | no | &mdash; | A folder as typed, or an empty string for the working folder |

- **Returns** An absolute path with forward slashes and no trailing slash


</div>


<div class="bx-filter-item" data-n="Boolean useColor()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Boolean useColor()`

- **Returns** Whether color may be used: not with --no-color, not with NO_COLOR, and only at a terminal


</div>


<div class="bx-filter-item" data-n="Any terminal()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any terminal()`

- **Returns** The terminal helper that answers questions about the terminal and asks questions


</div>


<div class="bx-filter-item" data-n="Struct done( string message, struct extra = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct done( string message, struct extra = {} )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `message` | `string` | no | &mdash; | What to print; nothing when empty |
| `extra` | `struct` | no | `{}` | More keys for the caller of the verb, such as the data it was built from |

- **Returns** A result that succeeded


</div>


<div class="bx-filter-item" data-n="Struct exitWith( required numeric exitCode, required string message, struct extra = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct exitWith( required numeric exitCode, required string message, struct extra = {} )`

For a verb whose exit code is decided by what happened, such as a test run or a lint.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `exitCode` | `numeric` | yes | &mdash; | What the command exits with |
| `message` | `string` | yes | &mdash; | What to print |
| `extra` | `struct` | no | `{}` | More keys for the caller of the verb |

- **Returns** The result, with that exit code


</div>


<div class="bx-filter-item" data-n="Struct fail( required string message, struct extra = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct fail( required string message, struct extra = {} )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `message` | `string` | yes | &mdash; | What to print |
| `extra` | `struct` | no | `{}` | More keys for the caller of the verb |

- **Returns** A result for a usage or user error: exit code 1


</div>


<div class="bx-filter-item" data-n="Struct envFail( required string message, struct extra = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct envFail( required string message, struct extra = {} )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `message` | `string` | yes | &mdash; | What to print |
| `extra` | `struct` | no | `{}` | More keys for the caller of the verb |

- **Returns** A result for a problem of the environment, such as a missing program: exit code 2


</div>


<div class="bx-filter-item" data-n="Struct lines( required array lines, struct extra = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct lines( required array lines, struct extra = {} )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `lines` | `array` | yes | &mdash; | The lines to print |
| `extra` | `struct` | no | `{}` | More keys for the caller of the verb |

- **Returns** A result that succeeded and prints them


</div>


<div class="bx-filter-item" data-n="Struct asJson( required any data, required any text, struct extra = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct asJson( required any data, required any text, struct extra = {} )`

Answers with the data when --json was typed, else with the text.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `data` | `any` | yes | &mdash; | What --json prints |
| `text` | `any` | yes | &mdash; | The text form: a string, or a function that gives one |
| `extra` | `struct` | no | `{}` | More keys for the caller of the verb |

- **Returns** A result that succeeded


</div>


<div class="bx-filter-item" data-n="String padRight( required string text, required numeric width )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String padRight( required string text, required numeric width )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | What to show in a column |
| `width` | `numeric` | yes | &mdash; | How wide the column is |

- **Returns** The text, padded or cut to the width


</div>


<div class="bx-filter-item" data-n="Array verbNames()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array verbNames()`

- **Returns** The names of the verbs, in the order the overview lists them


</div>


<div class="bx-filter-item" data-n="Array groups()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array groups()`

- **Returns** The groups of the overview, in order


</div>


<div class="bx-filter-item" data-n="Array sharedOptions()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array sharedOptions()`

- **Returns** The options every verb accepts, as they appear in help


</div>


<div class="bx-filter-item" data-n="Boolean isVerb( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Boolean isVerb( required string name )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | A verb name |

- **Returns** Whether it is one of the verbs


</div>


<div class="bx-filter-item" data-n="String classOf( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String classOf( required string name )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | A verb name |

- **Returns** The dotted path of its class


</div>


<div class="bx-filter-item" data-n="Struct definitionOf( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct definitionOf( required string name )`

Asks the verb what it is, the first time, and keeps the answer.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | A verb name |

- **Returns** Its meta(), with the defaults filled in


</div>


<div class="bx-filter-item" data-n="Array allDefinitions()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array allDefinitions()`

- **Returns** Every definition, in the order of verbNames()


</div>


<div class="bx-filter-item" data-n="Struct descriptions()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct descriptions()`

- **Returns** { verb name : its description }


</div>


<div class="bx-filter-item" data-n="Array valueOptionsOf( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array valueOptionsOf( required string name )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | A verb name |

- **Returns** The flags of the verb that need a value written as --flag=value


</div>


<div class="bx-filter-item" data-n="Array problemsOf( required struct definition )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array problemsOf( required struct definition )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `definition` | `struct` | yes | &mdash; | What a verb says it is |

- **Returns** Sentences about what is wrong with it; empty when it is fine


</div>


<div class="bx-filter-item" data-n="Array sharedOptions()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array sharedOptions()`

- **Returns** The options every verb accepts, as they appear in help


</div>


<div class="bx-filter-item" data-n="Struct descriptions()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct descriptions()`

- **Returns** { verb name : its description }


</div>


<div class="bx-filter-item" data-n="Array verbNames()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array verbNames()`

- **Returns** The names of the verbs, in the order the overview lists them


</div>


<div class="bx-filter-item" data-n="Array allDefinitions()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array allDefinitions()`

- **Returns** Every definition, in the order of verbNames()


</div>


<div class="bx-filter-item" data-n="Array problemsOf( required struct definition )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array problemsOf( required struct definition )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `definition` | `struct` | yes | &mdash; | What a verb says it is |

- **Returns** Sentences about what is wrong with it; empty when it is fine


</div>


<div class="bx-filter-item" data-n="Array groups()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array groups()`

- **Returns** The groups of the overview, in order


</div>


<div class="bx-filter-item" data-n="String classOf( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String classOf( required string name )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | A verb name |

- **Returns** The dotted path of its class


</div>


<div class="bx-filter-item" data-n="Boolean isVerb( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Boolean isVerb( required string name )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | A verb name |

- **Returns** Whether it is one of the verbs


</div>


<div class="bx-filter-item" data-n="Array valueOptionsOf( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array valueOptionsOf( required string name )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | A verb name |

- **Returns** The flags of the verb that need a value written as --flag=value


</div>


<div class="bx-filter-item" data-n="Struct definitionOf( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct definitionOf( required string name )`

Asks the verb what it is, the first time, and keeps the answer.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | A verb name |

- **Returns** Its meta(), with the defaults filled in


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Struct withDefaults( required struct definition )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct withDefaults( required struct definition )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `definition` | `struct` | yes | &mdash; | What a verb says it is |

- **Returns** The same, with what it left out filled in


</div>


<div class="bx-filter-item" data-n="Struct withDefaults( required struct definition )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct withDefaults( required struct definition )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `definition` | `struct` | yes | &mdash; | What a verb says it is |

- **Returns** The same, with what it left out filled in


</div>



</div>


</div>

