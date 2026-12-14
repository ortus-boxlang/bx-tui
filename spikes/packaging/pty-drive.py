#!/usr/bin/env python3
"""Runs a command in a pseudo terminal, sends keys, and prints how it went. A stand-in for a real terminal (none here).
Usage: pty-drive.py <keys> <cmd> [args...]   keys: text sent after 4 s, e.g. 'uuq'. Prints byte count, whether the alt screen
was entered and the exit code."""
import os, pty, sys, time, select, struct, fcntl, termios
keys = sys.argv[1]; cmd = sys.argv[2:]
pid, fd = pty.fork()
if pid == 0:
    os.environ["TERM"] = "xterm-256color"; os.execvp(cmd[0], cmd)
fcntl.ioctl(fd, termios.TIOCSWINSZ, struct.pack("HHHH", 24, 80, 0, 0))
out = b""; t0 = time.time(); sent = False
while True:
    r, _, _ = select.select([fd], [], [], 0.2)
    if r:
        try: d = os.read(fd, 65536)
        except OSError: break
        if not d: break
        out += d
    if not sent and time.time() - t0 > float(os.environ.get("KEYDELAY", "5")):
        
        import re as _re
        for k in _re.findall(r"\x1b\[[A-Z]|.", keys, _re.S):
            os.write(fd, k.encode()); time.sleep(0.4)
        sent = True
    if time.time() - t0 > 40: os.kill(pid, 9); break
_, st = os.waitpid(pid, 0)
txt = out.decode("utf8", "replace")
print("bytes", len(out), "alt-screen-enter", "\x1b[?1049h" in txt, "exit", os.waitstatus_to_exitcode(st), "secs", round(time.time()-t0,1))
import re
plain = re.sub(r"\x1b\[[0-9;?]*[A-Za-z]|\x1b[()][A-Z0-9]|\x1b[=>]", "", txt)
for needle in ["sampleapp", "Count", "History", "step 1", "Goal"]:
    print(needle, needle in plain)
m = re.findall(r"Goal 25[^│]*│[^│]*│", plain); 
print("count-digits-after-keys:", re.findall(r"\|_\||_ _", plain)[:1])
open(os.environ.get("DUMP", "/dev/null"), "w").write(plain)
