---
title: "ViewCompiler"
summary: "Turns the source of a view template into a plain template that runs the same on BoxLang and MatchBox."
tags: [api, docbox]
---

# ViewCompiler

`core.ViewCompiler` &middot; Class

Turns the source of a view template into a plain template that runs the same on BoxLang and MatchBox.

A view is written with tags such as <bx:panel> and the short attribute forms of the design. The runtimes differ in
what they accept (see the known issues in docs/project/design.md), so the loader compiles the text first:

  - text between tags and comments are removed, so a view never prints anything. Only tags and the body of
    <bx:script> are kept.
  - x-bind:rows="expr" and :rows="expr" become rows="#expr#", which is evaluated on both runtimes.
  - x-on:click="counter.reset" and @click="counter.reset" become onclick="counter.reset", an action name.
  - a handler that is a function, x-on:select="( e ) => store.count++", is moved into a <bx:script> line before the
    tag and the attribute becomes onselect="#bxtuiFn1#". MatchBox cannot take a function inside an attribute.
  - the template starts with one <bx:set> line for each name of the view scope (store, models, context ...), read
    from request.bxtui.scope, because an included template does not see the variables of the class that includes it on MatchBox.

Example:

  text = ViewCompiler::compile( '<bx:button x-on:click="( e ) => 1" :label="store.name" />', [ "store" ] );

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

<div class="bx-filter-item" data-n="Any scopeNames()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any scopeNames()`

The names of the view scope: the variables a compiled template can use. The ViewRenderer fills them, the Baker compiles with them.

- **Returns** An array of names.


</div>


<div class="bx-filter-item" data-n="Any compile( required string source, array names = [] )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any compile( required string source, array names = [] )`

Compile the source of a view.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `source` | `string` | yes | &mdash; | The template text. |
| `names` | `array` | no | `[]` | The names of the view scope that the template can use as variables. |

- **Returns** The text of the plain template.


</div>


<div class="bx-filter-item" data-n="Any tagEnd( required string text, required numeric start )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any tagEnd( required string text, required numeric start )`

The position of the > that ends the tag which starts at a position. A > inside a quoted value does not end it.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The template text. |
| `start` | `numeric` | yes | &mdash; | The position of the <. |

- **Returns** The position of the closing >, or the end of the text.


</div>


<div class="bx-filter-item" data-n="Any rewrite( required string tag, required numeric counter, array names = [] )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any rewrite( required string tag, required numeric counter, array names = [] )`

Rewrite the attributes of one opening tag.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `tag` | `string` | yes | &mdash; | The tag text, from < to >. |
| `counter` | `numeric` | yes | &mdash; | How many handler functions were moved out so far. |
| `names` | `array` | no | `[]` | The names of the view scope. A binding that is a path into one of them stays a binding, see expression(). |

- **Returns** A struct { tag, before, counter }: the new tag, the script line to put before it, and the new count.


</div>


<div class="bx-filter-item" data-n="Any binding( required string name, required string value, required array names )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any binding( required string name, required string value, required array names )`

One bound attribute. A path into the view scope, such as store.cpu or models.counter.count, stays x-bind:name, and
the tag looks it up when it runs (a model gives the result of its method of that name). Any other value is an
expression and becomes name="#value#", which the template evaluates, so it can use the variables of a loop.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The attribute name without the binding prefix. |
| `value` | `string` | yes | &mdash; | The expression as written. |
| `names` | `array` | yes | &mdash; | The names of the view scope. |

- **Returns** The attribute text, with a space in front.


</div>


<div class="bx-filter-item" data-n="Any expression( required string value )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any expression( required string value )`

An attribute value as an interpolated expression: wrapped in # unless it already has them.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `value` | `string` | yes | &mdash; | The expression as written. |

- **Returns** The text to put between the quotes.


</div>


<div class="bx-filter-item" data-n="Any binding( required string name, required string value, required array names )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any binding( required string name, required string value, required array names )`

One bound attribute. A path into the view scope, such as store.cpu or models.counter.count, stays x-bind:name, and
the tag looks it up when it runs (a model gives the result of its method of that name). Any other value is an
expression and becomes name="#value#", which the template evaluates, so it can use the variables of a loop.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The attribute name without the binding prefix. |
| `value` | `string` | yes | &mdash; | The expression as written. |
| `names` | `array` | yes | &mdash; | The names of the view scope. |

- **Returns** The attribute text, with a space in front.


</div>


<div class="bx-filter-item" data-n="Any scopeNames()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any scopeNames()`

The names of the view scope: the variables a compiled template can use. The ViewRenderer fills them, the Baker compiles with them.

- **Returns** An array of names.


</div>


<div class="bx-filter-item" data-n="Any compile( required string source, array names = [] )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any compile( required string source, array names = [] )`

Compile the source of a view.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `source` | `string` | yes | &mdash; | The template text. |
| `names` | `array` | no | `[]` | The names of the view scope that the template can use as variables. |

- **Returns** The text of the plain template.


</div>


<div class="bx-filter-item" data-n="Any expression( required string value )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any expression( required string value )`

An attribute value as an interpolated expression: wrapped in # unless it already has them.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `value` | `string` | yes | &mdash; | The expression as written. |

- **Returns** The text to put between the quotes.


</div>


<div class="bx-filter-item" data-n="Any rewrite( required string tag, required numeric counter, array names = [] )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any rewrite( required string tag, required numeric counter, array names = [] )`

Rewrite the attributes of one opening tag.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `tag` | `string` | yes | &mdash; | The tag text, from < to >. |
| `counter` | `numeric` | yes | &mdash; | How many handler functions were moved out so far. |
| `names` | `array` | no | `[]` | The names of the view scope. A binding that is a path into one of them stays a binding, see expression(). |

- **Returns** A struct { tag, before, counter }: the new tag, the script line to put before it, and the new count.


</div>


<div class="bx-filter-item" data-n="Any tagEnd( required string text, required numeric start )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any tagEnd( required string text, required numeric start )`

The position of the > that ends the tag which starts at a position. A > inside a quoted value does not end it.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The template text. |
| `start` | `numeric` | yes | &mdash; | The position of the <. |

- **Returns** The position of the closing >, or the end of the text.


</div>



</div>


</div>

