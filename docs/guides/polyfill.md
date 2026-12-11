---
title: Polyfill controls
order: 20
summary: Text areas, number and masked inputs, sliders, data grid, tree, date and time pickers, forms, Markdown, syntax highlighting and images.
---

# Polyfill controls

These controls are built in BoxLang on the same `Control` contract as the [core controls](controls.md), so they run the same on the JVM and on MatchBox. An element is `{ type, attributes, children }` and the type is the control name. Input answers with an action `{ name, value, target }`. Colors come from [theme tokens](themes.md). Each control has golden records in `src/test/resources/golden/controls/` that check what it draws, its keys and its mouse on both runtimes.

```boxlang
n = bxModules.bxtui.core.Elements::make;
root = n( "form", { submit : "Save" }, [
    n( "input", { name : "user", label : "User", required : true, minlength : 3 } ),
    n( "number", { name : "age", label : "Age", value : 18, min : 0, max : 120 } )
] );
ui = new bxModules.bxtui.core.Interaction( root );
ui.draw( frame );
action = ui.handle( Event::key( "tab" ) );
```

Common to all: `id`, `disabled="true"` (draws the `.disabled` token and takes no focus), Tab focus, a press focuses the control. Helpers live in `src/main/bx/polyfill/`.

## Inputs

### `textarea`

A multi line editor. Attributes: `value`, `placeholder`, `maxlength`, `numbers` (line numbers), `submit` (`enter` answers `submit` with the text and clears the field; `alt+enter`, `shift+enter` and `ctrl+enter` make a new line, as in a chat prompt). Keys: typing, `enter` (new line), `backspace` and `delete` (they join lines), arrows, `home`, `end`, `pageup`, `pagedown`, `ctrl+u` (clear the line). Mouse: press places the cursor, the wheel scrolls three lines. Action: `change` with the whole text. Tokens: `input`, `input.focus`, `muted`.

### `number` (alias `stepper`)

Drawn as `-    42 +`. Attributes: `value`, `min`, `max`, `step` (1), `decimals` (0). Keys: `up` or `right` add a step, `down` or `left` subtract, `pageup` and `pagedown` ten steps, `home` goes to `min`, `end` to `max`, digits, `-` and `.` type, `backspace` edits the typed text, `enter` commits it, `escape` drops it. Mouse: press the `-` or `+`, the wheel steps. A value is always put inside `min` and `max`. Action: `change` with the number.

### `masked` (alias `maskedinput`)

A pattern field. Attributes: `mask`, `value` (raw characters), `placeholder`. In the mask `9` is a digit, `a` a letter, `*` any character, anything else is a literal: `(999) 999-9999`. Typing skips characters the slot does not take. Keys: typing, `backspace`, `delete`, `left`, `right`, `home`, `end`, `enter`. Actions: `change` with the raw text (no literals), `submit`.

### `password`

Attributes: `value`, `mask` (the shown character, `*`), `maxlength`, `placeholder`. Keys as `input`, plus `ctrl+r` to reveal or hide (action `reveal`) and `ctrl+u` to clear. Actions: `change`, `submit`.

### `slider`

`Vol [====o-------] 30`. Attributes: `value`, `min` (0), `max` (100), `step` (1), `label`, `showvalue` (true). Keys: `left`/`down` and `right`/`up` step, `pageup`/`pagedown` ten steps, `home`, `end`. Mouse: press or drag on the track, the wheel steps. Action: `change` with the number. Tokens: `primary`, `muted`.

## Collections

### `datagrid`

A table with a cell cursor. Children are `column` elements (`key`, `heading`, `width` or `fill`, `editable`).

| Attribute | Meaning |
| --- | --- |
| `rows` | An array of structs |
| `sortable` | `s` or a header press sorts, the same column again flips |
| `filterable` | `/` starts a filter, a footer shows the text and the row count |
| `resizable` | `<` and `>` change the cursor column, or drag the `|` after a header |
| `editable` | All columns can be edited, else only columns with `editable` |

Keys: arrows move the cell, `pageup`, `pagedown`, `home`, `end` move the row, `/` filter (type, `enter` or `escape` leaves it), `escape` outside the filter clears it, `e` or `f2` edit the cell (`enter` saves, `escape` cancels), `enter` activates the row. Mouse: press a cell, press a header to sort, drag the divider to resize, wheel.

Actions: `change` (the row), `cell` (`{ key, row }`), `activate` (the row), `sort` (`{ key, desc }`), `filter` (text), `resize` (`{ key, width }`), `edit` (`{ index, key, value }`, where `index` is the position in `rows`). Edits live in the state and do not change `rows`: apply them on the `edit` action. Tokens: `header`, `selected`, `input`, `muted`.

### `tree`

Attributes: `nodes`, an array of `{ id, label, children, expanded }`. A row shows `> ` for the cursor, the indent, `-` for an open node, `+` for a closed one. Keys: `up`, `down`, `home`, `end`, `pageup`, `pagedown`, `right` (open, or go to the first child), `left` (close, or go to the parent), `space` toggle, `enter` activate. Mouse: press the marker to toggle, a row to select, wheel. Actions: `change` (the node), `activate` (the node), `toggle` (`{ id, open }`). Without an `id` a node is named by its path such as `1.2`.

## Date and time

### `datepicker`

A month calendar, 22 columns and 8 rows. Attributes: `value` (`yyyy-mm-dd`), `today` (the day to mark, the app sets it so screens are stable), `min`, `max`, `weekstart` (`sun` or `mon`). The cursor day shows as `[15]`, the chosen day as `(15)`. Keys: arrows move a day or a week, `pageup`/`pagedown` a month, `shift` with them a year, `home` and `end` the first and last day, `t` today, `enter` or `space` choose. Mouse: press a day, press `<` or `>` in the header. Actions: `change` (cursor date), `select` (chosen date). The date math is in `Calendar`, with no runtime date functions, so both runtimes agree.

### `timepicker`

`<09>: 30`. Attributes: `value` (`hh:mm` or `hh:mm:ss`), `seconds`, `format` (`24` or `12`), `step` (minutes a key moves). The active part is between `<` and `>`. Keys: `left`/`right` pick a part, `up`/`down` change it and wrap, digits type (two digits move to the next part), `a` and `p` set AM or PM in 12 hour mode, `enter` chooses. Mouse: press a part, wheel changes it. Actions: `change` and `select` with the 24 hour text.

## Forms

### `form`

Children are fields: `input`, `password`, `masked`, `number`, `textarea`, `checkbox`, `select`, `slider`, `datepicker`, `timepicker`. They stay real children, so Tab and the mouse work as usual. The form draws the label column, an error line under each field and a submit button, and keeps a copy of the values.

Form attributes: `submit` (button text), `labelwidth`. Field attributes: `name`, `label`, `required`, `minlength`, `maxlength`, `pattern` (a regular expression the whole value must match), `message` (the text for a failed pattern), `validator` (a function `( value, values )` that returns an error text or `""`), `height`, `text` (the caption of a check box).

The submit button answers `submit` with the struct of values, or `invalid` with the struct of errors, with the form id as target. After a failed submit the errors show under the fields and stay current while the user fixes them, with a summary under the button. `Form::validate( fields, values )` is public for code that validates without drawing.

## Media and text

### `markdown` (alias `md`)

Attributes: `text`, `wrap` (true), `tail` (false; keep the last rows in view as the text grows until the user scrolls up, as a chat transcript does). Headings, paragraphs, bullet and numbered lists, block quotes, fenced code (colored when the fence names a language), rules, and the inline `**bold**`, `*italic*`, `` `code` `` and `[link](url)`. Tables and html show as text. Keys: scroll keys. Mouse: wheel. Action: `scroll`. Tokens: `md.h1`, `md.h2`, `md.h3`, `md.bold`, `md.italic`, `md.code`, `md.quote`, `md.link`, `md.rule`.

### `syntax` (aliases `syntaxview`, `code`)

Attributes: `text`, `language`, `numbers` (true). Languages: `boxlang` (`bx`, `bxs`, `bxm`, `cfml`), `javascript` (`js`, `ts`), `json`, `sql`, `bash` (`sh`), `python` (`py`), `java`, `html` (`xml`), `yaml` (`yml`), `text`. Keys: scroll keys, `left` and `right` scroll sideways. Action: `scroll`. Tokens: `syntax.keyword`, `syntax.type`, `syntax.string`, `syntax.number`, `syntax.comment`, `syntax.operator`, `syntax.function`, `syntax.tag`, `syntax.gutter`.

The tokenizer is `Tokenizer::tokenize( language, text )` and gives an array of lines, each an array of `{ text, kind }`. It knows comments, strings, numbers, words, operators and html tags. It is a scanner, not a parser, which is enough to color code.

### `image`

Attributes: `pixels` (rows of `#rrggbb`, `#rgb` or color names), `ppm` (P3 text), `mode` (`auto`, `halfblocks`, `text`), `images` (the engine capability, used by `auto`), `alt`. `halfblocks` draws two pixels per cell: the top pixel is the foreground of an upper half block, the bottom pixel the background. `text` is the fallback for terminals without color, a ramp of characters by brightness. The image is scaled to fit and keeps its shape. Not focusable.

Sixel and kitty graphics are not drawn: the cell buffer holds characters, not raw sequences. `capabilities().images` already reports `kitty`, so a raw path can be added to the engines later.

## Theme tokens

The default theme is not changed. A token the theme does not define falls back to a built in style (`Kit::defaults()`), and a theme that defines it wins.

| Token | Default | Used by |
| --- | --- | --- |
| `syntax.keyword` | magenta bold | syntax, markdown fences |
| `syntax.type` | cyan | syntax |
| `syntax.string` | green | syntax |
| `syntax.number` | yellow | syntax |
| `syntax.comment` | bright black italic | syntax |
| `syntax.operator` | red | syntax |
| `syntax.function` | blue | syntax |
| `syntax.tag` | blue bold | syntax |
| `syntax.gutter` | dim | syntax line numbers |
| `md.h1`, `md.h2`, `md.h3` | cyan bold | markdown headings |
| `md.bold`, `md.italic` | bold, italic | markdown |
| `md.code` | yellow | markdown code |
| `md.quote` | bright black italic | markdown quotes |
| `md.link` | blue underline | markdown links |
| `md.rule` | dim | markdown rules |
| `error` | red | form errors |
| `calendar.today`, `calendar.off` | cyan bold, dim | date picker |

## Not in M8

Sixel and kitty drawing, a range slider with two handles, a tree table, autocomplete, a search box, a file picker, breadcrumbs, a pager. The reasons are in the [M8 plan](../m8.md).

## Controls added after M8

`rangeslider` (low, high, min, max, step; space switches the handle), `breadcrumbs` (items, folding with `...`), `pager` (page, pages or total and size), `searchbox` (a `/` prompt, a count and a clear key), `treetable` (tree nodes with `column` children), `autocomplete` (options, `match` contains or prefix, `free`) and `filepicker` (path, filter globs, `dirsonly`, `hidden`). Each is a tag of the same name and each has DocBox comments in `controls/`. Markdown tables in the `markdown` control are drawn as real tables with the column alignment of the delimiter line.

Images: the `image` control takes `src` (a path or binary) next to `pixels` and `ppm`. `Decoder::decode( source, maxWidth, maxHeight )` returns `{ width, height, rows }`: ImageIO on the JVM, the `imageDecode` BIF on MatchBox. `protocol` picks `auto`, `kitty`, `sixel`, `halfblocks` or `text`. See [deferred.md](../deferred.md).
