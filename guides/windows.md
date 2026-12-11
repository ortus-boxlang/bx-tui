---
title: Windows
order: 18
summary: The in-app window manager: modals, popovers, toasts, drawers and the palette, with move and resize.
---

# Windows

```boxlang
id = context.openWindow( { kind : "modal", title : "Quit?", width : 30, height : 5, content : element } );
context.closeWindow( id );          // without an id the top window closes
context.toast( "Saved", "info" );   // goes away after 3 seconds
context.confirm( "Reset?", ( c ) => ..., ( c ) => ... );   // enter or y is yes, escape or n is no
context.palette();
```

`content` is an element tree, or a `function( context )` that gives one. The window draws a titled box around it, after the main view, in z order.

## Kinds

| Kind | Placed | Notes |
| --- | --- | --- |
| `modal` | Centered | Traps focus and keys. Always above the other windows. Heavy border |
| `popover` | Centered | A normal window |
| `toast` | Bottom right | Not focusable. Closes by itself or on a click |
| `palette` | Near the top | Traps focus. Used by the command palette |
| `drawer` | Right edge, full height | |

## Moving and resizing

- Mouse: press on the title and drag to move, press on the bottom right corner and drag to resize, click the `x` mark in the title row to close. A press raises the window.
- Keyboard: `ctrl+arrows` move the top window, `ctrl+shift+arrows` resize it.
- A window always stays on screen and is at least 8 columns by 3 rows. When the terminal resizes, windows are pulled back inside.

## Focus and input

While a modal or palette is open, mouse events outside it are dropped and the global key bindings are off. The key scope of the top window is `window:<id>`, so a window binds its own keys:

```boxlang
app.bind( "enter", "dialog.ok", "window:" & id );
```

Closing a window removes the bindings of its scope.

## Event order in the run loop

resize, then the window manager for the mouse, then the palette when open, then window keyboard move and resize, then the key bindings of the active scopes, then the view controls. The view is drawn first and the windows over it.

## API

`Windows`: `open`, `close`, `closeTop`, `has`, `get`, `list`, `top`, `focus`, `trapped`, `scopes`, `move`, `resize`, `hitTest`, `handleMouse`, `handleKey`, `advance`, `setScreen`, `draw`. `app.windows()` returns the manager.
