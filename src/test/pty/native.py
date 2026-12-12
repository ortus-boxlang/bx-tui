#!/usr/bin/env python3
"""
Runs a native binary of a baked bx-tui app inside a pseudo-terminal, from an empty folder, and checks what a terminal
would see: the screen is taken over, a frame is drawn, a key press switches the theme, q ends the program with exit
code 0, and the terminal is given back. The empty folder proves the binary needs nothing next to it: no app folder,
no module, no BoxLang.

Usage: native.py <binary> [text that the first frame shows] [key that changes something]
The size is 100 columns by 30 rows. The app gets the fake data provider and a manual sampler, so every run draws the same.
Needs: Linux or macOS, python3.
"""
import fcntl
import os
import pty
import re
import select
import struct
import sys
import tempfile
import termios
import time

binary = os.path.abspath(sys.argv[1])
expected = sys.argv[2].encode() if len(sys.argv) > 2 else b"bxtop"
env = dict(os.environ, BXTOP_PROVIDER="fake", BXTOP_INTERVAL="0", TERM="xterm-256color", COLORTERM="truecolor", LANG="en_US.UTF-8")
env.pop("NO_COLOR", None)

empty = tempfile.mkdtemp(prefix="bxtui-native-")
pid, fd = pty.fork()
if pid == 0:
    os.chdir(empty)
    os.execve(binary, [binary], env)
fcntl.ioctl(fd, termios.TIOCSWINSZ, struct.pack("HHHH", 30, 100, 0, 0))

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


check("the folder the binary runs in is empty", os.listdir(empty) == [])
drawn = wait_for(expected, 30)
check("a frame is drawn", drawn)
before = len(seen)
colors = lambda data: set(re.findall(rb"\x1b\[[0-9;]*[34]8;2;[0-9;]+m", data))
if drawn:
    os.write(fd, b"t")
    wait_for(b"never appears", 1.5)
changed = seen[before:]
first = colors(seen[:before])
check("the theme file was read: t switches to colors the first frame did not use", len(colors(changed) - first) > 0)
os.write(fd, b"q")
status = None
end = time.time() + 15
while time.time() < end:
    done, code = os.waitpid(pid, os.WNOHANG)
    if done:
        status = os.waitstatus_to_exitcode(code)
        break
    wait_for(b"never appears", 0.2)
check("q ends the program with exit code 0", status == 0)
if status is None:
    os.kill(pid, 9)
    os.waitpid(pid, 0)
text = seen.decode("utf-8", "replace")
check("the alternate screen is entered", "\x1b[?1049h" in text)
check("the alternate screen is left", "\x1b[?1049l" in text)
check("the cursor is shown again", text.rfind("\x1b[?25h") > text.rfind("\x1b[?25l"))
check("the folder is still empty (nothing was written next to the program)", os.listdir(empty) == [])
os.rmdir(empty) if not os.listdir(empty) else None

try:
    os.close(fd)
except OSError:
    pass
sys.exit(1 if failures else 0)
