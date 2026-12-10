---
title: Documenting Code
order: 6
summary: The DocBox rules every class follows.
---

# Documenting code

Everything is documented: every class, every property, every function, public and private.

```boxlang
/**
 * Summary of the class, then detail.
 *
 * Example:
 *
 *   new Rect( 0, 0, 10, 4 ).area();   // 40
 *
 * @see Size
 */
class {

	/** The first column. */
	property name="x" type="numeric";

	/**
	 * Whether a cell is inside.
	 *
	 * @x The column.
	 * @y The row.
	 *
	 * @throws SomeError When the thing is wrong.
	 *
	 * @return True when inside.
	 */
	function contains( required numeric x, required numeric y ) { ... }
}
```

State goes in `property` declarations with a doc comment. Internal helpers are `private` and documented too.

## API reference

The [API reference](../api/docbox/index.md) is generated from these comments by `bxSites docbox`, so a missing comment is a missing page section.

```bash
bxSites docbox
bxSites build
```
