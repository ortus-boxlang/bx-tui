---
title: "Form"
summary: "A form: field layout, validation and a submit button."
tags: [api, docbox]
---

# Form

`controls.Form` &middot; Class

A form: field layout, validation and a submit button. The children are field elements, any of input (textinput),
password, masked, number, textarea, checkbox, select, slider, datepicker and timepicker. They stay real children, so Tab moves
between them and the mouse reaches them like any other control. The form draws the labels, the error lines and the
submit button, and keeps a copy of the field values.

Attributes of the form: submit (the button label, default "Submit"), labelwidth (default the longest label plus 2).
Attributes of a field: name (the key in the values, default its id), label, required, minlength, maxlength, pattern
(a regular expression the whole value must match), message (the text for a failed pattern), validator (a function that
takes ( value, values ) and returns an error text, or "" when the value is fine), height (rows, a textarea gets 3, a date
picker 8, a select grows when it is open), text (the caption of a check box or toggle, the label is the form's).

Each field takes two rows: the field and a line for its error. Errors show after a failed submit and stay up to date while
the user fixes them, then an error summary is added under the button. The submit button answers with "submit" and the
struct of values, or with "invalid" and the struct of errors, both with the form as target.

Theme tokens: danger (errors), muted, button, button.focus.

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

<div class="bx-filter-item" data-n="Any name()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any name()`

The element type of this control.

- **Returns** "form".


</div>


<div class="bx-filter-item" data-n="Any focusable( required Any element )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any focusable( required Any element )`

Whether Tab can move focus to this element. The fields and the button take it.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |

- **Returns** False.


</div>


<div class="bx-filter-item" data-n="Any draw( required Any element, required Any area, required Any scene )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any draw( required Any element, required Any area, required Any scene )`

Draw the element.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `area` | `Any` | yes | &mdash; | The Rect it may draw in. |
| `scene` | `Any` | yes | &mdash; | The Scene. |


</div>


<div class="bx-filter-item" data-n="Any key( required Any element, required Any event, required struct state )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any key( required Any element, required Any event, required struct state )`

Handle a key press. Never called, the focus is on a field or the button.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `event` | `Any` | yes | &mdash; | The key Event. |
| `state` | `struct` | yes | &mdash; | The state struct of the element. |

- **Returns** Null.


</div>


<div class="bx-filter-item" data-n="Any mouse( required Any element, required Any event, required Any area, required struct state )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any mouse( required Any element, required Any event, required Any area, required struct state )`

Handle a mouse event inside the element. The fields and the button handle their own.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `event` | `Any` | yes | &mdash; | The mouse Event. |
| `area` | `Any` | yes | &mdash; | The Rect the element was drawn in. |
| `state` | `struct` | yes | &mdash; | The state struct of the element. |

- **Returns** Null.


</div>


<div class="bx-filter-item" data-n="Any tick( required Any element, required struct state )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any tick( required Any element, required struct state )`

Advance time by one tick.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `element` | `Any` | yes | &mdash; | The element. |
| `state` | `struct` | yes | &mdash; | The state struct of the element. |


</div>


<div class="bx-filter-item" data-n="Any nameOf( required Any field )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any nameOf( required Any field )`

The key of a field in the values struct.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `field` | `Any` | yes | &mdash; | The field element. |

- **Returns** The name attribute, else the id.


</div>


<div class="bx-filter-item" data-n="Any validate( required array fields, required struct values )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any validate( required array fields, required struct values )`

Check the values against the rules of the fields.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `fields` | `array` | yes | &mdash; | The field elements. |
| `values` | `struct` | yes | &mdash; | The values struct. |

- **Returns** A struct of name to error text. Empty when all is fine.


</div>


<div class="bx-filter-item" data-n="Any nameOf( required Any field )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any nameOf( required Any field )`

The key of a field in the values struct.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `field` | `Any` | yes | &mdash; | The field element. |

- **Returns** The name attribute, else the id.


</div>


<div class="bx-filter-item" data-n="Any validate( required array fields, required struct values )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any validate( required array fields, required struct values )`

Check the values against the rules of the fields.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `fields` | `array` | yes | &mdash; | The field elements. |
| `values` | `struct` | yes | &mdash; | The values struct. |

- **Returns** A struct of name to error text. Empty when all is fine.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any shown( required Any field )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any shown( required Any field )`

The field as it is drawn: the label belongs to the form column, so a field that draws a label of its own (the
check box, the toggle, the slider) gets its "text" attribute there instead. The id stays, so the state is the same.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `field` | `Any` | yes | &mdash; | The field element. |

- **Returns** A copy of the element.


</div>


<div class="bx-filter-item" data-n="Any valueOf( required Any field, required struct kid )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any valueOf( required Any field, required struct kid )`

The current value of a field, read from its state.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `field` | `Any` | yes | &mdash; | The field element. |
| `kid` | `struct` | yes | &mdash; | The state struct of the field. |

- **Returns** The value: text, number or boolean.


</div>


<div class="bx-filter-item" data-n="Any heightOf( required Any field, required struct kid )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any heightOf( required Any field, required struct kid )`

The rows a field takes.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `field` | `Any` | yes | &mdash; | The field element. |
| `kid` | `struct` | yes | &mdash; | The state struct of the field. |

- **Returns** A number of rows.


</div>


<div class="bx-filter-item" data-n="Any longestLabel( required array fields )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any longestLabel( required array fields )`

The length of the longest label.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `fields` | `array` | yes | &mdash; | The field elements. |

- **Returns** A number.


</div>



</div>


</div>

