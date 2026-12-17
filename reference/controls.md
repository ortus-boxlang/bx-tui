---
title: Controls
order: 2
summary: Every core control, its attributes, keys, mouse and actions.
---

# Controls

Every core control is a class in `src/main/bx/controls/`. An element is a struct `{ type, attributes, children }` and the type is the control name. The reference below is taken from the class comments, so it stays true to the code. Each control has a golden record in `src/test/resources/golden/controls/` that checks what it draws, its keys, its mouse and its disabled state on BoxLang and on [MatchBox](https://matchbox.boxlang.io) (RUST). See [testing](../guides/testing.md).

## Common to every control

- Layout hints on a child: `width` or `height` (fixed), `min`, `max`, `fill` (weight, default 1).
- `autofocus="true"` gives the element the focus when nothing has it yet (the first draw).
- `id` names an element. Without one it gets a position such as `e0_2`.
- `disabled="true"` draws the `.disabled` theme token and takes no focus or input.
- Tab and Shift+Tab move focus between focusable controls. A press focuses the control under it.
- Input answers with an **action**: `{ name, value, target }`. Wiring actions to `x-on:` and `@` attributes comes in M7.
- Colors come from the [theme](themes.md) tokens, never from the control.

Use `Interaction` to draw and to send events:

```boxlang
ui = new bxModules.bxtui.core.Interaction( root, theme )
ui.draw( frame )
action = ui.handle( Event::key( "tab" ) )
```

## Layout

### `panel` (also `window` and `card`)

A box with a border, a title and optional text, and its children stacked top to bottom. One class draws the
window, panel and card elements.

  window   the root box
  panel    a box with a title and text
  card     a panel with one cell of padding at the sides

Attributes: title, text, border ("ascii", "rounded" or "heavy", default ascii), gap (between children).
Theme tokens: border, border.focus, title.

### `row`

Children placed side by side, with no border. Attribute: gap (cells between children).

### `column`

Children stacked top to bottom, with no border. Attribute: gap. Inside a table, a column element only describes a
table column and is read by the table.

### `grid`

Children laid out in equal cells, row by row. Attributes: columns (default 2), gap.

### `stack`

Children drawn on top of each other in the same area, later ones over earlier ones. With the active attribute (counted
from 1) only that child is drawn, which is how tabs and wizards switch panes.

### `split`

A split pane: two children with a divider you can move. Attributes: direction ("row" side by side, the default, or
"column" stacked), ratio (percent for the first child, default 50).
Keys when focused: the arrow keys along the split move the divider by 5 percent. Mouse: press the divider, then press
or drag where it should go. The action is "resize" with the new ratio.

### `scroll`

A scroll view: its first child is drawn at a taller size (the content attribute, in rows) and a window of it is
shown, with a scroll bar at the right edge. Keys: up, down, page up, page down, home, end. The mouse wheel scrolls three
rows. The content is shown but is not interactive in M4.

### `spacer`

Empty space. Give it a width or height to push other elements apart.

### `divider`

A line. Attributes: vertical (true for an up and down line), label (text set into a horizontal line).
Theme token: border.

## Text

### `label`

One line of text. Attributes: text, align ("left", "center" or "right"), style (a theme token such as "danger",
default "text").

### `text`

Styled text: the spans attribute is an array of structs { text, style } drawn one after another on one line, each
with its own theme token. Without spans it draws the text attribute in the style token.

### `paragraph`

Text wrapped at spaces to the width of its area. Attributes: text, align, style.

### `log`

A log viewer. Attributes: lines (an array of strings), filter (show only lines that contain this text, ignoring
case), tail (true by default: show the end of the log). Keys: up and down scroll by a line, page up and page down by a
page, end jumps back to the tail. The mouse wheel scrolls three lines. The action is "scroll" with how far back from the
end the view is.

## Choice

### `button`

A push button drawn as [ Label ]. Attributes: label, disabled. Keys: enter or space. Mouse: press inside. The
action is "click" with the label. Theme tokens: button, button.focus, button.disabled.

### `checkbox`

A check box drawn as [x] Label. Attributes: label, checked, disabled. Keys: space or enter. Mouse: press. The
action is "change" with true or false.

### `checkboxgroup`

Several check boxes in a column. Attributes: options (strings or { value, label }), value (the checked values
at the start). Keys: up and down move the cursor, space or enter toggle. Mouse: press a row. The action is "change" with
the array of checked values.

### `radiogroup`

A choice of one, drawn as (*) Label rows. Attributes: options, value (the chosen value at the start). Keys: up
and down choose the previous or next. Mouse: press a row. The action is "change" with the chosen value.

### `toggle`

A switch drawn as [ ON] or [OFF] and a label. Attributes: label, on, disabled. Keys: space or enter. Mouse: press.
The action is "change" with true or false.

### `segmented`

A row of choices, the chosen one in brackets: [Day]  Week  Month. Attributes: options, value. Keys: left and
right. Mouse: press an option. The action is "change" with the chosen value.

### `select`

A drop down. Closed it shows [ Choice v ]. Open it shows the options on the rows below, so give it a height of one
plus the number of options. Attributes: options, value, placeholder. Keys: enter or space open it, up and down move,
enter chooses, escape closes. Mouse: press the head to open or close, press an option to choose it. The action is
"change" with the chosen value.

### `listbox` (also `list`)

A list of items with one selected, shown as "> item". The list element is the same control. Attributes: options
(strings or { value, label }). Keys: up, down, home, end, page up, page down move (action "change"), enter activates
(action "activate"). Mouse: press a row to select it, the wheel scrolls three rows.

### `multiselect`

A list where several items can be checked, shown as "> [x] item". Attributes: options, value (the checked values
at the start). Keys: the arrow keys move, space toggles (action "change" with the array of checked values), enter
activates. Mouse: press a row to toggle it.

## Input

### `textinput` (also `input`)

A one line text field. Attributes: value (at the start), placeholder, password (show * instead of the text),
maxlength. Empty space in the field shows as underscores so its size is visible. Keys: typing, backspace, delete, left,
right, home, end, ctrl+u (clear), enter (action "submit"). Mouse: press to place the cursor. Typing and deleting answer
with "change" and the new text.

## Collections

### `table`

A table: the children are column elements (key, heading, width or fill), the rows attribute is an array of structs.
Without selectable or sortable it only shows the rows. Attributes: rows, selectable (a row can be chosen, shown as "> "),
sortable (a column header sorts, shown as ^ or v).
Keys when selectable: up, down, home, end, page up, page down (action "change" with the row), enter (action "activate"),
and "s" sorts by the next column when sortable. Mouse: press a row to select it, press a header to sort, the wheel scrolls.

## Navigation

### `tabs`

Tabs over panes. The children are the panes, and the title attribute of each child is its tab label. The bar is
one line, then a rule, then the chosen pane. The chosen tab shows in brackets. Keys: left and right. Mouse: press a tab.
The action is "change" with the label of the chosen tab.

### `menubar`

A menu bar. The menus attribute is an array of { label, items }, where an item is a string or { label, action }.
Closed it is one line: " File  Edit ". Open, the menu drops down on the rows below (give the bar a height of one plus the
longest menu). Keys: left and right switch menu, enter or down opens, up and down move, enter chooses, escape closes.
Mouse: press a label to open or close, press an item to choose it. The action is "select" with the item action, or
"Menu/Item" when it has none.

## Feedback

### `progress`

A progress bar: [=====     ] 50%. Attributes: value, max (default 100), style (a theme token).

### `spinner`

A spinner: | / - and a backslash in turn, then the text attribute. Each tick moves it on. The frame attribute fixes the
frame, which tests use.

### `gauge`

A labelled meter: CPU [=====     ] 42/100. The bar is green below 70 percent, yellow to 90 and red above. Attributes:
label, value, max (default 100).

### `sparkline`

A small chart of a series on one line. Attributes: values (numbers), max (default: the largest value), unicode
(true for block characters, otherwise the ASCII levels " ._-=+*@"). Shows the last values that fit.

### `heat`

A heat strip: one cell per value from 0 to 1, in a character that grows with the value (" .:oO@") and a
color that goes green, yellow, red. Attribute: values.

### `cellgrid`

A board of cells in rows and columns with a cursor, for games, calendars and pixel editors. Attributes: cells (an
array of rows, each an array of cells; a cell is a string or `{ text, style }` where style is a theme token),
cellWidth (the columns one cell takes, default 2), cursor (`{ row, col }`, where the cursor starts; a new value moves
it). Keys: up, down, left, right, home and end move the cursor (action "change" with `{ row, col }`), enter and space
activate the cell under it (action "activate" with `{ row, col, button : "left" }`). Mouse: a press on a cell moves
the cursor there and activates it, with the button pressed ("left", "middle" or "right"). Other keys are not used, so
the keymap gets them. Theme tokens: `cellgrid`, `cellgrid.cursor` (falls back to `selected`).

```boxlang
<bx:cellgrid id="board" cells="#board.cells()#" cellWidth="3" x-on:change="mines.move" x-on:activate="mines.open" />
```

### `badge`

A short label in a colored chip, drawn as <text>. Attributes: text, kind ("primary", "success", "warning" or
"danger", default "primary").

### `toast`

A short message in a box at the bottom right of its area. Attributes: message, kind (a theme token, default
"primary"), ttl (ticks before it hides, 0 for ever), visible (true by default). Mouse: press it to dismiss (action
"dismiss"). It is hidden once dismissed or when its ticks run out.

### `tooltip`

Wraps its first child and shows a tip on the last row of its area while the pointer is over it. Attribute: tip.

## Polyfill controls

The text area, number, masked and password inputs, slider, data grid, tree, date and time pickers, form, Markdown, syntax view and image are in [Polyfill controls](polyfill-controls.md).

## Notes

- Controls keep no state. `Interaction` keeps a struct per element id, so a redraw is deterministic.
- `scroll` shows its content but the content is not interactive in M4.
- `select` and `menubar` draw their open list inside their own area, so give them the height they need.
- On [MatchBox](https://matchbox.boxlang.io) the ratatui object sends no mouse release or drag, so the split pane is moved with two presses.

## More controls

The range slider, breadcrumbs, pager, search box, tree table, autocomplete and file picker are listed in the [polyfill guide](polyfill-controls.md). Their actions follow the rule of the others: `change` carries the new value, `activate` or `select` a pick, `submit` a confirmed text.
