---
title: Documenting Code
order: 24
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

The [API reference](../api/index.md) is generated from these comments by `bxSites docbox`, so a missing comment is a missing page section.

```bash
bxSites docbox
bxSites build
```

## The rule is a spec

`src/test/bx/specs/DocsSpec.bx` fails when a class, a property or a function in `src/main/bx` has no comment that starts with `/**` right above it (blank lines, `//` lines and `@` annotation lines in between are fine). It also checks that every relative link between the pages of `docs/` resolves, that each page has `title`, `order` and `summary` in its front matter, and that every guide is on the [guide index](index.md). `src/test/bx/parity/docbox.bxs` runs the DocBox check on [MatchBox](https://matchbox.boxlang.io) (RUST). The `bxsites.yaml` file lists the source folders that `bxSites docbox` documents; a new folder under `src/main/bx` needs a line there.
