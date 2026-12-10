#!/usr/bin/env python3
"""
Runs a real bx-tui app inside a pseudo-terminal and checks what a terminal would see: the screen is taken over,
the frame is drawn, a key press ends the app, and the terminal is given back. This is the one test that opens a real
terminal, so it covers what the sink-based specs cannot.

Usage: smoke.py <boxlang home> <fullscreen|inline> [boxlang|matchbox]
Needs: boxlang on the PATH (or MATCHBOX set to a MatchBox built with the tui feature), Linux or macOS.
On MatchBox only fullscreen exists, because matchbox-tui has no inline mode.
"""
import fcntl
import os
import pty
import re
import select
import struct
import sys
import termios
import time

home, mode = sys.argv[1], sys.argv[2]
runtime = sys.argv[3] if len(sys.argv) > 3 else "boxlang"
script = os.path.join(os.path.dirname(os.path.abspath(__file__)), "app.bxs")
env = dict(os.environ, BOXLANG_HOME=home, BXTUI_MODE=mode, BXTUI_ENGINE="ratatui" if runtime == "matchbox" else "tamboui", TERM="xterm-256color", COLORTERM="truecolor", LANG="en_US.UTF-8")
env.pop("NO_COLOR", None)

pid, fd = pty.fork()
if pid == 0:
    if runtime == "matchbox":
        module = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..", "build", "module")
        os.execvpe(os.environ["MATCHBOX"], [os.environ["MATCHBOX"], "--module", module, script], env)
    os.execvpe("boxlang", ["boxlang", script], env)
fcntl.ioctl(fd, termios.TIOCSWINSZ, struct.pack("HHHH", 12, 50, 0, 0))

seen = b""


def wait_for(needle, seconds):
    """Read terminal output until the text shows up or the time is up."""
    global seen
    end = time.time() + seconds
    while time.time() < end:
        ready, _, _ = select.select([fd], [], [], 0.2)
        if ready:
            try:
                data = os.read(fd, 65536)
            except OSError:
                return needle in seen
            if not data:
                return needle in seen
            seen += data
        if needle in seen:
            return True
    return needle in seen


failures = []


def check(name, ok):
    print(("ok   " if ok else "FAIL ") + name)
    if not ok:
        failures.append(name)


# ratatui writes the two words with a cursor move between them, so look for the second word there
drawn = wait_for(b"pty" if runtime == "matchbox" else b"hello pty", 60)
check("the frame is drawn", drawn)
if drawn:
    os.write(fd, b"\x1b[<0;5;3M\x1b[<0;5;3m")  # a mouse click and release
    os.write(fd, b"x")
    time.sleep(0.5)
    os.write(fd, b"q")
done = wait_for(b"RESULT quit", 30)
check("a key press ends the app", done)
time.sleep(0.5)
wait_for(b"never appears", 1)
text = seen.decode("utf-8", "replace")

if mode == "fullscreen":
    check("the alternate screen is entered", "\x1b[?1049h" in text)
    check("the alternate screen is left", "\x1b[?1049l" in text)
else:
    check("inline does not use the alternate screen", "\x1b[?1049h" not in text)
check("mouse reporting is turned on", "\x1b[?1000h" in text)
check("mouse reporting is turned off", "\x1b[?1000l" in text)
check("the cursor is shown again", text.rfind("\x1b[?25h") > text.rfind("\x1b[?25l"))
check("the app saw the key", re.search(r"RESULT quit \d+", text) is not None)

try:
    os.close(fd)
except OSError:
    pass
sys.exit(1 if failures else 0)
