---
title: Buffer
order: 4
summary: The grid of cells a view draws into.
---

# Buffer

A `Buffer` is `width x height` cells. Views draw into it and an engine shows it.

```boxlang
grid = new Buffer( 20, 3 )
grid.write( 1, 1, "Hello", new Style().bold() )
grid.fill( new Rect( 0, 0, 20, 1 ), new Cell( "-" ) )
grid.rowText( 1 )   // " Hello              "
```

## Clipping and errors

Drawing never throws for being off screen:

- `write()` clips at every edge, including the left edge when `x` is negative. A row outside the grid writes nothing.
- `fill()` clips its Rect to the grid.
- `writeColumn( x, y, symbol, count, style )` writes one symbol down `count` rows, such as the side of a box, and skips the rows and columns outside the grid.
- `restyle( x, y, count, style )` merges a style into part of a row and keeps the symbols, such as a highlighted row, clipped to the grid.

Reading or setting one cell outside the grid throws `BufferBounds`, because that is always a bug in the caller. `rowText()` throws it for a bad row.

## Wide characters

A wide character occupies two cells: the symbol in the left cell, a continuation in the right. The Buffer keeps the pair together:

- Overwriting either half blanks the other half.
- A wide character that does not fit at the right edge is not drawn.
- A wide character cut by the left edge blanks the half that shows.
- Resizing smaller never leaves half a wide character behind.
- `restyle()` gives the right half the style of its left half, and leaves a right half alone when its left half is outside the part.

## Output

| Method | Result |
|---|---|
| `rowText( y )` | the symbols of one row |
| `toText( trim )` | all rows joined by newline, `trim` drops trailing spaces (good for golden files) |
| `toAnsi()` | rows with escape sequences, a new one only when the style changes, a reset at the end of a styled row |
| `diff( other )` | `[ { x, y, cell } ]` for the cells of `other` that differ, in row order |

`diff()` skips continuation cells, because their wide cell draws them. If the sizes differ, it returns every cell, so the screen repaints.

`row( y )` gives the array of cells of one row, for code that walks the whole grid, such as an engine. Read it, do not change it.

## Speed

A frame is drawn from scratch every time, so the Buffer keeps the work per cell small. It stores one array of cells per row, and `write()` turns a text in one style into cells once (kept by text and style) and puts them into the row as one slice. Cells never change, so equal cells are one shared object (`Cell::shared()`, `Cell::blank()`), and `diff()` skips a row of the same cells with one comparison. Code that makes many cells should use `Cell::shared()` too.

A function call costs more than the copying it does (about 18 microseconds for a static call on the JVM with the `boxlang` launcher), so the common path makes none:

- Each row knows whether it holds a wide character. Text without wide characters (`Text::isNarrow()`: printable ASCII, box drawing, blocks and braille) written into a row without one is spliced into the row with no other call.
- Draw a column of the same symbol with `writeColumn()`, not one `write()` a row, and restyle a part of a row with `restyle()`, not one `set()` a cell.
- On the JVM a class reached by its short name from inside itself and by its full path from outside has two static scopes. A static function that hands out a static struct, such as `Cell::sharedOf()`, is filled by the functions of the same scope only, so `Cell::shared()` works on `static` directly.

## Copying and resizing

`copy()` gives an independent Buffer (cells are immutable, so they are shared safely). `resize( w, h )` keeps what fits and fills the rest with blanks.
