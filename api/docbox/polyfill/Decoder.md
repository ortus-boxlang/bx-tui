---
title: "Decoder"
summary: "Image decoding behind one function, so a control never branches on the runtime."
tags: [api, docbox]
---

# Decoder

`polyfill.Decoder` &middot; Class

Image decoding behind one function, so a control never branches on the runtime. The contract is the one of the
MatchBox BIF imageDecode( source, maxWidth, maxHeight ):

  result = Decoder::decode( "photo.png", 80, 48 );
  result.width, result.height   the size of the decoded picture
  result.rows                   an array of height arrays of width integers 0xRRGGBB

The picture is made to fit inside maxWidth by maxHeight pixels with a box filter (every new pixel is the mean of the
pixels it covers) and is never made larger. Alpha is composited over black. A file that cannot be read or decoded
throws InvalidImage.

On the JVM the JDK does the work (javax.imageio, reached through createObject), which reads PNG, JPEG, GIF and BMP. On
MatchBox the BIF is called when it exists. MatchBox cannot list its BIFs (getFunctionList throws), so the class calls
imageDecode with a file that does not exist: a "not found" style error means the BIF is missing, any other error means
it is there. With neither, available() is false and the Image control keeps its text fallback.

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

<div class="bx-filter-item" data-n="Any available()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any available()`

Whether this runtime can decode image files.

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any backend()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any backend()`

Which decoder is used.

- **Returns** "imageio" on the JVM, "bif" on MatchBox with the imageDecode BIF, "none" otherwise.


</div>


<div class="bx-filter-item" data-n="Any decode( required Any source, required numeric maxWidth, required numeric maxHeight )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any decode( required Any source, required numeric maxWidth, required numeric maxHeight )`

Decode an image to rows of RGB integers, scaled down to fit.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `source` | `Any` | yes | &mdash; | A file path, or the file as binary. |
| `maxWidth` | `numeric` | yes | &mdash; | The widest result in pixels, 1 to 4096. |
| `maxHeight` | `numeric` | yes | &mdash; | The tallest result in pixels, 1 to 4096. |

- **Returns** A struct { width, height, rows }.
- **@throws** ImageUnavailable When there is no decoder on this runtime.


</div>


<div class="bx-filter-item" data-n="Any hasBif()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any hasBif()`

Whether the imageDecode BIF exists, found by calling it with a file that is not there.

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any available()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any available()`

Whether this runtime can decode image files.

- **Returns** True or false.


</div>


<div class="bx-filter-item" data-n="Any decode( required Any source, required numeric maxWidth, required numeric maxHeight )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any decode( required Any source, required numeric maxWidth, required numeric maxHeight )`

Decode an image to rows of RGB integers, scaled down to fit.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `source` | `Any` | yes | &mdash; | A file path, or the file as binary. |
| `maxWidth` | `numeric` | yes | &mdash; | The widest result in pixels, 1 to 4096. |
| `maxHeight` | `numeric` | yes | &mdash; | The tallest result in pixels, 1 to 4096. |

- **Returns** A struct { width, height, rows }.
- **@throws** ImageUnavailable When there is no decoder on this runtime.


</div>


<div class="bx-filter-item" data-n="Any backend()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any backend()`

Which decoder is used.

- **Returns** "imageio" on the JVM, "bif" on MatchBox with the imageDecode BIF, "none" otherwise.


</div>


<div class="bx-filter-item" data-n="Any hasBif()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any hasBif()`

Whether the imageDecode BIF exists, found by calling it with a file that is not there.

- **Returns** True or false.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any viaImageIo( required Any source, required numeric wide, required numeric tall )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any viaImageIo( required Any source, required numeric wide, required numeric tall )`

Decode with the JDK.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `source` | `Any` | yes | &mdash; | The path or the binary. |
| `wide` | `numeric` | yes | &mdash; | The widest result. |
| `tall` | `numeric` | yes | &mdash; | The tallest result. |

- **Returns** A struct { width, height, rows }.


</div>


<div class="bx-filter-item" data-n="Any viaImageIo( required Any source, required numeric wide, required numeric tall )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any viaImageIo( required Any source, required numeric wide, required numeric tall )`

Decode with the JDK.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `source` | `Any` | yes | &mdash; | The path or the binary. |
| `wide` | `numeric` | yes | &mdash; | The widest result. |
| `tall` | `numeric` | yes | &mdash; | The tallest result. |

- **Returns** A struct { width, height, rows }.


</div>



</div>


</div>

