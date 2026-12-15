---
title: "Style"
summary: "An immutable text style: an optional foreground color, an optional background color and six on or off flags."
tags: [api, docbox]
---

# Style

`core.Style` &middot; Class

An immutable text style: an optional foreground color, an optional background color and six on or off flags.

Every setter returns a new Style and leaves the original alone, so a Style can be shared safely.
A setting that was never set is unset, which is not the same as off. merge() relies on that: the other style
wins only where it set something, so bold( false ) turns bold off but leaves it alone when it was never set.

Example:

  warning = new Style().foreground( Color::named( "yellow" ) ).bold();
  dimmed  = warning.merge( new Style().bold( false ).dim() );

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `state` | `struct` | &mdash; | The settings that were set. Possible keys: foreground, background, and the flag names from flags(). |
| `key` | `string` | &mdash; | The text of toString(), kept once it is built: a Style does not change after init. Empty until then. |
| `merges` | `struct` | &mdash; | The results of merge(), by the text of the other style: a Style does not change, so the same merge gives the same Style. |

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

<div class="bx-filter-item" data-n="Any init( struct state = {} )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( struct state = {} )`

Create a Style. Leave the argument out to get an empty Style, and build it up with the setters.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `state` | `struct` | no | `{}` | Internal. The settings of the new Style, passed only by Style itself. |

- **Returns** The new Style.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any foreground( required Any color )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any foreground( required Any color )`

Set the text color.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `color` | `Any` | yes | &mdash; | A Color. Pass Color::none() to say no color explicitly. |

- **Returns** A new Style.


</div>


<div class="bx-filter-item" data-n="Any background( required Any color )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any background( required Any color )`

Set the background color.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `color` | `Any` | yes | &mdash; | A Color. Pass Color::none() to say no color explicitly. |

- **Returns** A new Style.


</div>


<div class="bx-filter-item" data-n="Any bold( boolean on = true )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any bold( boolean on = true )`

Turn bold on or off.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `on` | `boolean` | no | `true` | True for bold, false to turn it off. Defaults to true. |

- **Returns** A new Style.


</div>


<div class="bx-filter-item" data-n="Any italic( boolean on = true )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any italic( boolean on = true )`

Turn italic on or off.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `on` | `boolean` | no | `true` | True for italic, false to turn it off. Defaults to true. |

- **Returns** A new Style.


</div>


<div class="bx-filter-item" data-n="Any underline( boolean on = true )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any underline( boolean on = true )`

Turn underline on or off.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `on` | `boolean` | no | `true` | True for underline, false to turn it off. Defaults to true. |

- **Returns** A new Style.


</div>


<div class="bx-filter-item" data-n="Any dim( boolean on = true )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any dim( boolean on = true )`

Turn dim on or off.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `on` | `boolean` | no | `true` | True for dim, false to turn it off. Defaults to true. |

- **Returns** A new Style.


</div>


<div class="bx-filter-item" data-n="Any reverse( boolean on = true )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any reverse( boolean on = true )`

Turn reverse video on or off. Reverse swaps the foreground and background.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `on` | `boolean` | no | `true` | True for reverse, false to turn it off. Defaults to true. |

- **Returns** A new Style.


</div>


<div class="bx-filter-item" data-n="Any strike( boolean on = true )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any strike( boolean on = true )`

Turn strikethrough on or off.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `on` | `boolean` | no | `true` | True for strikethrough, false to turn it off. Defaults to true. |

- **Returns** A new Style.


</div>


<div class="bx-filter-item" data-n="Any hasForeground()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any hasForeground()`

Whether a foreground color was set.

- **Returns** True when foreground() was called.


</div>


<div class="bx-filter-item" data-n="Any hasBackground()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any hasBackground()`

Whether a background color was set.

- **Returns** True when background() was called.


</div>


<div class="bx-filter-item" data-n="Any getForeground()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any getForeground()`

The foreground color. Check hasForeground() first, because reading an unset color is an error.

- **Returns** A Color.


</div>


<div class="bx-filter-item" data-n="Any getBackground()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any getBackground()`

The background color. Check hasBackground() first, because reading an unset color is an error.

- **Returns** A Color.


</div>


<div class="bx-filter-item" data-n="Any flag( required string name )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any flag( required string name )`

Whether a flag is on. A flag that was never set is off.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `name` | `string` | yes | &mdash; | One of the names returned by flags(). |

- **Returns** True when the flag was turned on.


</div>


<div class="bx-filter-item" data-n="Any isEmpty()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any isEmpty()`

Whether nothing was set at all. A Style with only bold( false ) set is not empty.

- **Returns** True when the Style has no settings.


</div>


<div class="bx-filter-item" data-n="Any merge( required Any other )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any merge( required Any other )`

Combine two styles. The other style wins wherever it sets something, and this style fills the rest.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `other` | `Any` | yes | &mdash; | The Style to apply on top of this one. |

- **Returns** A Style. The same merge again gives the same object.


</div>


<div class="bx-filter-item" data-n="Any settings()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any settings()`

A copy of the settings as a struct. Engines read this, and merge() uses it. Changing the copy does not change the Style.

- **Returns** A struct with any of the keys foreground, background and the flag names.


</div>


<div class="bx-filter-item" data-n="Any equals( required Any other )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any equals( required Any other )`

Whether another Style has the same settings. Styles are equal when their text forms match.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `other` | `Any` | yes | &mdash; | The Style to compare with. |

- **Returns** True when both have the same settings.


</div>


<div class="bx-filter-item" data-n="Any toString()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any toString()`

A short text form for logs and test failures, such as Style(fg=Color(red) bold -italic).
A flag that was turned off shows with a minus sign, and an unset flag is left out.

- **Returns** The text.


</div>


<div class="bx-filter-item" data-n="Any flags()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any flags()`

The names of the six flags: bold, italic, underline, dim, reverse and strike.

- **Returns** An array of flag names, in the order they are printed by toString().


</div>


<div class="bx-filter-item" data-n="Any flags()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any flags()`

The names of the six flags: bold, italic, underline, dim, reverse and strike.

- **Returns** An array of flag names, in the order they are printed by toString().


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any withSetting( required string key, required Any value )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any withSetting( required string key, required Any value )`

A new Style with one setting changed. Every setter goes through here.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `key` | `string` | yes | &mdash; | The setting to change: foreground, background, or a flag name. |
| `value` | `Any` | yes | &mdash; | The new value. |

- **Returns** A new Style.


</div>



</div>


</div>

