---
title: Layout
order: 6
summary: Split a Rect into smaller Rects with Constraint and Layout.split.
---

# Layout

`Layout::split` cuts a `Rect` into one `Rect` per item. You describe each item with a `Constraint`. The answer is exact whole cells and is the same on BoxLang and [MatchBox](https://matchbox.boxlang.io) (RUST).

```boxlang
import bxModules.bxtui.core.Layout;
import bxModules.bxtui.core.Constraint;
import bxModules.bxtui.core.Rect;

rects = Layout::split(
	new Rect( 0, 0, 80, 24 ),
	"row",
	[ Constraint::fixed( 20 ), Constraint::fill(), Constraint::percent( 25 ) ],
	{ gap : 1 }
);
// widths 20, 39 and 19, one cell apart
```

## Constraints

| Builder | Meaning |
|---|---|
| `Constraint::fixed( n )` | Exactly `n` cells. |
| `Constraint::percent( p )` | `p` percent of the space left after the gaps, rounded down. |
| `Constraint::ratio( a, b )` | `a/b` of the space left after the gaps, rounded down. |
| `Constraint::min( n )` | At least `n` cells. Also takes a share of the leftover, weight 1. |
| `Constraint::max( n )` | At most `n` cells. Takes a share of the leftover, weight 1, up to `n`. |
| `Constraint::fill( weight )` | A share of the leftover. The weight defaults to 1. |

`fixed`, `percent` and `ratio` are rigid: they are sized first. `min`, `max` and `fill` are flexible: they share what is left.

## Direction

`"row"` puts items side by side and splits the width. `"column"` stacks them and splits the height. Every item gets the full size on the other axis.

## Options

| Option | Default | Meaning |
|---|---|---|
| `gap` | `0` | Cells between items. Taken off the length before anything is sized. |
| `padding` | `0` | A number or `{ top, right, bottom, left }` taken off the Rect first. |
| `align` | `"start"` | Where to put space nobody can use: `"start"`, `"center"` or `"end"`. |
| `flex` | `true` | `false` stops `min`, `max` and `fill` from growing. They stay at their floor. |

## The rules

1. The area is the Rect minus the padding. The gaps come off its length.
2. Rigid constraints are sized first. If they do not fit, the later ones shrink first.
3. Flexible constraints start at their floor (`min` keeps its size, the others start at 0) and share the leftover by weight. A `max` that would pass its cap stops there and the others take the rest.
4. A share is rounded down. The cells left over go one each to the earliest items that can still grow, so the sizes add up.
5. Space nobody can use is placed by `align`.

Rects always lie inside the area and never overlap.

## Examples from the test table

| Row of 10 cells | Result (start:size) |
|---|---|
| `fill, fill, fill` | `0:4`, `4:3`, `7:3` |
| `min:8, fill` | `0:9`, `9:1` |
| `fixed:8, fixed:8` | `0:8`, `8:2` |
| `fill, fill` with `gap : 2` | `0:4`, `6:4` |
| `fixed:4` with `align : "center"` | `3:4` |

The full table is `src/test/resources/layout-cases.json`. `LayoutSpec` runs it on BoxLang and `src/test/bx/parity/layout.bxs` runs it on [MatchBox](https://matchbox.boxlang.io).
