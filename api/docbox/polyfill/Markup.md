---
title: "Markup"
summary: "Markdown blocks laid out as rows of styled spans for a given width."
tags: [api, docbox]
---

# Markup

`polyfill.Markup` &middot; Class

Markdown blocks laid out as rows of styled spans for a given width. It handles headings, paragraphs, bullet and numbered
lists, block quotes, fenced code (colored by the Tokenizer), horizontal rules, tables and the inline marks of Inline.
A table is a header line, a delimiter line (---, :---, ---:, :---:) and rows, drawn as a box of + - and | with the
alignment of the delimiter line. Html is not interpreted and shows as text.

A row is an array of spans { text, styles }. A style is a theme token name: "md.h1", "md.bold", "syntax.keyword" and so on.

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

<div class="bx-filter-item" data-n="Any rows( required string text, required numeric width, boolean wrap = true )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any rows( required string text, required numeric width, boolean wrap = true )`

Lay out Markdown text as rows.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The Markdown source. |
| `width` | `numeric` | yes | &mdash; | The columns available. |
| `wrap` | `boolean` | no | `true` | Whether to wrap long lines. Without it lines are cut by the view. |

- **Returns** An array of rows.


</div>


<div class="bx-filter-item" data-n="Any rows( required string text, required numeric width, boolean wrap = true )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any rows( required string text, required numeric width, boolean wrap = true )`

Lay out Markdown text as rows.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The Markdown source. |
| `width` | `numeric` | yes | &mdash; | The columns available. |
| `wrap` | `boolean` | no | `true` | Whether to wrap long lines. Without it lines are cut by the view. |

- **Returns** An array of rows.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any isDelimiter( required string line, required array header )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any isDelimiter( required string line, required array header )`

Whether a line is the delimiter line of a table whose header has the given cells.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `line` | `string` | yes | &mdash; | The line after the header. |
| `header` | `array` | yes | &mdash; | The header cells. |

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any splitCells( required string line )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any splitCells( required string line )`

Split a table line into its cells. A leading and a trailing pipe are optional, and \| is a pipe in a cell.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `line` | `string` | yes | &mdash; | The line. |

- **Returns** An array of cell texts, trimmed.


</div>


<div class="bx-filter-item" data-n="Any table( required array rows, required array header, required array aligns, required array body, required numeric width, required boolean wrap )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any table( required array rows, required array header, required array aligns, required array body, required numeric width, required boolean wrap )`

Lay a table out as rows of a box.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `rows` | `array` | yes | &mdash; | The rows to add to. |
| `header` | `array` | yes | &mdash; | The header cells. |
| `aligns` | `array` | yes | &mdash; | The alignment of each column: left, right or center. |
| `body` | `array` | yes | &mdash; | An array of rows, each an array of cell texts. |
| `width` | `numeric` | yes | &mdash; | The columns available. |
| `wrap` | `boolean` | yes | &mdash; | Whether a cell wraps. Without it a long cell is cut. |


</div>


<div class="bx-filter-item" data-n="Any sum( required array widths, required numeric count )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any sum( required array widths, required numeric count )`

The sum of the first columns of a list of widths.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `widths` | `array` | yes | &mdash; | The widths. |
| `count` | `numeric` | yes | &mdash; | How many to add. |

- **Returns** The sum.


</div>


<div class="bx-filter-item" data-n="Any spansWidth( required array spans )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any spansWidth( required array spans )`

The columns spans take.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `spans` | `array` | yes | &mdash; | The spans. |

- **Returns** The width.


</div>


<div class="bx-filter-item" data-n="Any clipSpans( required array spans, required numeric width )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any clipSpans( required array spans, required numeric width )`

Cut spans to a width.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `spans` | `array` | yes | &mdash; | The spans. |
| `width` | `numeric` | yes | &mdash; | The columns. |

- **Returns** New spans.


</div>


<div class="bx-filter-item" data-n="Any close( required array rows, required string paragraph, required numeric width, required boolean wrap, required string first, required string next )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any close( required array rows, required string paragraph, required numeric width, required boolean wrap, required string first, required string next )`

Finish a paragraph: lay it out and add a blank row after it.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `rows` | `array` | yes | &mdash; | The rows so far. |
| `paragraph` | `string` | yes | &mdash; | The joined text, ignored when empty. |
| `width` | `numeric` | yes | &mdash; | The columns. |
| `wrap` | `boolean` | yes | &mdash; | Whether to wrap. |
| `first` | `string` | yes | &mdash; | The prefix of the first row. |
| `next` | `string` | yes | &mdash; | The prefix of the other rows. |


</div>


<div class="bx-filter-item" data-n="Any styled( required array spans, required string style )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any styled( required array spans, required string style )`

Add one more style to every span.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `spans` | `array` | yes | &mdash; | The spans. |
| `style` | `string` | yes | &mdash; | The style token. |

- **Returns** New spans.


</div>


<div class="bx-filter-item" data-n="Any flow( required array rows, required array spans, required numeric width, required boolean wrap, required string first, required string next )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any flow( required array rows, required array spans, required numeric width, required boolean wrap, required string first, required string next )`

Lay spans out in rows no wider than the width, breaking at spaces.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `rows` | `array` | yes | &mdash; | The rows to add to. |
| `spans` | `array` | yes | &mdash; | The spans. |
| `width` | `numeric` | yes | &mdash; | The columns. |
| `wrap` | `boolean` | yes | &mdash; | Whether to wrap. Without it the whole text is one row. |
| `first` | `string` | yes | &mdash; | The prefix of the first row. |
| `next` | `string` | yes | &mdash; | The prefix of later rows. |


</div>


<div class="bx-filter-item" data-n="Any isDelimiter( required string line, required array header )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any isDelimiter( required string line, required array header )`

Whether a line is the delimiter line of a table whose header has the given cells.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `line` | `string` | yes | &mdash; | The line after the header. |
| `header` | `array` | yes | &mdash; | The header cells. |

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any splitCells( required string line )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any splitCells( required string line )`

Split a table line into its cells. A leading and a trailing pipe are optional, and \| is a pipe in a cell.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `line` | `string` | yes | &mdash; | The line. |

- **Returns** An array of cell texts, trimmed.


</div>


<div class="bx-filter-item" data-n="Any sum( required array widths, required numeric count )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any sum( required array widths, required numeric count )`

The sum of the first columns of a list of widths.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `widths` | `array` | yes | &mdash; | The widths. |
| `count` | `numeric` | yes | &mdash; | How many to add. |

- **Returns** The sum.


</div>


<div class="bx-filter-item" data-n="Any styled( required array spans, required string style )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any styled( required array spans, required string style )`

Add one more style to every span.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `spans` | `array` | yes | &mdash; | The spans. |
| `style` | `string` | yes | &mdash; | The style token. |

- **Returns** New spans.


</div>


<div class="bx-filter-item" data-n="Any clipSpans( required array spans, required numeric width )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any clipSpans( required array spans, required numeric width )`

Cut spans to a width.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `spans` | `array` | yes | &mdash; | The spans. |
| `width` | `numeric` | yes | &mdash; | The columns. |

- **Returns** New spans.


</div>


<div class="bx-filter-item" data-n="Any spansWidth( required array spans )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any spansWidth( required array spans )`

The columns spans take.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `spans` | `array` | yes | &mdash; | The spans. |

- **Returns** The width.


</div>


<div class="bx-filter-item" data-n="Any close( required array rows, required string paragraph, required numeric width, required boolean wrap, required string first, required string next )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any close( required array rows, required string paragraph, required numeric width, required boolean wrap, required string first, required string next )`

Finish a paragraph: lay it out and add a blank row after it.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `rows` | `array` | yes | &mdash; | The rows so far. |
| `paragraph` | `string` | yes | &mdash; | The joined text, ignored when empty. |
| `width` | `numeric` | yes | &mdash; | The columns. |
| `wrap` | `boolean` | yes | &mdash; | Whether to wrap. |
| `first` | `string` | yes | &mdash; | The prefix of the first row. |
| `next` | `string` | yes | &mdash; | The prefix of the other rows. |


</div>


<div class="bx-filter-item" data-n="Any table( required array rows, required array header, required array aligns, required array body, required numeric width, required boolean wrap )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any table( required array rows, required array header, required array aligns, required array body, required numeric width, required boolean wrap )`

Lay a table out as rows of a box.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `rows` | `array` | yes | &mdash; | The rows to add to. |
| `header` | `array` | yes | &mdash; | The header cells. |
| `aligns` | `array` | yes | &mdash; | The alignment of each column: left, right or center. |
| `body` | `array` | yes | &mdash; | An array of rows, each an array of cell texts. |
| `width` | `numeric` | yes | &mdash; | The columns available. |
| `wrap` | `boolean` | yes | &mdash; | Whether a cell wraps. Without it a long cell is cut. |


</div>


<div class="bx-filter-item" data-n="Any flow( required array rows, required array spans, required numeric width, required boolean wrap, required string first, required string next )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any flow( required array rows, required array spans, required numeric width, required boolean wrap, required string first, required string next )`

Lay spans out in rows no wider than the width, breaking at spaces.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `rows` | `array` | yes | &mdash; | The rows to add to. |
| `spans` | `array` | yes | &mdash; | The spans. |
| `width` | `numeric` | yes | &mdash; | The columns. |
| `wrap` | `boolean` | yes | &mdash; | Whether to wrap. Without it the whole text is one row. |
| `first` | `string` | yes | &mdash; | The prefix of the first row. |
| `next` | `string` | yes | &mdash; | The prefix of later rows. |


</div>



</div>


</div>

