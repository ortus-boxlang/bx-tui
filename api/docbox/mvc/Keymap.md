---
title: "Keymap"
summary: "The key binding registry."
tags: [api, docbox]
---

# Keymap

`mvc.Keymap` &middot; Class

The key binding registry. A binding is a key or a chord (a sequence such as "g g") bound to an action in a scope.

Scopes are global, window:name and component:id. When an event arrives the caller names the scopes that are active,
most specific first, and the first scope with a binding for the keys wins.

A chord waits for its next key. The wait ends after a time limit, driven by advance( milliseconds ) so tests control time.

<pre>
keys.bind( "ctrl+k", "process.kill" );
keys.bind( "g g", "list.top" );
result = keys.resolve( event, [ "global" ] );   // { status : "match", action : "list.top" }
</pre>

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `bindings` | `array` | &mdash; | The bindings, each a struct { keys, action, scope }. |
| `steps` | `array` | &mdash; | The steps of a chord typed so far. |
| `waited` | `numeric` | &mdash; | The milliseconds since the last step of a chord. |
| `limit` | `numeric` | &mdash; | How long a chord may wait for its next step, in milliseconds. |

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

<div class="bx-filter-item" data-n="Any init( numeric chordTimeout = 1000 )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( numeric chordTimeout = 1000 )`

Starts with no bindings.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `chordTimeout` | `numeric` | no | `1000` | How long a chord waits for its next key, in milliseconds. |


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any bind( required string keys, required string action, string scope = &quot;global&quot; )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any bind( required string keys, required string action, string scope = "global" )`

Binds keys to an action. Binding the same keys again in the same scope replaces the old binding.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `keys` | `string` | yes | &mdash; | A key such as ctrl+k or a chord such as "g g". |
| `action` | `string` | yes | &mdash; | The action name. |
| `scope` | `string` | no | `global` | global, window:name or component:id. |

- **@throws** InvalidArgument When keys is empty.


</div>


<div class="bx-filter-item" data-n="Any unbind( required string keys, string scope = &quot;global&quot; )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any unbind( required string keys, string scope = "global" )`

Removes a binding.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `keys` | `string` | yes | &mdash; | The keys that were bound. |
| `scope` | `string` | no | `global` | The scope. |


</div>


<div class="bx-filter-item" data-n="Any removeScope( required string scope )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any removeScope( required string scope )`

Removes every binding of one scope, for a window that closed.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `scope` | `string` | yes | &mdash; | The scope. |


</div>


<div class="bx-filter-item" data-n="Any list()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any list()`

Every binding as keys, action and scope.


</div>


<div class="bx-filter-item" data-n="Any forScope( required string scope )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any forScope( required string scope )`

The bindings of one scope.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `scope` | `string` | yes | &mdash; | The scope. |


</div>


<div class="bx-filter-item" data-n="Any forAction( required string action )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any forAction( required string action )`

The bindings of one action.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `action` | `string` | yes | &mdash; | The action name. |


</div>


<div class="bx-filter-item" data-n="Any conflicts()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any conflicts()`

Keys that run different actions when one is a chord prefix of the other in the same scope, such as "g" and "g g".
Bindings of the same keys in one scope replace each other, so they never conflict.

- **Returns** An array of { scope, keys, other } where other is the longer chord.


</div>


<div class="bx-filter-item" data-n="Any rebind( required string action, required string keys, string scope = &quot;global&quot; )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any rebind( required string action, required string keys, string scope = "global" )`

Changes the keys of an action in a scope. The old keys of that action in that scope are removed.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `action` | `string` | yes | &mdash; | The action name. |
| `keys` | `string` | yes | &mdash; | The new keys. |
| `scope` | `string` | no | `global` | The scope. |


</div>


<div class="bx-filter-item" data-n="Any replaceAll( required array bindings )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any replaceAll( required array bindings )`

Replaces every binding with a list from export(). Used when saved keys are loaded.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `bindings` | `array` | yes | &mdash; | An array of { keys, action, scope }. |


</div>


<div class="bx-filter-item" data-n="Any advance( required numeric milliseconds )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any advance( required numeric milliseconds )`

Moves time forward. A chord that waited longer than the limit starts over.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `milliseconds` | `numeric` | yes | &mdash; | How much time passed. |


</div>


<div class="bx-filter-item" data-n="Any reset()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any reset()`

Forgets a half typed chord.


</div>


<div class="bx-filter-item" data-n="Any pending()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any pending()`

Whether a chord is waiting for its next key.


</div>


<div class="bx-filter-item" data-n="Any resolve( required Any event, array scopes = [&quot;global&quot;] )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any resolve( required Any event, array scopes = ["global"] )`

Looks at one key event.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `event` | `Any` | yes | &mdash; | An Event. Anything but a key event gives none. |
| `scopes` | `array` | no | `["global"]` | The active scopes, most specific first. |

- **Returns** { status, action }. status is match, pending or none.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any tryMatch( required array steps, required array scopes )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any tryMatch( required array steps, required array scopes )`

Tries a list of steps against the bindings.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `steps` | `array` | yes | &mdash; | The steps so far. |
| `scopes` | `array` | yes | &mdash; | The active scopes, most specific first. |


</div>


<div class="bx-filter-item" data-n="Any canonicalKeys( required string keys )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any canonicalKeys( required string keys )`

The canonical form of keys, one step at a time.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `keys` | `string` | yes | &mdash; | A key or chord. |


</div>



</div>


</div>

