---
title: "Elements"
summary: "The element tree that component tags build."
tags: [api, docbox]
---

# Elements

`core.Elements` &middot; Class

The element tree that component tags build. A tag such as <bx:panel> makes an element, and the closest
container tag around it (window, row, panel or table) collects it in its dataCollection. The root, the window, hands
the finished tree to Renderer.

An element is a plain struct { type, attributes, children }, plus an id once Interaction or Elements::assignIds has seen it. The type is the name of a control, see Controls.

Attribute forms: x-bind:rows or :rows is the value of rows, x-on:click or @click is the handler onclick (an action name or a closure). See normalize().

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

<div class="bx-filter-item" data-n="Any make( required string type, struct attributes = {}, array children = [] )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any make( required string type, struct attributes = {}, array children = [] )`

Make an element.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `type` | `string` | yes | &mdash; | The control name, such as "panel" or "button". |
| `attributes` | `struct` | no | `{}` | The tag attributes as written. |
| `children` | `array` | no | `[]` | The child elements, in order. |

- **Returns** The element struct.


</div>


<div class="bx-filter-item" data-n="Any normalize( required struct attributes )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any normalize( required struct attributes )`

Bring attribute names to one form. An event attribute written x-on:click or @click becomes onclick, so a handler is
always found as attributes.onclick. A binding written x-bind:rows or :rows becomes rows, and when its value is a
string it is looked up in the view scope (see lookup()). Other attributes stay as they are. A view template
compiled by ViewCompiler already has these forms, so this matters for tags written outside a view.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `attributes` | `struct` | yes | &mdash; | The attributes as written. |

- **Returns** A new struct with the plain names.


</div>


<div class="bx-filter-item" data-n="Any lookup( required string path )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any lookup( required string path )`

Look a dotted path up in the view scope that the renderer keeps in request.bxtui.scope, such as store.cpu or
models.counter.count. A struct gives its key, a model gives the result of the method of that name. A path that does
not lead anywhere gives the text back, so a plain string attribute survives.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `path` | `string` | yes | &mdash; | The text of a binding. |

- **Returns** The value, or the text.


</div>


<div class="bx-filter-item" data-n="Any tagNames()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any tagNames()`

The tag names a container may have: every control name and alias, and the tags that are named differently from
their control.

- **Returns** A comma separated list.


</div>


<div class="bx-filter-item" data-n="Any assignIds( required Any element, string path = &quot;e0&quot; )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any assignIds( required Any element, string path = "e0" )`

Give every element an id: its id attribute when it has one, otherwise its position such as "e0_2_1". Ids are what
Interaction keeps state and focus by.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The root element. It is changed in place. |
| `path` | `string` | no | `e0` | The id of the root. Defaults to "e0". Ids start with a letter on purpose: 0.0 and 0 compare equal as numbers. |

- **Returns** The same element.


</div>


<div class="bx-filter-item" data-n="Any open( required Any executionState )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any open( required Any executionState )`

Start collecting children for the container tag that is running.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `executionState` | `Any` | yes | &mdash; | The execution state of the running component. |


</div>


<div class="bx-filter-item" data-n="Any children( required Any executionState )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any children( required Any executionState )`

The children collected so far by the container tag that is running.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `executionState` | `Any` | yes | &mdash; | The execution state of the running component. |

- **Returns** An array of elements.


</div>


<div class="bx-filter-item" data-n="Any attach( required Any context, required Any element )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any attach( required Any context, required Any element )`

Add an element to the closest container tag around the running component.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `context` | `Any` | yes | &mdash; | The component context. |
| `element` | `Any` | yes | &mdash; | The element to add. |

- **@throws** InvalidContext When the tag is not inside another tag of the module and no view is being rendered.


</div>


<div class="bx-filter-item" data-n="Any container( required Any context )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any container( required Any context )`

The collector of the closest bx-tui tag around the running component.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `context` | `Any` | yes | &mdash; | The component context. |

- **Returns** The struct { children } of the container tag, or null when there is none. Inside a view that an app renders, tags that were open before the render started do not count.


</div>


<div class="bx-filter-item" data-n="Any rendering()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any rendering()`

Whether a view is being rendered, so a tag at the top level has a root collector.

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any container( required Any context )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any container( required Any context )`

The collector of the closest bx-tui tag around the running component.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `context` | `Any` | yes | &mdash; | The component context. |

- **Returns** The struct { children } of the container tag, or null when there is none. Inside a view that an app renders, tags that were open before the render started do not count.


</div>


<div class="bx-filter-item" data-n="Any children( required Any executionState )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any children( required Any executionState )`

The children collected so far by the container tag that is running.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `executionState` | `Any` | yes | &mdash; | The execution state of the running component. |

- **Returns** An array of elements.


</div>


<div class="bx-filter-item" data-n="Any normalize( required struct attributes )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any normalize( required struct attributes )`

Bring attribute names to one form. An event attribute written x-on:click or @click becomes onclick, so a handler is
always found as attributes.onclick. A binding written x-bind:rows or :rows becomes rows, and when its value is a
string it is looked up in the view scope (see lookup()). Other attributes stay as they are. A view template
compiled by ViewCompiler already has these forms, so this matters for tags written outside a view.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `attributes` | `struct` | yes | &mdash; | The attributes as written. |

- **Returns** A new struct with the plain names.


</div>


<div class="bx-filter-item" data-n="Any attach( required Any context, required Any element )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any attach( required Any context, required Any element )`

Add an element to the closest container tag around the running component.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `context` | `Any` | yes | &mdash; | The component context. |
| `element` | `Any` | yes | &mdash; | The element to add. |

- **@throws** InvalidContext When the tag is not inside another tag of the module and no view is being rendered.


</div>


<div class="bx-filter-item" data-n="Any make( required string type, struct attributes = {}, array children = [] )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any make( required string type, struct attributes = {}, array children = [] )`

Make an element.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `type` | `string` | yes | &mdash; | The control name, such as "panel" or "button". |
| `attributes` | `struct` | no | `{}` | The tag attributes as written. |
| `children` | `array` | no | `[]` | The child elements, in order. |

- **Returns** The element struct.


</div>


<div class="bx-filter-item" data-n="Any lookup( required string path )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any lookup( required string path )`

Look a dotted path up in the view scope that the renderer keeps in request.bxtui.scope, such as store.cpu or
models.counter.count. A struct gives its key, a model gives the result of the method of that name. A path that does
not lead anywhere gives the text back, so a plain string attribute survives.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `path` | `string` | yes | &mdash; | The text of a binding. |

- **Returns** The value, or the text.


</div>


<div class="bx-filter-item" data-n="Any assignIds( required Any element, string path = &quot;e0&quot; )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any assignIds( required Any element, string path = "e0" )`

Give every element an id: its id attribute when it has one, otherwise its position such as "e0_2_1". Ids are what
Interaction keeps state and focus by.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The root element. It is changed in place. |
| `path` | `string` | no | `e0` | The id of the root. Defaults to "e0". Ids start with a letter on purpose: 0.0 and 0 compare equal as numbers. |

- **Returns** The same element.


</div>


<div class="bx-filter-item" data-n="Any rendering()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any rendering()`

Whether a view is being rendered, so a tag at the top level has a root collector.

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any tagNames()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any tagNames()`

The tag names a container may have: every control name and alias, and the tags that are named differently from
their control.

- **Returns** A comma separated list.


</div>


<div class="bx-filter-item" data-n="Any open( required Any executionState )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any open( required Any executionState )`

Start collecting children for the container tag that is running.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `executionState` | `Any` | yes | &mdash; | The execution state of the running component. |


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any tagSet()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any tagSet()`

The names of tagNames() as a struct, made once. Struct keys ignore case, as tag names do.

- **Returns** A struct of tag name to true. Read it, do not change it.


</div>


<div class="bx-filter-item" data-n="Any tagSet()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any tagSet()`

The names of tagNames() as a struct, made once. Struct keys ignore case, as tag names do.

- **Returns** A struct of tag name to true. Read it, do not change it.


</div>



</div>


</div>

