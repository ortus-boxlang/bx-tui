---
title: Geometry
order: 1
summary: Rect and Size, the immutable shapes every view uses.
---

# Geometry

Both types are immutable. A method that changes something returns a new object.

## Size

A width and a height in cells.

```boxlang
dims = new Size( 80, 24 );
dims.area();      // 1920
dims.isEmpty();   // false
```

## Rect

A position plus a size. `x` and `y` are the top left cell. `right()` and `bottom()` are the first column and row just past the edge, so `x + width == right`.

```boxlang
frame = new Rect( 2, 3, 10, 4 );
frame.right();            // 12
frame.contains( 2, 3 );   // true
frame.contains( 12, 3 );  // false

frame.intersect( new Rect( 8, 0, 10, 10 ) );   // the overlap, empty when there is none
frame.inner( 1 );                              // shrink every side by 1
frame.inner( { top : 1, left : 2 } );          // per side, missing sides are 0
```

If the padding is larger than the Rect, `inner()` returns an empty Rect. It never returns a negative size.
