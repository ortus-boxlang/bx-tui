---
title: "Inline"
summary: "The inline part of Markdown: `code`, **bold**, __bold__, *italic*, _italic_ and `[text](url)`."
tags: [api, docbox]
---

# Inline

`polyfill.Inline` &middot; Class

The inline part of Markdown: `code`, **bold**, __bold__, *italic*, _italic_ and `[text](url)`. It turns a line of text into
spans. A span is { text, styles } where styles is an array of theme token names such as "md.bold".

Example:

  Inline::parse( "a **b** c" );   // [ { text : "a ", styles : [] }, { text : "b", styles : [ "md.bold" ] }, ... ]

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

<div class="bx-filter-item" data-n="Any parse( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any parse( required string text )`

Parse a line into spans.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The line. |

- **Returns** An array of spans.


</div>


<div class="bx-filter-item" data-n="Any parse( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any parse( required string text )`

Parse a line into spans.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The line. |

- **Returns** An array of spans.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any nest( required array spans, required string text, required string style )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any nest( required array spans, required string text, required string style )`

Add the spans of an inner text with one more style on each.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `spans` | `array` | yes | &mdash; | The span list. |
| `text` | `string` | yes | &mdash; | The inner text. |
| `style` | `string` | yes | &mdash; | The style token to add. |


</div>


<div class="bx-filter-item" data-n="Any flush( required array spans, required string plain )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any flush( required array spans, required string plain )`

Add pending plain text as a span.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `spans` | `array` | yes | &mdash; | The span list. |
| `plain` | `string` | yes | &mdash; | The text, ignored when empty. |


</div>


<div class="bx-filter-item" data-n="Any flush( required array spans, required string plain )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any flush( required array spans, required string plain )`

Add pending plain text as a span.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `spans` | `array` | yes | &mdash; | The span list. |
| `plain` | `string` | yes | &mdash; | The text, ignored when empty. |


</div>


<div class="bx-filter-item" data-n="Any nest( required array spans, required string text, required string style )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any nest( required array spans, required string text, required string style )`

Add the spans of an inner text with one more style on each.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `spans` | `array` | yes | &mdash; | The span list. |
| `text` | `string` | yes | &mdash; | The inner text. |
| `style` | `string` | yes | &mdash; | The style token to add. |


</div>



</div>


</div>

