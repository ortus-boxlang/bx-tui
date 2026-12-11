---
title: "Prompts"
summary: "Inline prompts: ask one question, wait for the answer and give it back as a value."
tags: [api, docbox]
---

# Prompts

`mvc.Prompts` &middot; Class

Inline prompts: ask one question, wait for the answer and give it back as a value. They are plain functions, so a script
can use them without an app, a store or windows.

  ask = new Prompts( tui( mode = "inline" ) );
  name  = ask.text( "Your name?", { default : "Ann", validate : ( v ) => len( v ) ? "" : "A name is needed." } );
  pass  = ask.password( "Password?" );
  ok    = ask.confirm( "Continue?", true );
  color = ask.select( "Pick one", [ "red", "green", "blue" ] );
  many  = ask.multiselect( "Pick some", [ "red", "green", "blue" ] );

Enter answers, Escape or Ctrl+C cancels. A cancelled prompt gives back its default value (null when it has none) and
cancelled() is true until the next prompt. On the memory engine, which has no user, input that was sent before the
call is read, and a prompt that runs out of input is cancelled.

Options of every prompt: default, and for text and password also placeholder and validate, a function( value ) that
gives back an empty string when the value is fine and a message when it is not. The message shows under the field and
the prompt stays open.

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `session` | `any` | &mdash; | The Tui session to draw on. |
| `wasCancelled` | `boolean` | &mdash; | Whether the last prompt was cancelled. |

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

<div class="bx-filter-item" data-n="Any init( required Any session )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( required Any session )`

Create the prompts.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `session` | `Any` | yes | &mdash; | A Tui session from tui(). Its mode is used as it is: make it with mode = "inline" to keep the scrollback. |

- **Returns** The prompts.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any cancelled()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any cancelled()`

Whether the last prompt ended without an answer.

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any text( required string message, struct options = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any text( required string message, struct options = {} )`

Ask for a line of text.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `message` | `string` | yes | &mdash; | The question. |
| `options` | `struct` | no | `{}` | default, placeholder, validate. |

- **Returns** The text, or the default when cancelled.


</div>


<div class="bx-filter-item" data-n="Any password( required string message, struct options = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any password( required string message, struct options = {} )`

Ask for a secret. The typed characters show as stars.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `message` | `string` | yes | &mdash; | The question. |
| `options` | `struct` | no | `{}` | default, placeholder, validate. |

- **Returns** The text, or the default when cancelled.


</div>


<div class="bx-filter-item" data-n="Any confirm( required string message, boolean default = true )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any confirm( required string message, boolean default = true )`

Ask a yes or no question. y, n and Enter (the default) answer.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `message` | `string` | yes | &mdash; | The question. |
| `default` | `boolean` | no | `true` | The answer for Enter. True when left out. |

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any select( required string message, required array choices, struct options = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any select( required string message, required array choices, struct options = {} )`

Ask to choose one of several options. Up and down move, Enter chooses.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `message` | `string` | yes | &mdash; | The question. |
| `choices` | `array` | yes | &mdash; | An array of values, or of structs { value, label }. |
| `options` | `struct` | no | `{}` | default, the value that starts selected. |

- **Returns** The chosen value, or the default (null without one) when cancelled.


</div>


<div class="bx-filter-item" data-n="Any multiselect( required string message, required array choices, struct options = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any multiselect( required string message, required array choices, struct options = {} )`

Ask to choose any number of options. Up and down move, Space checks, Enter finishes.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `message` | `string` | yes | &mdash; | The question. |
| `choices` | `array` | yes | &mdash; | An array of values, or of structs { value, label }. |
| `options` | `struct` | no | `{}` | default, an array of the values that start checked. |

- **Returns** An array of the checked values, or the default (an empty array without one) when cancelled.


</div>


<div class="bx-filter-item" data-n="Any position( required array choices, required Any value )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any position( required array choices, required Any value )`

The position of a value in a list of choices, counted from 1, or 1.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `choices` | `array` | yes | &mdash; | The choices. |
| `value` | `Any` | yes | &mdash; | The value. |


</div>


<div class="bx-filter-item" data-n="Any position( required array choices, required Any value )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any position( required array choices, required Any value )`

The position of a value in a list of choices, counted from 1, or 1.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `choices` | `array` | yes | &mdash; | The choices. |
| `value` | `Any` | yes | &mdash; | The value. |


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any field( required string message, required struct options, required boolean masked )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any field( required string message, required struct options, required boolean masked )`

A text field prompt, with or without star masking.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `message` | `string` | yes | &mdash; | The question. |
| `options` | `struct` | yes | &mdash; | default, placeholder, validate. |
| `masked` | `boolean` | yes | &mdash; | Whether to show stars. |


</div>


<div class="bx-filter-item" data-n="Any ask( required numeric rows, required Any build, required Any onAction, any onKey, any setup )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any ask( required numeric rows, required Any build, required Any onAction, any onKey, any setup )`

Run one prompt: draw its tree, give it the events and wait for an answer.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `rows` | `numeric` | yes | &mdash; | How many rows the prompt needs. |
| `build` | `Any` | yes | &mdash; | A function that gives the element tree for a frame. |
| `onAction` | `Any` | yes | &mdash; | A function( action ) that gives { done, value } for what a control answered. |
| `onKey` | `any` | no | &mdash; | A function( event ) that gives { done, value } for a key, used by prompts that have no control. Optional. |
| `setup` | `any` | no | &mdash; | A function( interaction ) that prepares the controls once. Optional. |

- **Returns** A struct { cancelled, value }.


</div>



</div>


</div>

