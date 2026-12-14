---
title: Components
order: 8
summary: Tags that build a view, and the tag reference.
---

# Components

Views can be written as tags. The tags build an element tree, and `Renderer` draws it into a `Buffer`. The same template gives the same screen on BoxLang and [MatchBox](https://matchbox.boxlang.io) (RUST).

```html
<bx:window title="Monitor" width="40" height="12">
	<bx:row>
		<bx:panel title="CPU" text="42%" />
		<bx:panel title="Mem" text="7 GB" />
	</bx:row>
	<bx:table rows="#rows#">
		<bx:column key="name" heading="Name" />
		<bx:column key="state" heading="State" width="6" />
	</bx:table>
</bx:window>
```

| Tag | What it draws |
| --- | --- |
| `window` | The root. A boxed screen of `width` by `height` (40 by 10 by default). Writes the screen as text. |
| `panel` | A box with `title` and `text`. Children are stacked top to bottom. |
| `row` | No border. Children sit side by side. `gap` sets the space between them. |
| `table` | Headings, a rule and one line per entry of `rows`. |
| `column` | One table column. `key` picks the field, `heading` the title. |

## Sizing

Any child can carry `width` (rows and tables) or `height` (stacked children), `min`, `max` or `fill`. With no hint, a child fills with weight 1. Sizes come from `Layout::split`.

## How it works

A container tag opens a collection with `Elements::open`, runs its body, then adds its element to the nearest container above it (`Elements::attach`, found with `getBaseTagList()`). `window` hands the finished tree to `Renderer::render`.

## Testing

`src/test/bx/templates/*.bxm` print a screen. `src/test/run.sh templates` runs each on BoxLang and [MatchBox](https://matchbox.boxlang.io) and diffs it with `src/test/resources/golden/<name>.txt`. Refresh a golden with `UPDATE_GOLDEN=1`.
