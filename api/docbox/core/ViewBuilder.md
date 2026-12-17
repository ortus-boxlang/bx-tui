---
title: "ViewBuilder"
summary: "The closure API of views: the same elements as the component tags, built with function calls."
tags: [api, docbox]
---

# ViewBuilder

`core.ViewBuilder` &middot; Class

The closure API of views: the same elements as the component tags, built with function calls. A view closure
receives one of these as ui and returns, or calls, the elements of the screen.

  app.view( "load", ( ui ) => ui.panel( "Load", () => ui.gauge( 42, { label : "CPU" } ) ) )

  ui.column( () => {
      ui.label( "Name" );
      ui.textinput( "", { id : "name", onchange : "form.name" } );
      ui.button( "Save", { onclick : "form.save" } );
  } )

Every method takes up to three arguments in any order:

  - a function: the body. It makes the children, by calling other ui methods or by returning an element or an array.
  - a struct: the attributes, such as { fill : 1, id : "name", onclick : "form.save" }.
  - anything else: the main attribute of the control (the title of a panel, the text of a label, the rows of a table).

An event attribute is an action name or a function( action ). The call
returns the element, so ui methods also work as plain values.

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `collectors` | `array` | &mdash; | The collectors of the bodies that are running, innermost last. |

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

<div class="bx-filter-item" data-n="Any init()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init()`

Create a builder with nothing collected.

- **Returns** The builder.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any root( required Any view )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any root( required Any view )`

Run a view closure and give the element tree it makes.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `view` | `Any` | yes | &mdash; | A function( ui ) that returns an element or an array of elements, or calls ui methods. |

- **Returns** One element. Several elements are put in a column, none make an empty column.


</div>


<div class="bx-filter-item" data-n="Any window()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any window()`

The root box of a screen.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any panel()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any panel()`

A box with a title.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any card()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any card()`

A panel with padding at the sides.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any row()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any row()`

Children side by side.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any column()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any column()`

Children top to bottom. Inside a table it describes a column (key, heading).

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any grid()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any grid()`

Children in equal cells. A number is the column count.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any stack()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any stack()`

Children on top of each other.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any split()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any split()`

Two children with a movable divider.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any scroll()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any scroll()`

A scroll view.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any spacer()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any spacer()`

Empty space.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any divider()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any divider()`

A line. A string is its label.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any label()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any label()`

One line of text.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any text()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any text()`

Styled spans.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any paragraph()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any paragraph()`

Wrapped text.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any logview()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any logview()`

A log viewer. An array is the lines.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any button()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any button()`

A push button. A string is its label.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any checkbox()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any checkbox()`

A check box. A string is its label.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any checkboxgroup()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any checkboxgroup()`

Several check boxes. An array is the options.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any radiogroup()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any radiogroup()`

A choice of one. An array is the options.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any toggle()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any toggle()`

A switch. A string is its label.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any segmented()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any segmented()`

A row of choices. An array is the options.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any select()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any select()`

A drop down. An array is the options.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any listbox()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any listbox()`

A list with one selected. An array is the options.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any cellgrid()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any cellgrid()`

A board of cells with a cursor. An array of rows is the cells.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any list()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any list()`

The same control as listbox.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any multiselect()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any multiselect()`

A list with several checked. An array is the options.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any textinput()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any textinput()`

A one line text field. A string is the starting value.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any input()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any input()`

The same control as textinput.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any table()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any table()`

A table. An array is the rows, the body holds the columns.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any tabs()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any tabs()`

Tabs over panes. The body holds the panes, each with a title.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any menubar()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any menubar()`

A menu bar. An array is the menus.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any progress()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any progress()`

A progress bar. A number is the value.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any spinner()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any spinner()`

A spinner. A string is its text.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any gauge()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any gauge()`

A labelled meter. A number is the value.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any sparkline()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any sparkline()`

A small chart. An array is the values.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any heat()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any heat()`

A heat strip. An array is the values.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any badge()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any badge()`

A chip. A string is its text.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any toast()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any toast()`

A short message. A string is the message.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any tooltip()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any tooltip()`

Shows a tip over its child. A string is the tip.

- **Returns** The element.


</div>


<div class="bx-filter-item" data-n="Any single( required array collected, any result )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any single( required array collected, any result )`

One element from what a body made.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `collected` | `array` | yes | &mdash; | The elements the ui calls added. |
| `result` | `any` | no | &mdash; | What the function returned, or null. |

- **Returns** One element.


</div>


<div class="bx-filter-item" data-n="Any elementsOf( any value )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any elementsOf( any value )`

The elements in a value: an element, an array of elements, or nothing.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `value` | `any` | no | &mdash; | Any value, or null. |

- **Returns** An array of elements.


</div>


<div class="bx-filter-item" data-n="Any isElement( required Any value )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any isElement( required Any value )`

Whether a value is an element struct.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `value` | `Any` | yes | &mdash; | Any value. |

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any isElement( required Any value )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any isElement( required Any value )`

Whether a value is an element struct.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `value` | `Any` | yes | &mdash; | Any value. |

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any elementsOf( any value )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any elementsOf( any value )`

The elements in a value: an element, an array of elements, or nothing.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `value` | `any` | no | &mdash; | Any value, or null. |

- **Returns** An array of elements.


</div>


<div class="bx-filter-item" data-n="Any single( required array collected, any result )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any single( required array collected, any result )`

One element from what a body made.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `collected` | `array` | yes | &mdash; | The elements the ui calls added. |
| `result` | `any` | no | &mdash; | What the function returned, or null. |

- **Returns** One element.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any build( required string type, required string primary, required Any args )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any build( required string type, required string primary, required Any args )`

Make an element from the arguments of a ui call and add it to the body that is running.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `type` | `string` | yes | &mdash; | The element type. |
| `primary` | `string` | yes | &mdash; | The attribute a plain value goes to, or "" when the control has none. |
| `args` | `Any` | yes | &mdash; | The arguments scope of the call: numbered keys. |

- **Returns** The element.


</div>



</div>


</div>

