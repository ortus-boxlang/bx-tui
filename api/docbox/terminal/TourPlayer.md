---
title: "TourPlayer"
summary: "Plays a tour (see Tour) against an App on the memory engine and records what the screen shows."
tags: [api, docbox]
---

# TourPlayer

`terminal.TourPlayer` &middot; Class

Plays a tour (see Tour) against an App on the memory engine and records what the screen shows. The clock is made up: the
player moves the timers, the key chords, the windows (toasts) and the reloader of the app on by the time the tour says, in
slices of 100 ms, and draws after each slice and each key. So the same tour gives the same frames on every run and on
every runtime, whatever the speed of the machine, and no terminal is needed.

  var app    = examples.counter.Example::make( { engine : "memory", width : 100, height : 30, environment : "test" } );
  var tour   = Tour::load( "examples/counter/tour.txt" );
  var player = new TourPlayer( app, tour );
  fileWrite( "counter.cast", player.cast(), "utf-8" );

The app must have been made at the size of the tour. Frames are only kept when the screen changed.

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

<div class="bx-filter-item" data-n="Any init( required Any app, required struct tour )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( required Any app, required struct tour )`

Makes a player.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `app` | `Any` | yes | &mdash; | The App, made on the memory engine at the size of the tour. |
| `tour` | `struct` | yes | &mdash; | The tour that Tour::parse gives. |

- **Returns** This player.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any play()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any play()`

Plays every step and gives the frames.

- **Returns** An array of structs { t, rows }: the time in milliseconds and the rows with colour escapes.


</div>


<div class="bx-filter-item" data-n="Any cast()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any cast()`

Plays the tour and gives the cast.

- **Returns** The text of an asciicast v2 file.


</div>


<div class="bx-filter-item" data-n="Any duration()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any duration()`

How long the tour ran, in milliseconds of made up time.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any playStep( required struct step )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any playStep( required struct step )`

Plays one step.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `step` | `struct` | yes | &mdash; | A struct from the tour: op and its values. |


</div>


<div class="bx-filter-item" data-n="Any send( required Any event )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any send( required Any event )`

Gives an event to the app and draws.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `event` | `Any` | yes | &mdash; | The Event. |


</div>


<div class="bx-filter-item" data-n="Any moveOn( required numeric milliseconds )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any moveOn( required numeric milliseconds )`

Moves the made up clock on, a slice at a time, and draws after each slice.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `milliseconds` | `numeric` | yes | &mdash; | How long. |


</div>


<div class="bx-filter-item" data-n="Any capture()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any capture()`

Draws the view, the windows and the overlay as the run loop does, and keeps the frame when it differs from the last one.


</div>



</div>


</div>

