---
title: "Emulator"
summary: "A VT100 and ANSI terminal emulator."
tags: [api, docbox]
---

# Emulator

`terminal.Emulator` &middot; Class

A VT100 and ANSI terminal emulator. Feed it the text a program wrote to its terminal and it keeps the screen as a grid
of Cells: cursor movement, colors and styles, erase and edit, scroll regions, scrollback, the alternate screen,
modes, replies to the program, and resize. It never throws on input: a sequence it does not know is dropped and the
parser goes back to plain text.

The emulator knows nothing about processes or controls. Anything that makes escape sequences can feed it, which is how
the golden screens of the terminal control are made from recorded text.

Example:

  emu = new Emulator( 20, 4 );
  emu.feed( "hello" & char( 27 ) & "[1;31m red" & char( 27 ) & "[0m" );
  emu.rowText( 0 );          // "hello red"
  emu.screen().toText();     // the whole grid as text

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `cols` | `numeric` | &mdash; | Columns. |
| `rows` | `numeric` | &mdash; | Rows. |
| `scrollLimit` | `numeric` | &mdash; | How many lines of scrollback are kept. |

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

<div class="bx-filter-item" data-n="Any init( required numeric cols, required numeric rows, numeric scrollLimit = 1000 )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( required numeric cols, required numeric rows, numeric scrollLimit = 1000 )`

Create an emulator with a blank screen.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `cols` | `numeric` | yes | &mdash; | The columns. |
| `rows` | `numeric` | yes | &mdash; | The rows. |
| `scrollLimit` | `numeric` | no | `1000` | The lines of scrollback to keep. 0 keeps none. |

- **Returns** The new Emulator.


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Any reset()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any reset()`

Back to the power on state: blank screen, cursor home, default pen and modes, main screen. The size and the
scrollback limit stay. The scrollback is cleared.

- **Returns** This Emulator.


</div>


<div class="bx-filter-item" data-n="Any feed( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any feed( required string text )`

Interpret some output of the program. The text may end anywhere, even in the middle of an escape sequence: the
parser keeps its place until the next call.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | The text, as decoded from the program's UTF-8 output. |

- **Returns** This Emulator.


</div>


<div class="bx-filter-item" data-n="Any width()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any width()`

The columns.

- **Returns** The number of columns.


</div>


<div class="bx-filter-item" data-n="Any height()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any height()`

The rows.

- **Returns** The number of rows.


</div>


<div class="bx-filter-item" data-n="Any screen( numeric back = 0 )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any screen( numeric back = 0 )`

The screen as a new Buffer. It is a copy, so drawing it does not change the emulator.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `back` | `numeric` | no | `0` | How many lines of scrollback to scroll back. 0 shows the live screen. Ignored on the alternate screen. |

- **Returns** A Buffer of the size of the emulator.


</div>


<div class="bx-filter-item" data-n="Any rowText( required numeric y )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any rowText( required numeric y )`

The plain text of one row of the live screen, trailing spaces kept.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `y` | `numeric` | yes | &mdash; | The row, counted from 0. |

- **Returns** The text.


</div>


<div class="bx-filter-item" data-n="Any cellAt( required numeric x, required numeric y )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any cellAt( required numeric x, required numeric y )`

The cell at a position of the live screen.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `x` | `numeric` | yes | &mdash; | The column, counted from 0. |
| `y` | `numeric` | yes | &mdash; | The row, counted from 0. |

- **Returns** The Cell.


</div>


<div class="bx-filter-item" data-n="Any cursor()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any cursor()`

The cursor.

- **Returns** A struct { x, y, visible } with x and y counted from 0.


</div>


<div class="bx-filter-item" data-n="Any title()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any title()`

The window title set by the program with OSC 0 or 2.

- **Returns** The title, empty until set.


</div>


<div class="bx-filter-item" data-n="Any modes()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any modes()`

Modes the program switched on. The terminal control reads these to encode keys and the mouse.

- **Returns** A struct with alt, appCursor, appKeypad, bracketedPaste, mouse (none, click, drag or any), mouseSgr,
        autowrap and focusEvents.


</div>


<div class="bx-filter-item" data-n="Any drain()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any drain()`

The text the emulator wants sent back to the program (answers to cursor position and attribute requests). Reading
it empties it.

- **Returns** The text, empty when there is none.


</div>


<div class="bx-filter-item" data-n="Any scrollback()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any scrollback()`

The lines that scrolled off the top of the main screen, as text, oldest first.

- **Returns** An array of strings, trailing spaces trimmed.


</div>


<div class="bx-filter-item" data-n="Any scrollbackSize()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any scrollbackSize()`

The number of lines of scrollback.

- **Returns** The count.


</div>


<div class="bx-filter-item" data-n="Any bells()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any bells()`

How many times the program rang the bell since the emulator was created.

- **Returns** The count.


</div>


<div class="bx-filter-item" data-n="Any region()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any region()`

The scroll region.

- **Returns** A struct { top, bottom } counted from 0.


</div>


<div class="bx-filter-item" data-n="Any resize( required numeric cols, required numeric rows )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any resize( required numeric cols, required numeric rows )`

Change the size. The top left stays: rows and columns are cut off at the right and bottom, or filled with blanks.
When the cursor would fall off the bottom the top lines move into the scrollback. The scroll region is reset.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `cols` | `numeric` | yes | &mdash; | The new columns. |
| `rows` | `numeric` | yes | &mdash; | The new rows. |

- **Returns** This Emulator.


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Any step( required string unit, required numeric code )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any step( required string unit, required numeric code )`

Take one character through the parser.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `unit` | `string` | yes | &mdash; | The character, or a surrogate pair. |
| `code` | `numeric` | yes | &mdash; | Its code point. |


</div>


<div class="bx-filter-item" data-n="Any control( required numeric code )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any control( required numeric code )`

Run a control character.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `code` | `numeric` | yes | &mdash; | The code, below 32 or 127. |


</div>


<div class="bx-filter-item" data-n="Any onEscape( required string unit, required numeric code )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any onEscape( required string unit, required numeric code )`

Run the character after ESC.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `unit` | `string` | yes | &mdash; | The character. |
| `code` | `numeric` | yes | &mdash; | Its code point. |


</div>


<div class="bx-filter-item" data-n="Any onEscapeInter( required string unit )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any onEscapeInter( required string unit )`

Run the last character of a two character escape such as ESC ( 0.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `unit` | `string` | yes | &mdash; | The final character. |


</div>


<div class="bx-filter-item" data-n="Any finishString()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any finishString()`

The end of an OSC, DCS, APC or PM string.


</div>


<div class="bx-filter-item" data-n="Any printable( required string symbol, required numeric width )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any printable( required string symbol, required numeric width )`

Put one character at the cursor, wrapping when the line is full.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `symbol` | `string` | yes | &mdash; | The character. |
| `width` | `numeric` | yes | &mdash; | Its width in columns: 0 for a combining mark, 1 or 2. |


</div>


<div class="bx-filter-item" data-n="Any clearWideAround( required Any row, required numeric x, required numeric width )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any clearWideAround( required Any row, required numeric x, required numeric width )`

Blank the other half of any wide character the next write would cut.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `row` | `Any` | yes | &mdash; | The row. |
| `x` | `numeric` | yes | &mdash; | The column the write starts at. |
| `width` | `numeric` | yes | &mdash; | The columns it covers. |


</div>


<div class="bx-filter-item" data-n="Any putCell( required numeric x, required numeric y, required Any cell )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any putCell( required numeric x, required numeric y, required Any cell )`

Store a cell without any wide character bookkeeping.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `x` | `numeric` | yes | &mdash; | The column. |
| `y` | `numeric` | yes | &mdash; | The row. |
| `cell` | `Any` | yes | &mdash; | The Cell. |


</div>


<div class="bx-filter-item" data-n="Any lineFeed()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any lineFeed()`

Move down one line, scrolling the region when the cursor is on its last line.


</div>


<div class="bx-filter-item" data-n="Any reverseIndex()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any reverseIndex()`

Move up one line, scrolling the region down when the cursor is on its first line.


</div>


<div class="bx-filter-item" data-n="Any scrollUp( required numeric n )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any scrollUp( required numeric n )`

Scroll the region up. Lines that leave the top of a full main screen go to the scrollback.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `n` | `numeric` | yes | &mdash; | The number of lines. |


</div>


<div class="bx-filter-item" data-n="Any scrollDown( required numeric n )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any scrollDown( required numeric n )`

Scroll the region down.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `n` | `numeric` | yes | &mdash; | The number of lines. |


</div>


<div class="bx-filter-item" data-n="Any pushHistory( required Any line )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any pushHistory( required Any line )`

Keep a line that scrolled off the top.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `line` | `Any` | yes | &mdash; | The row of cells. |


</div>


<div class="bx-filter-item" data-n="Any saveCursor()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any saveCursor()`

Save the cursor, pen and character sets (DECSC).


</div>


<div class="bx-filter-item" data-n="Any restoreCursor()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any restoreCursor()`

Restore what saveCursor kept (DECRC).


</div>


<div class="bx-filter-item" data-n="Any dispatchCsi( required string body, required string last )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any dispatchCsi( required string body, required string last )`

Run a control sequence.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `body` | `string` | yes | &mdash; | The characters between CSI and the final one: an optional marker, parameters and intermediates. |
| `last` | `string` | yes | &mdash; | The final character. |


</div>


<div class="bx-filter-item" data-n="Any number( required array tokens, required numeric index, required numeric fallback )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any number( required array tokens, required numeric index, required numeric fallback )`

A numeric parameter. A missing, empty or zero parameter gives the default.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `tokens` | `array` | yes | &mdash; | The parameters as text. |
| `index` | `numeric` | yes | &mdash; | Which one, from 1. |
| `fallback` | `numeric` | yes | &mdash; | The value when it is missing or empty. |

- **Returns** A whole number.


</div>


<div class="bx-filter-item" data-n="Any setPrivateMode( required numeric mode, required boolean on )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any setPrivateMode( required numeric mode, required boolean on )`

Switch a DEC private mode.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `mode` | `numeric` | yes | &mdash; | The mode number. |
| `on` | `boolean` | yes | &mdash; | True for set (h), false for reset (l). |


</div>


<div class="bx-filter-item" data-n="Any switchScreen( required boolean toAlt, required boolean cursor, required boolean clear )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any switchScreen( required boolean toAlt, required boolean cursor, required boolean clear )`

Go to or leave the alternate screen.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `toAlt` | `boolean` | yes | &mdash; | True to enter it. |
| `cursor` | `boolean` | yes | &mdash; | Save the cursor on entry and restore it on exit (mode 1049). |
| `clear` | `boolean` | yes | &mdash; | Clear the alternate screen. |


</div>


<div class="bx-filter-item" data-n="Any softReset()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any softReset()`

DECSTR: soft reset. Modes, pen and region go back, the screen stays.


</div>


<div class="bx-filter-item" data-n="Any eraseDisplay( required numeric how )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any eraseDisplay( required numeric how )`

Erase in the display (ED).

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `how` | `numeric` | yes | &mdash; | 0 from the cursor to the end, 1 from the start to the cursor, 2 everything, 3 everything and the scrollback. |


</div>


<div class="bx-filter-item" data-n="Any eraseLine( required numeric how )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any eraseLine( required numeric how )`

Erase in the line (EL).

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `how` | `numeric` | yes | &mdash; | 0 from the cursor to the end, 1 from the start to the cursor, 2 the whole line. |


</div>


<div class="bx-filter-item" data-n="Any eraseRange( required numeric y, required numeric from, required numeric to )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any eraseRange( required numeric y, required numeric from, required numeric to )`

Blank some columns of one row. A wide character cut by the edge is blanked whole.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `y` | `numeric` | yes | &mdash; | The row. |
| `from` | `numeric` | yes | &mdash; | The first column. |
| `to` | `numeric` | yes | &mdash; | The last column. |


</div>


<div class="bx-filter-item" data-n="Any eraseChars( required numeric n )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any eraseChars( required numeric n )`

Erase characters from the cursor without moving the rest (ECH).

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `n` | `numeric` | yes | &mdash; | How many. |


</div>


<div class="bx-filter-item" data-n="Any insertChars( required numeric n )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any insertChars( required numeric n )`

Insert blank characters at the cursor and push the rest of the line right (ICH).

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `n` | `numeric` | yes | &mdash; | How many. |


</div>


<div class="bx-filter-item" data-n="Any deleteChars( required numeric n )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any deleteChars( required numeric n )`

Delete characters at the cursor and pull the rest of the line left (DCH).

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `n` | `numeric` | yes | &mdash; | How many. |


</div>


<div class="bx-filter-item" data-n="Any insertLines( required numeric n )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any insertLines( required numeric n )`

Insert blank lines at the cursor row inside the region (IL).

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `n` | `numeric` | yes | &mdash; | How many. |


</div>


<div class="bx-filter-item" data-n="Any deleteLines( required numeric n )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any deleteLines( required numeric n )`

Delete lines at the cursor row inside the region (DL).

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `n` | `numeric` | yes | &mdash; | How many. |


</div>


<div class="bx-filter-item" data-n="Any fixRowEdges( required Any row )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any fixRowEdges( required Any row )`

Blank a wide character left without its other half after a shift.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `row` | `Any` | yes | &mdash; | The row of cells. |


</div>


<div class="bx-filter-item" data-n="Any applySgr( required array tokens )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any applySgr( required array tokens )`

Apply the parameters of an SGR sequence to the pen.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `tokens` | `array` | yes | &mdash; | The parameters as text. None means reset. |


</div>


<div class="bx-filter-item" data-n="Any paletteColor( required numeric index )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any paletteColor( required numeric index )`

The code of a 256 color palette entry. The first 16 are the named colors.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `index` | `numeric` | yes | &mdash; | The palette index. |

- **Returns** A code understood by buildPen.


</div>


<div class="bx-filter-item" data-n="Any rgbColor( required numeric red, required numeric green, required numeric blue )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any rgbColor( required numeric red, required numeric green, required numeric blue )`

The code of a true color.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `red` | `numeric` | yes | &mdash; | 0 to 255. |
| `green` | `numeric` | yes | &mdash; | 0 to 255. |
| `blue` | `numeric` | yes | &mdash; | 0 to 255. |

- **Returns** A code understood by buildPen.


</div>


<div class="bx-filter-item" data-n="Any buildPen()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any buildPen()`

Make the Style the cells are drawn with from the pen settings.


</div>


<div class="bx-filter-item" data-n="Any colorOf( required string code )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any colorOf( required string code )`

A Color from a pen code: n0 to n15 are named colors, n16 to n255 palette indexes, r1,2,3 true color.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `code` | `string` | yes | &mdash; | The pen code. |

- **Returns** The Color.


</div>


<div class="bx-filter-item" data-n="Any grid()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any grid()`

The cells of the active screen.

- **Returns** An array of rows, each an array of Cells.


</div>


<div class="bx-filter-item" data-n="Any newGrid()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any newGrid()`

A new blank grid of the current size.

- **Returns** An array of rows.


</div>


<div class="bx-filter-item" data-n="Any blankRow( required numeric cols )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any blankRow( required numeric cols )`

A row of blank cells.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `cols` | `numeric` | yes | &mdash; | The width. |

- **Returns** An array of Cells.


</div>


<div class="bx-filter-item" data-n="Any eraseRow()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any eraseRow()`

A row filled with the erase cell: blank, with the pen background.

- **Returns** An array of Cells.


</div>


<div class="bx-filter-item" data-n="Any blankCell()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any blankCell()`

The cell that erasing leaves: a space that keeps the background color of the pen.

- **Returns** A Cell.


</div>


<div class="bx-filter-item" data-n="Any fitRow( required Any row, required numeric cols )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any fitRow( required Any row, required numeric cols )`

A row cut or padded to a width. A wide character cut in half is blanked.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `row` | `Any` | yes | &mdash; | The row of cells. |
| `cols` | `numeric` | yes | &mdash; | The new width. |

- **Returns** The new row.


</div>



</div>


</div>

