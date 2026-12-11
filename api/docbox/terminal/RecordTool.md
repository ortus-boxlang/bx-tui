---
title: "RecordTool"
summary: "The logic of the bxtui-record command line tool (bin/bxtui-record.bxs): record a program in a pseudo-terminal, print the screen of a recording at given times, and print facts about a recording."
tags: [api, docbox]
---

# RecordTool

`terminal.RecordTool` &middot; Class

The logic of the bxtui-record command line tool (bin/bxtui-record.bxs): record a program in a pseudo-terminal,
print the screen of a recording at given times, and print facts about a recording. The script only passes its
arguments here, so every command is testable without a process.

Commands:

  record --out FILE [--cols N] [--rows N] [--keys TEXT] [--script FILE] [--timeout MS] [--step MS] -- COMMAND ARGS
  record --out FILE ... --shell COMMAND LINE
  frames FILE [--at 0,500,1200] [--format text|ansi|json]
  info FILE

Example:

  code = RecordTool::run( [ "info", "session.rec" ], ( text ) => println( text ) );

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

<div class="bx-filter-item" data-n="Any run( required array args, any writer )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any run( required array args, any writer )`

Run a command.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `args` | `array` | yes | &mdash; | The arguments after the script name, an array of strings. |
| `writer` | `any` | no | &mdash; | A function that takes a line of text and shows it. Defaults to println. |

- **Returns** The exit code: 0 for success, 1 for a bad call or file, 2 when no pseudo-terminal can be opened, 3 when
        the recorded program ran out of time.


</div>


<div class="bx-filter-item" data-n="Any usage()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any usage()`

The help text.

- **Returns** The lines joined by newlines.


</div>


<div class="bx-filter-item" data-n="Any parse( required array args )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any parse( required array args )`

Split the arguments into a command, flags, positional values and the program to record. A leading script path
(BoxLang passes it as the first argument) is dropped. --shell takes the rest of the arguments as one command line for sh -c.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `args` | `array` | yes | &mdash; | The arguments. |

- **Returns** A struct { command, flags, positionals, program, error }.


</div>


<div class="bx-filter-item" data-n="Any unescape( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any unescape( required string text )`

Turn the escapes of a keys text into characters: \r, \n, \t, \e (escape), \s (space), \\ and \xNN.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text as typed on the command line. |

- **Returns** The characters to send.


</div>


<div class="bx-filter-item" data-n="Any keyText( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any keyText( required string name )`

The characters of a named key: enter, tab, esc, bs, space, up, down, left, right, home, end, pgup, pgdn, or ctrl+a to ctrl+z.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The key name. |

- **Returns** The characters.
- **@throws** InvalidKey When the name is not known.


</div>


<div class="bx-filter-item" data-n="Any steps( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any steps( required string text )`

Read a keys script into steps. Each line is wait MS, keys TEXT (with escapes), key NAME or a comment starting with #.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The script. |

- **Returns** An array of { at, text }, the time in milliseconds from the start of the script and the characters to send.
- **@throws** InvalidScript When a line is not one of those.


</div>


<div class="bx-filter-item" data-n="Any usage()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any usage()`

The help text.

- **Returns** The lines joined by newlines.


</div>


<div class="bx-filter-item" data-n="Any run( required array args, any writer )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any run( required array args, any writer )`

Run a command.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `args` | `array` | yes | &mdash; | The arguments after the script name, an array of strings. |
| `writer` | `any` | no | &mdash; | A function that takes a line of text and shows it. Defaults to println. |

- **Returns** The exit code: 0 for success, 1 for a bad call or file, 2 when no pseudo-terminal can be opened, 3 when
        the recorded program ran out of time.


</div>


<div class="bx-filter-item" data-n="Any unescape( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any unescape( required string text )`

Turn the escapes of a keys text into characters: \r, \n, \t, \e (escape), \s (space), \\ and \xNN.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text as typed on the command line. |

- **Returns** The characters to send.


</div>


<div class="bx-filter-item" data-n="Any parse( required array args )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any parse( required array args )`

Split the arguments into a command, flags, positional values and the program to record. A leading script path
(BoxLang passes it as the first argument) is dropped. --shell takes the rest of the arguments as one command line for sh -c.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `args` | `array` | yes | &mdash; | The arguments. |

- **Returns** A struct { command, flags, positionals, program, error }.


</div>


<div class="bx-filter-item" data-n="Any steps( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any steps( required string text )`

Read a keys script into steps. Each line is wait MS, keys TEXT (with escapes), key NAME or a comment starting with #.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The script. |

- **Returns** An array of { at, text }, the time in milliseconds from the start of the script and the characters to send.
- **@throws** InvalidScript When a line is not one of those.


</div>


<div class="bx-filter-item" data-n="Any keyText( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any keyText( required string name )`

The characters of a named key: enter, tab, esc, bs, space, up, down, left, right, home, end, pgup, pgdn, or ctrl+a to ctrl+z.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The key name. |

- **Returns** The characters.
- **@throws** InvalidKey When the name is not known.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any valueFlags()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any valueFlags()`

The flags that take a value.

- **Returns** An array of flag names.


</div>


<div class="bx-filter-item" data-n="Any record( required struct parsed, required Any say )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any record( required struct parsed, required Any say )`

The record command.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `parsed` | `struct` | yes | &mdash; | The parsed arguments. |
| `say` | `Any` | yes | &mdash; | The writer. |

- **Returns** The exit code.


</div>


<div class="bx-filter-item" data-n="Any frames( required struct parsed, required Any say )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any frames( required struct parsed, required Any say )`

The frames command.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `parsed` | `struct` | yes | &mdash; | The parsed arguments. |
| `say` | `Any` | yes | &mdash; | The writer. |

- **Returns** The exit code.


</div>


<div class="bx-filter-item" data-n="Any info( required struct parsed, required Any say )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any info( required struct parsed, required Any say )`

The info command.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `parsed` | `struct` | yes | &mdash; | The parsed arguments. |
| `say` | `Any` | yes | &mdash; | The writer. |

- **Returns** The exit code.


</div>


<div class="bx-filter-item" data-n="Any open( required struct parsed, required Any say )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any open( required struct parsed, required Any say )`

Load the recording named by the first positional argument.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `parsed` | `struct` | yes | &mdash; | The parsed arguments. |
| `say` | `Any` | yes | &mdash; | The writer, told when the file cannot be read. |

- **Returns** The Recording, or null after telling why not.


</div>


<div class="bx-filter-item" data-n="Any frameJson( required Any emu, required numeric time )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any frameJson( required Any emu, required numeric time )`

One frame as a line of JSON: the time, the size, the cursor and the cells. A cell is [ symbol, foreground, background, flags ];
a color is a hex string, a color name, ansi:N for a palette index, or an empty string for none, and flags is a list such as bold,underline.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `emu` | `Any` | yes | &mdash; | The Emulator. |
| `time` | `numeric` | yes | &mdash; | The time of the frame. |

- **Returns** One line of JSON.


</div>


<div class="bx-filter-item" data-n="Any colorText( required Any color )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any colorText( required Any color )`

A color as text for the JSON frames.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `color` | `Any` | yes | &mdash; | The Color. |

- **Returns** A hex string, a color name, ansi:N or an empty string.


</div>


<div class="bx-filter-item" data-n="Any record( required struct parsed, required Any say )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any record( required struct parsed, required Any say )`

The record command.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `parsed` | `struct` | yes | &mdash; | The parsed arguments. |
| `say` | `Any` | yes | &mdash; | The writer. |

- **Returns** The exit code.


</div>


<div class="bx-filter-item" data-n="Any frameJson( required Any emu, required numeric time )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any frameJson( required Any emu, required numeric time )`

One frame as a line of JSON: the time, the size, the cursor and the cells. A cell is [ symbol, foreground, background, flags ];
a color is a hex string, a color name, ansi:N for a palette index, or an empty string for none, and flags is a list such as bold,underline.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `emu` | `Any` | yes | &mdash; | The Emulator. |
| `time` | `numeric` | yes | &mdash; | The time of the frame. |

- **Returns** One line of JSON.


</div>


<div class="bx-filter-item" data-n="Any valueFlags()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any valueFlags()`

The flags that take a value.

- **Returns** An array of flag names.


</div>


<div class="bx-filter-item" data-n="Any info( required struct parsed, required Any say )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any info( required struct parsed, required Any say )`

The info command.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `parsed` | `struct` | yes | &mdash; | The parsed arguments. |
| `say` | `Any` | yes | &mdash; | The writer. |

- **Returns** The exit code.


</div>


<div class="bx-filter-item" data-n="Any frames( required struct parsed, required Any say )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any frames( required struct parsed, required Any say )`

The frames command.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `parsed` | `struct` | yes | &mdash; | The parsed arguments. |
| `say` | `Any` | yes | &mdash; | The writer. |

- **Returns** The exit code.


</div>


<div class="bx-filter-item" data-n="Any colorText( required Any color )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any colorText( required Any color )`

A color as text for the JSON frames.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `color` | `Any` | yes | &mdash; | The Color. |

- **Returns** A hex string, a color name, ansi:N or an empty string.


</div>


<div class="bx-filter-item" data-n="Any open( required struct parsed, required Any say )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any open( required struct parsed, required Any say )`

Load the recording named by the first positional argument.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `parsed` | `struct` | yes | &mdash; | The parsed arguments. |
| `say` | `Any` | yes | &mdash; | The writer, told when the file cannot be read. |

- **Returns** The Recording, or null after telling why not.


</div>



</div>


</div>

