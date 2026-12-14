---
title: Text and Cells
order: 3
summary: How text is measured and how a Cell holds one grapheme.
---

# Text and cells

## Text

A terminal shows most characters in one column, wide characters (CJK, emoji) in two, and combining marks in none.

```boxlang
Text::width( "abc" );     // 3
Text::width( "世界" );     // 4
Text::graphemes( "a世" );  // [ { symbol: "a", width: 1 }, { symbol: "世", width: 2 } ]
```

The width tables are fixed ranges inside the module, so BoxLang and [MatchBox](https://matchbox.boxlang.io) (RUST) always agree. Control characters such as newline count as 0 and are dropped.

BoxLang reads an emoji as two UTF-16 units and [MatchBox](https://matchbox.boxlang.io) reads it as one code point. `Text.graphemes()` accepts both and gives the same cells.

## Ui helpers

`Ui` has small static helpers that cut and format text by columns:

| Function | Result |
|---|---|
| `Ui::clip( text, width )` | the text cut to the columns |
| `Ui::fit( text, width, how )` | cut and padded to exactly the columns, `left`, `center` or `right` |
| `Ui::ellipsize( text, width )` | cut with a trailing `…` inside the width; nothing for a width of 0 |
| `Ui::wrap( text, width )` | lines broken at spaces, long words cut |
| `Ui::bytes( count )` | `900 B`, `1.5 KB`, `12 MB`, `1.4 GB` |
| `Ui::hints( pairs, width )` | the text of a key bar from `[ [ "q", "quit" ], ... ]`, pairs that do not fit left out |

## Cell

One grapheme and a Style. Immutable.

| Width | Meaning |
|---|---|
| 1 | normal cell |
| 2 | wide cell, drawn in the left of two columns |
| 0 | continuation cell, the right half of a wide cell, draws nothing |

```boxlang
new Cell( "世" ).isWide();      // true
Cell::blank().symbol();        // " "
Cell::continuation().width();  // 0
```
