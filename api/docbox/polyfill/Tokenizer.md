---
title: "Tokenizer"
summary: "The syntax tokenizer."
tags: [api, docbox]
---

# Tokenizer

`polyfill.Tokenizer` &middot; Class

The syntax tokenizer. One scanner reads the text with a small table per language and gives tokens of a kind: keyword,
type, string, number, comment, operator, function, tag, plain. It is not a parser. It knows comments, strings, numbers,
words, operators and (for html) tags, which is enough to color code in a terminal. Written in BoxLang so it runs on every
runtime without a library.

Languages: boxlang (bx, bxs, bxm, cfml, cfscript), javascript (js, ts, typescript), json, sql, bash (sh, shell), python
(py), java, html (xml), yaml (yml) and text (no coloring).

Example:

  lines = Tokenizer::tokenize( "boxlang", "x = 1 // one" );
  // [ [ { text : "x", kind : "plain" }, { text : " ", kind : "plain" }, { text : "=", kind : "operator" }, ... ] ]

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

<div class="bx-filter-item" data-n="Any languages()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any languages()`

The language names that are known, sorted.

- **Returns** An array of names, without aliases.


</div>


<div class="bx-filter-item" data-n="Any resolve( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any resolve( required string name )`

The canonical language name for a name or alias.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The name as written in a fence or an attribute. |

- **Returns** A name from languages(), "text" when it is not known.


</div>


<div class="bx-filter-item" data-n="Any table( required string language )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any table( required string language )`

The table of one language.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `language` | `string` | yes | &mdash; | The canonical name. |

- **Returns** A struct { keywords, types, line, block, quotes, ci, tags, keys, hash }.


</div>


<div class="bx-filter-item" data-n="Any tokenize( required string language, required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any tokenize( required string language, required string text )`

Split text into lines of tokens.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `language` | `string` | yes | &mdash; | A language name or alias. |
| `text` | `string` | yes | &mdash; | The source text. |

- **Returns** An array with one array of { text, kind } per line.


</div>


<div class="bx-filter-item" data-n="Any scan( required struct spec, required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any scan( required struct spec, required string text )`

The flat token list of a text, line breaks inside tokens.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `spec` | `struct` | yes | &mdash; | The language table. |
| `text` | `string` | yes | &mdash; | The text. |

- **Returns** An array of { text, kind }.


</div>


<div class="bx-filter-item" data-n="Any resolve( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any resolve( required string name )`

The canonical language name for a name or alias.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The name as written in a fence or an attribute. |

- **Returns** A name from languages(), "text" when it is not known.


</div>


<div class="bx-filter-item" data-n="Any scan( required struct spec, required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any scan( required struct spec, required string text )`

The flat token list of a text, line breaks inside tokens.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `spec` | `struct` | yes | &mdash; | The language table. |
| `text` | `string` | yes | &mdash; | The text. |

- **Returns** An array of { text, kind }.


</div>


<div class="bx-filter-item" data-n="Any tokenize( required string language, required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any tokenize( required string language, required string text )`

Split text into lines of tokens.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `language` | `string` | yes | &mdash; | A language name or alias. |
| `text` | `string` | yes | &mdash; | The source text. |

- **Returns** An array with one array of { text, kind } per line.


</div>


<div class="bx-filter-item" data-n="Any table( required string language )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any table( required string language )`

The table of one language.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `language` | `string` | yes | &mdash; | The canonical name. |

- **Returns** A struct { keywords, types, line, block, quotes, ci, tags, keys, hash }.


</div>


<div class="bx-filter-item" data-n="Any languages()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any languages()`

The language names that are known, sorted.

- **Returns** An array of names, without aliases.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any add( required array out, required string text, required string kind )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any add( required array out, required string text, required string kind )`

Add a token, joining it to the one before when they have the same kind.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `out` | `array` | yes | &mdash; | The token list. |
| `text` | `string` | yes | &mdash; | The text. |
| `kind` | `string` | yes | &mdash; | The kind. |


</div>


<div class="bx-filter-item" data-n="Any at( required string source, required numeric pos, required string marker )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any at( required string source, required numeric pos, required string marker )`

Whether a marker is at a position.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `source` | `string` | yes | &mdash; | The text. |
| `pos` | `numeric` | yes | &mdash; | The position. |
| `marker` | `string` | yes | &mdash; | The marker. |

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any startsLine( required struct spec, required string source, required numeric pos )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any startsLine( required struct spec, required string source, required numeric pos )`

Whether a line comment marker of the language is at a position.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `spec` | `struct` | yes | &mdash; | The language table. |
| `source` | `string` | yes | &mdash; | The text. |
| `pos` | `numeric` | yes | &mdash; | The position. |

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any endOfString( required string source, required numeric pos, required string quote, required numeric size )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any endOfString( required string source, required numeric pos, required string quote, required numeric size )`

The position of the last character of a string literal. Backslash escapes the next character. A string ends at the
line break, except in a backtick string.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `source` | `string` | yes | &mdash; | The text. |
| `pos` | `numeric` | yes | &mdash; | The position of the opening quote. |
| `quote` | `string` | yes | &mdash; | The quote character. |
| `size` | `numeric` | yes | &mdash; | The length of the text. |

- **Returns** The position of the closing quote, or the end of the line.


</div>


<div class="bx-filter-item" data-n="Any colonAfter( required string source, required numeric pos, required numeric size )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any colonAfter( required string source, required numeric pos, required numeric size )`

Whether the next non space character is a colon.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `source` | `string` | yes | &mdash; | The text. |
| `pos` | `numeric` | yes | &mdash; | Where to start looking. |
| `size` | `numeric` | yes | &mdash; | The length of the text. |

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any parenAfter( required string source, required numeric pos, required numeric size )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any parenAfter( required string source, required numeric pos, required numeric size )`

Whether the next character is an opening parenthesis.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `source` | `string` | yes | &mdash; | The text. |
| `pos` | `numeric` | yes | &mdash; | Where to look. |
| `size` | `numeric` | yes | &mdash; | The length of the text. |

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any startsLine( required struct spec, required string source, required numeric pos )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any startsLine( required struct spec, required string source, required numeric pos )`

Whether a line comment marker of the language is at a position.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `spec` | `struct` | yes | &mdash; | The language table. |
| `source` | `string` | yes | &mdash; | The text. |
| `pos` | `numeric` | yes | &mdash; | The position. |

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any add( required array out, required string text, required string kind )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any add( required array out, required string text, required string kind )`

Add a token, joining it to the one before when they have the same kind.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `out` | `array` | yes | &mdash; | The token list. |
| `text` | `string` | yes | &mdash; | The text. |
| `kind` | `string` | yes | &mdash; | The kind. |


</div>


<div class="bx-filter-item" data-n="Any at( required string source, required numeric pos, required string marker )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any at( required string source, required numeric pos, required string marker )`

Whether a marker is at a position.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `source` | `string` | yes | &mdash; | The text. |
| `pos` | `numeric` | yes | &mdash; | The position. |
| `marker` | `string` | yes | &mdash; | The marker. |

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any endOfString( required string source, required numeric pos, required string quote, required numeric size )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any endOfString( required string source, required numeric pos, required string quote, required numeric size )`

The position of the last character of a string literal. Backslash escapes the next character. A string ends at the
line break, except in a backtick string.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `source` | `string` | yes | &mdash; | The text. |
| `pos` | `numeric` | yes | &mdash; | The position of the opening quote. |
| `quote` | `string` | yes | &mdash; | The quote character. |
| `size` | `numeric` | yes | &mdash; | The length of the text. |

- **Returns** The position of the closing quote, or the end of the line.


</div>


<div class="bx-filter-item" data-n="Any parenAfter( required string source, required numeric pos, required numeric size )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any parenAfter( required string source, required numeric pos, required numeric size )`

Whether the next character is an opening parenthesis.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `source` | `string` | yes | &mdash; | The text. |
| `pos` | `numeric` | yes | &mdash; | Where to look. |
| `size` | `numeric` | yes | &mdash; | The length of the text. |

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any colonAfter( required string source, required numeric pos, required numeric size )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any colonAfter( required string source, required numeric pos, required numeric size )`

Whether the next non space character is a colon.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `source` | `string` | yes | &mdash; | The text. |
| `pos` | `numeric` | yes | &mdash; | Where to start looking. |
| `size` | `numeric` | yes | &mdash; | The length of the text. |

- **Returns** True or false.


</div>



</div>


</div>

