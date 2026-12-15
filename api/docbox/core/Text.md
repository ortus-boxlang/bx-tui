---
title: "Text"
summary: "Terminal text measurement."
tags: [api, docbox]
---

# Text

`core.Text` &middot; Class

Terminal text measurement. Splits a string into the cells it takes on screen, and measures how many columns that is.

A terminal shows most characters in one column, wide characters such as Chinese and emoji in two,
and combining marks in none because they attach to the character before them. Text knows these rules from a
fixed table of ranges, so BoxLang and MatchBox always agree.

BoxLang reads a character outside the Basic Multilingual Plane, such as an emoji, as two UTF-16 units, and
MatchBox reads it as one code point. graphemes() accepts both, so both runtimes give the same cells.

Example:

  Text::width( "a世" );        // 3
  Text::graphemes( "a世" );    // [ { symbol : "a", width : 1 }, { symbol : "世", width : 2 } ]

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

<div class="bx-filter-item" data-n="Any charWidth( required numeric codePoint )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any charWidth( required numeric codePoint )`

The display width of one code point.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `codePoint` | `numeric` | yes | &mdash; | The Unicode code point, such as 97 for a. |

- **Returns** 0 for a control character or a combining mark, 2 for a wide character, and 1 for everything else.


</div>


<div class="bx-filter-item" data-n="Any zeroWidthRanges()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any zeroWidthRanges()`

The code point ranges that take no column: combining marks, joiners, variation selectors and similar.

- **Returns** An array of two item arrays, each holding the first and the last code point of a range.


</div>


<div class="bx-filter-item" data-n="Any wideRanges()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any wideRanges()`

The code point ranges that take two columns: East Asian wide characters and emoji.

- **Returns** An array of two item arrays, each holding the first and the last code point of a range.


</div>


<div class="bx-filter-item" data-n="Any graphemes( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any graphemes( required string text )`

Split text into the cells it takes on screen.

A zero width mark joins the symbol before it. A joiner (U+200D) also joins the next character,
and U+FE0F (emoji presentation) makes a one column symbol two columns wide.
Control characters such as newline and tab are dropped.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text to split. |

- **Returns** An array of structs, each with a symbol (the characters of one grapheme) and a width (1 or 2).


</div>


<div class="bx-filter-item" data-n="Any segments( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any segments( required string text )`

graphemes(), kept for the texts split before. The screen draws the same texts every frame, so this splits each once.
The array is shared: read it, do not change it. Call graphemes() for an array of your own.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text to split. |

- **Returns** An array of structs { symbol, width }, as graphemes() gives.


</div>


<div class="bx-filter-item" data-n="Any width( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any width( required string text )`

The total display width of some text, in columns.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text to measure. Control characters count as 0. |

- **Returns** The number of columns the text takes.


</div>


<div class="bx-filter-item" data-n="Any isPlainAscii( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any isPlainAscii( required string text )`

Whether a text is only printable ASCII (space to tilde). Such text takes one column a character, so it needs no
table lookups.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |

- **Returns** True when every character is printable ASCII. True for an empty text.


</div>


<div class="bx-filter-item" data-n="Any isNarrow( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any isNarrow( required string text )`

Whether a text is only printable ASCII, box drawing, block elements (U+2580 to U+259F) and braille (U+2800 to
U+28FF): the characters of borders, bars and graphs, which change on every frame. Each is one code point and one
column, so such text needs no table lookups and no grapheme rules.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |

- **Returns** True when every character is one of those. True for an empty text.


</div>


<div class="bx-filter-item" data-n="Any charWidth( required numeric codePoint )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any charWidth( required numeric codePoint )`

The display width of one code point.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `codePoint` | `numeric` | yes | &mdash; | The Unicode code point, such as 97 for a. |

- **Returns** 0 for a control character or a combining mark, 2 for a wide character, and 1 for everything else.


</div>


<div class="bx-filter-item" data-n="Any zeroWidthRanges()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any zeroWidthRanges()`

The code point ranges that take no column: combining marks, joiners, variation selectors and similar.

- **Returns** An array of two item arrays, each holding the first and the last code point of a range.


</div>


<div class="bx-filter-item" data-n="Any isNarrow( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any isNarrow( required string text )`

Whether a text is only printable ASCII, box drawing, block elements (U+2580 to U+259F) and braille (U+2800 to
U+28FF): the characters of borders, bars and graphs, which change on every frame. Each is one code point and one
column, so such text needs no table lookups and no grapheme rules.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |

- **Returns** True when every character is one of those. True for an empty text.


</div>


<div class="bx-filter-item" data-n="Any segments( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any segments( required string text )`

graphemes(), kept for the texts split before. The screen draws the same texts every frame, so this splits each once.
The array is shared: read it, do not change it. Call graphemes() for an array of your own.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text to split. |

- **Returns** An array of structs { symbol, width }, as graphemes() gives.


</div>


<div class="bx-filter-item" data-n="Any isPlainAscii( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any isPlainAscii( required string text )`

Whether a text is only printable ASCII (space to tilde). Such text takes one column a character, so it needs no
table lookups.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text. |

- **Returns** True when every character is printable ASCII. True for an empty text.


</div>


<div class="bx-filter-item" data-n="Any graphemes( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any graphemes( required string text )`

Split text into the cells it takes on screen.

A zero width mark joins the symbol before it. A joiner (U+200D) also joins the next character,
and U+FE0F (emoji presentation) makes a one column symbol two columns wide.
Control characters such as newline and tab are dropped.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text to split. |

- **Returns** An array of structs, each with a symbol (the characters of one grapheme) and a width (1 or 2).


</div>


<div class="bx-filter-item" data-n="Any width( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any width( required string text )`

The total display width of some text, in columns.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text to measure. Control characters count as 0. |

- **Returns** The number of columns the text takes.


</div>


<div class="bx-filter-item" data-n="Any wideRanges()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any wideRanges()`

The code point ranges that take two columns: East Asian wide characters and emoji.

- **Returns** An array of two item arrays, each holding the first and the last code point of a range.


</div>



</div>


</div>

