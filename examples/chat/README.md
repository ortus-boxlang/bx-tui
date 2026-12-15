# chat

A chat terminal like the one in BxAgents: a scrolling transcript with Markdown and highlighted code, a prompt that is a text area, slash commands, tool call rows and a fake assistant that streams its answer on a timer. No network and no model: the assistant is a script, so the screens are the same on every run.

![The chat example running](../../docs/assets/recordings/chat.gif)

The recording is played from [`tour.txt`](tour.txt) by `bin/record-examples.sh chat`; the video is [`chat.mp4`](../../docs/assets/recordings/chat.mp4) and the asciicast is [`chat.cast`](../../docs/assets/recordings/chat.cast).

## Run

```text
boxlang examples/chat/Launcher.bx
matchbox --module build/module examples/chat/Launcher.bx
```

Ask for `a function`, `a list of files` or `a table`. With no terminal attached it draws the first frame on the memory engine and prints it.

## What it shows

| Part | Control or feature |
| --- | --- |
| Transcript | `markdown` with `tail="true"`: fenced code blocks are highlighted by the syntax tokens of the theme, lists, quotes and tables are drawn, and the newest rows stay in view until you scroll up |
| Prompt | `textarea` with `submit="true"`, `capture="true"` and `autofocus="true"`: `enter` sends, `alt+enter` adds a line |
| Slash commands | `/help`, `/clear`, `/theme`, `/tools`, `/about`, `/quit`. A menu above the prompt lists the matches while you type a command |
| Tool rows | `- search_docs query="round"  running...` then `ok, 3 matches` |
| Assistant | `models/Assistant.bx` plans an answer from the words of the prompt. `models/Chat.bx` plays the plan on `context.every( 40, ... )`: a wait, a tool call that runs for a while, then the text a word at a time |
| Themes | `themes/midnight.json` (the start theme) and `themes/paper.json`; `/theme paper` switches |
| Keymap | `ctrl+l` clear, `escape` stop the answer, `ctrl+q` quit; the prompt takes every letter |

## Keys

| Key | Does |
| --- | --- |
| `enter` | Send |
| `alt+enter`, `shift+enter` | New line in the prompt |
| `tab` | Move the focus to the transcript, so the arrows and `pageup` scroll it; `tab` again to type |
| `escape` | Stop the answer that is being written |
| `ctrl+l` | Clear the transcript |
| `ctrl+p` | Command palette |
| `ctrl+q`, `ctrl+c` | Quit |

## How it is built

`config/Tui.bx` (theme, keymap), `models/Chat.bx` (transcript, plan player, slash menu), `models/Assistant.bx` (the script), `handlers/Chat.bx` (send, typing, clear, stop and the slash commands) and `views/main.bxm`. The transcript is one Markdown text rebuilt by `Chat.markdown()`, so every message, tool row and note uses the same control.

## Tests

`src/test/bx/specs/ExampleChatSpec.bx` draws thirteen cases at 80 by 24 and compares them with `src/test/resources/golden/examples/chat`, and checks the timer, the slash commands and the themes. Time is moved by hand with `app.timers().advance( ms )`, so a whole answer takes no real time. `src/test/bx/parity/examplechat.bxs` runs four of the cases on MatchBox.

## Quirks

- Two small module additions came out of this example: the `submit` attribute of `textarea` and the `tail` attribute of `markdown` (both in the polyfill guide), plus `autofocus` on any element.
- A text area cannot be cleared from outside; `submit` clears it when it answers.
- The transcript is one control, so a fenced code block has no frame or language label as in BxAgents, only the highlighted lines.
- Letters go to the prompt before the keymap, so the global keys are `ctrl` and `escape` keys.
