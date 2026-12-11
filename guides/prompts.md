---
title: Prompts and wizard
order: 20
summary: Inline prompts and the wizard.
---

# Prompts and wizard

Prompts ask one question in inline mode, the way a command line tool does. They run the same engine and the same controls as an app, so on the memory engine you can send keys and read the screen.

```bx
session = tui( mode = "inline", height = 6 );
ask     = new bxModules.bxtui.mvc.Prompts( session );
name    = ask.text( "Your name?", { default : "Bob" } );
pass    = ask.password( "Password?" );
ok      = ask.confirm( "Continue?", true );
color   = ask.select( "Color?", [ "red", "green", "blue" ] );
colors  = ask.multiselect( "Colors?", [ "red", "green", "blue" ] );
```

| Prompt | Keys | Answer |
| --- | --- | --- |
| `text( message, { default, validate } )` | type, Enter | string |
| `password( message, { validate } )` | type (shown as stars), Enter | string |
| `confirm( message, default )` | `y`, `n`, Enter takes the default | boolean |
| `select( message, choices, { default } )` | Up, Down, Enter | the value |
| `multiselect( message, choices, { default } )` | Up, Down, Space checks, Enter | array |

`choices` is an array of values or of `{ value, label }`. `validate` is a function that gets the value and returns an error text, or an empty string when it is fine. The text shows under the field and the prompt stays open. Escape cancels: the prompt returns its default and `ask.cancelled()` is true. A memory engine with no more input also cancels.

## Wizard

A wizard is a list of steps, each with fields, and a summary at the end.

```bx
wizard = new bxModules.bxtui.mvc.Wizard( [
	{ title : "Account", fields : [
		{ name : "user", label : "User name", type : "text", required : true },
		{ name : "pass", label : "Password", type : "password" } ] },
	{ title : "Plan", fields : [
		{ name : "plan", label : "Plan", type : "select", options : [ "free", "pro" ], default : "free" } ],
	  validate : ( values ) => values.plan == "pro" && !len( values.pass ) ? "Pro needs a password." : "" }
], { title : "Sign up" } );
values = wizard.run( session );     // a struct, or null when cancelled
```

Field types: `text`, `password`, `select`, `checkbox`, `multiselect`. A field has `required` and `validate( value )`; a step has `validate( values )`. Back and Next buttons move between steps and a required or invalid field blocks Next with a message. The last step is a summary with Finish.

In an app, `wizard.open( app, ( values ) => ... )` shows it as a modal window; Escape cancels it.

## Many prompts in one session

A session may run any number of prompts one after the other, also after a confirm on the inline mode. The Memory engine keeps the real terminal size when an inline frame is shorter than the screen, so the next prompt is drawn where it can be focused.
