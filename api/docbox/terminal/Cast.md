---
title: "Cast"
summary: "Writes and checks asciicast v2 files (https://docs.asciinema.org/manual/asciicast/v2/), the format of asciinema and of most web players."
tags: [api, docbox]
---

# Cast

`terminal.Cast` &middot; Class

Writes and checks asciicast v2 files (https://docs.asciinema.org/manual/asciicast/v2/), the format of asciinema and of
most web players. A cast is a header line of JSON and then one line for each event, [ seconds, "o", text ], where the text is
what the program wrote to the terminal.

Cast turns a list of screens into a cast: the first event clears the screen and draws every row, each later event moves
the cursor to the rows that changed and redraws only those. The player does not need to know anything about bx-tui.

  var frames = [ { t : 0, rows : [ "first row", "second row" ] }, { t : 800, rows : [ "first row", "changed" ] } ];
  fileWrite( "demo.cast", Cast::build( 40, 2, frames, { title : "demo" } ), "utf-8" );
  var problems = Cast::check( fileRead( "demo.cast", "utf-8" ) );   // an empty array when it is valid

The same file is read by bin/cast2gif.py, which turns it into an animated GIF.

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

<div class="bx-filter-item" data-n="Any kinds()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any kinds()`

The event kinds asciicast v2 knows: output, input, marker, resize and exit.

- **Returns** An array of one letter names.


</div>


<div class="bx-filter-item" data-n="Any escape( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any escape( required string text )`

Escapes text for a JSON string: the backslash, the quote and the control characters that can be in screen text.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |

- **Returns** The text without quotes around it.


</div>


<div class="bx-filter-item" data-n="Any seconds( required numeric milliseconds )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any seconds( required numeric milliseconds )`

Milliseconds as the seconds of a cast, always with three decimals.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `milliseconds` | `numeric` | yes | &mdash; | The time. |

- **Returns** Text such as 1.050.


</div>


<div class="bx-filter-item" data-n="Any header( required numeric cols, required numeric rows, struct meta = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any header( required numeric cols, required numeric rows, struct meta = {} )`

The header line of a cast.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `cols` | `numeric` | yes | &mdash; | The width of the terminal. |
| `rows` | `numeric` | yes | &mdash; | The height of the terminal. |
| `meta` | `struct` | no | `{}` | Optional struct: title (text) and idleLimit (seconds a player may cap a pause at). |

- **Returns** One line of JSON.


</div>


<div class="bx-filter-item" data-n="Any frameData( required array rows, required array previous )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any frameData( required array rows, required array previous )`

What to write so a terminal that shows the previous rows shows these ones. Without previous rows it hides the cursor,
clears the screen and draws every row, otherwise it moves to each changed row and draws it whole.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `rows` | `array` | yes | &mdash; | The rows now: each a line of text with colour escapes, as wide as the screen. |
| `previous` | `array` | yes | &mdash; | The rows on the screen now, or an empty array for a blank screen. |

- **Returns** The text, empty when nothing changed.


</div>


<div class="bx-filter-item" data-n="Any build( required numeric cols, required numeric rows, required array frames, struct meta = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any build( required numeric cols, required numeric rows, required array frames, struct meta = {} )`

Builds a cast.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `cols` | `numeric` | yes | &mdash; | The width of the terminal. |
| `rows` | `numeric` | yes | &mdash; | The height of the terminal. |
| `frames` | `array` | yes | &mdash; | An array of structs { t, rows }: the time in milliseconds, which must not go back, and the rows to show. |
| `meta` | `struct` | no | `{}` | Optional struct for the header: title, idleLimit. |

- **Returns** The text of the file, ending in a newline.


</div>


<div class="bx-filter-item" data-n="Any parse( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any parse( required string text )`

Reads a cast.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text of the file. |

- **Returns** A struct { header, events } where an event is { time, kind, data }.


</div>


<div class="bx-filter-item" data-n="Any check( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any check( required string text )`

Checks a cast against asciicast v2: a header with version 2 and a size, then events that are arrays of a time, a kind
and a text, with times that never go back.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text of the file. |

- **Returns** An array of problems, empty when the cast is valid.


</div>


<div class="bx-filter-item" data-n="Any kinds()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any kinds()`

The event kinds asciicast v2 knows: output, input, marker, resize and exit.

- **Returns** An array of one letter names.


</div>


<div class="bx-filter-item" data-n="Any seconds( required numeric milliseconds )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any seconds( required numeric milliseconds )`

Milliseconds as the seconds of a cast, always with three decimals.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `milliseconds` | `numeric` | yes | &mdash; | The time. |

- **Returns** Text such as 1.050.


</div>


<div class="bx-filter-item" data-n="Any frameData( required array rows, required array previous )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any frameData( required array rows, required array previous )`

What to write so a terminal that shows the previous rows shows these ones. Without previous rows it hides the cursor,
clears the screen and draws every row, otherwise it moves to each changed row and draws it whole.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `rows` | `array` | yes | &mdash; | The rows now: each a line of text with colour escapes, as wide as the screen. |
| `previous` | `array` | yes | &mdash; | The rows on the screen now, or an empty array for a blank screen. |

- **Returns** The text, empty when nothing changed.


</div>


<div class="bx-filter-item" data-n="Any escape( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any escape( required string text )`

Escapes text for a JSON string: the backslash, the quote and the control characters that can be in screen text.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |

- **Returns** The text without quotes around it.


</div>


<div class="bx-filter-item" data-n="Any parse( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any parse( required string text )`

Reads a cast.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text of the file. |

- **Returns** A struct { header, events } where an event is { time, kind, data }.


</div>


<div class="bx-filter-item" data-n="Any check( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any check( required string text )`

Checks a cast against asciicast v2: a header with version 2 and a size, then events that are arrays of a time, a kind
and a text, with times that never go back.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text of the file. |

- **Returns** An array of problems, empty when the cast is valid.


</div>


<div class="bx-filter-item" data-n="Any build( required numeric cols, required numeric rows, required array frames, struct meta = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any build( required numeric cols, required numeric rows, required array frames, struct meta = {} )`

Builds a cast.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `cols` | `numeric` | yes | &mdash; | The width of the terminal. |
| `rows` | `numeric` | yes | &mdash; | The height of the terminal. |
| `frames` | `array` | yes | &mdash; | An array of structs { t, rows }: the time in milliseconds, which must not go back, and the rows to show. |
| `meta` | `struct` | no | `{}` | Optional struct for the header: title, idleLimit. |

- **Returns** The text of the file, ending in a newline.


</div>


<div class="bx-filter-item" data-n="Any header( required numeric cols, required numeric rows, struct meta = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any header( required numeric cols, required numeric rows, struct meta = {} )`

The header line of a cast.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `cols` | `numeric` | yes | &mdash; | The width of the terminal. |
| `rows` | `numeric` | yes | &mdash; | The height of the terminal. |
| `meta` | `struct` | no | `{}` | Optional struct: title (text) and idleLimit (seconds a player may cap a pause at). |

- **Returns** One line of JSON.


</div>



</div>


</div>

