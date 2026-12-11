---
title: "Wizard"
summary: "A wizard: a list of steps, each with a small form, a Back and a Next button, validation, and a summary before the end."
tags: [api, docbox]
---

# Wizard

`mvc.Wizard` &middot; Class

A wizard: a list of steps, each with a small form, a Back and a Next button, validation, and a summary before the end.

  wizard = new Wizard( [
      { title : "Account", fields : [
          { name : "user", label : "User name", type : "text", required : true },
          { name : "pass", label : "Password", type : "password" } ] },
      { title : "Plan", fields : [
          { name : "plan", label : "Plan", type : "select", options : [ "free", "pro" ], default : "free" },
          { name : "news", label : "Send news", type : "checkbox" } ],
        validate : ( values ) => values.plan == "free" || len( values.user ) ? "" : "Pro needs a user." }
  ], { title : "Sign up" } );
  values = wizard.run( tui( mode = "inline" ) );      // a struct, or null when cancelled

A field has name, label, type (text, password, select, checkbox or multiselect), default, options (for select and
multiselect), required and validate, a function( value, values ) that gives an empty string or a message. A step has
title, fields and an optional validate( values ). After the last step a summary lists the answers, and Finish ends the wizard.

Keys: Tab moves between fields and buttons, Enter in a text field goes on, Escape cancels. Mouse works on every control.

The same object also serves a window: tree() is the content, handlers on its elements drive it.

  wizard.open( app, ( values ) => ... )

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `steps` | `array` | &mdash; | The steps as given. |
| `settings` | `struct` | &mdash; | The options: title. |
| `answers` | `struct` | &mdash; | The answers by field name. |
| `current` | `numeric` | &mdash; | The number of the step shown, counted from 1. The summary is the one after the last step. |
| `problem` | `string` | &mdash; | The message of the last failed validation. |
| `phase` | `string` | &mdash; | "running", "done" or "cancelled". |
| `ui` | `any` | &mdash; | The Interaction that draws the tree and keeps the focus and state of the fields. |
| `finish` | `any` | &mdash; | The function to call with the values when the wizard is done in a window. |
| `windowId` | `string` | &mdash; | The id of the window the wizard shows in, or an empty string. |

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

<div class="bx-filter-item" data-n="Any init( required array steps, struct settings = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( required array steps, struct settings = {} )`

Create a wizard.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `steps` | `array` | yes | &mdash; | An array of steps { title, fields, validate }. |
| `settings` | `struct` | no | `{}` | title, the heading above the steps. |

- **Returns** The wizard.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any values()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any values()`

The answers so far.

- **Returns** A copy of the struct of field name to value.


</div>


<div class="bx-filter-item" data-n="Any step()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any step()`

The number of the step shown, counted from 1. The summary has the number of steps plus one.


</div>


<div class="bx-filter-item" data-n="Any status()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any status()`

"running", "done" or "cancelled".


</div>


<div class="bx-filter-item" data-n="Any message()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any message()`

The message of the last failed check, or an empty string.


</div>


<div class="bx-filter-item" data-n="Any onSummary()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any onSummary()`

Whether the summary is shown.


</div>


<div class="bx-filter-item" data-n="Any set( required string name, required Any value )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any set( required string name, required Any value )`

Set an answer, as a field does when it changes.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | The field name. |
| `value` | `Any` | yes | &mdash; | The new value. |


</div>


<div class="bx-filter-item" data-n="Any next()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any next()`

Go to the next step, or finish on the summary. The fields of the step are checked first.

- **Returns** True when the wizard moved on.


</div>


<div class="bx-filter-item" data-n="Any back()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any back()`

Go back one step. Nothing happens on the first.


</div>


<div class="bx-filter-item" data-n="Any cancel()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any cancel()`

End the wizard without an answer.


</div>


<div class="bx-filter-item" data-n="Any tree()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any tree()`

The element tree of the current step.

- **Returns** One element, a column.


</div>


<div class="bx-filter-item" data-n="Any rows()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any rows()`

How many rows the wizard needs: the heading, the step bar, the tallest step, the message and the buttons.

- **Returns** A number.


</div>


<div class="bx-filter-item" data-n="Any draw( required Any frame, any theme )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any draw( required Any frame, any theme )`

Draw the wizard into a frame.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `frame` | `Any` | yes | &mdash; | The Buffer. |
| `theme` | `any` | no | &mdash; | A Theme. The default theme when left out. |


</div>


<div class="bx-filter-item" data-n="Any handle( required Any event )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any handle( required Any event )`

Give one event to the wizard. Escape cancels, Enter in a text field goes on, everything else goes to the controls.
Draw once before the first event, because the controls must be on the screen to be reached.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `event` | `Any` | yes | &mdash; | A key or mouse Event. |

- **Returns** The status after the event.


</div>


<div class="bx-filter-item" data-n="Any dispatch( required Any action, required Any interaction )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any dispatch( required Any action, required Any interaction )`

Run the handler an action leads to.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `action` | `Any` | yes | &mdash; | The action struct. |
| `interaction` | `Any` | yes | &mdash; | The Interaction that answered. |


</div>


<div class="bx-filter-item" data-n="Any run( required Any session )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any run( required Any session )`

Run the wizard on a terminal session until it is done or cancelled.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `session` | `Any` | yes | &mdash; | A Tui session from tui(). Make it with mode = "inline" to keep the scrollback. |

- **Returns** The values, or null when the wizard was cancelled or input ran out.


</div>


<div class="bx-filter-item" data-n="Any open( required Any app, any whenDone )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any open( required Any app, any whenDone )`

Open the wizard in a modal window of an app. When it is done the function gets the values. Escape cancels.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `app` | `Any` | yes | &mdash; | The App. |
| `whenDone` | `any` | no | &mdash; | A function( values ) called when Finish is chosen. Optional. |

- **Returns** The window id.


</div>


<div class="bx-filter-item" data-n="Any windowTree( required Any app )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any windowTree( required Any app )`

The tree for a window. It also closes the window once the wizard has ended.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `app` | `Any` | yes | &mdash; | The App. |


</div>


<div class="bx-filter-item" data-n="Any blank( required Any field )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any blank( required Any field )`

The empty answer of a field by its type.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `field` | `Any` | yes | &mdash; | The field. |


</div>


<div class="bx-filter-item" data-n="Any height( required Any field )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any height( required Any field )`

How many rows the control of a field takes.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `field` | `Any` | yes | &mdash; | The field. |


</div>


<div class="bx-filter-item" data-n="Any show( required Any field, required Any value )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any show( required Any field, required Any value )`

An answer as text for the summary. A password shows as stars.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `field` | `Any` | yes | &mdash; | The field. |
| `value` | `Any` | yes | &mdash; | The answer. |


</div>


<div class="bx-filter-item" data-n="Any blank( required Any field )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any blank( required Any field )`

The empty answer of a field by its type.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `field` | `Any` | yes | &mdash; | The field. |


</div>


<div class="bx-filter-item" data-n="Any show( required Any field, required Any value )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any show( required Any field, required Any value )`

An answer as text for the summary. A password shows as stars.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `field` | `Any` | yes | &mdash; | The field. |
| `value` | `Any` | yes | &mdash; | The answer. |


</div>


<div class="bx-filter-item" data-n="Any height( required Any field )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any height( required Any field )`

How many rows the control of a field takes.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `field` | `Any` | yes | &mdash; | The field. |


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any check( required Any step )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any check( required Any step )`

Check the fields of a step and then the step itself.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `step` | `Any` | yes | &mdash; | The step. |

- **Returns** A message, or an empty string.


</div>


<div class="bx-filter-item" data-n="Any fieldElements( required Any field )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any fieldElements( required Any field )`

The elements of one field: its label and its control.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `field` | `Any` | yes | &mdash; | The field. |

- **Returns** An array of two elements.


</div>



</div>


</div>

