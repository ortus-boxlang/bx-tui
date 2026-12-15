# A short fake shell session for the replay pane. examples/terminal/record.bxs records it in a pseudo-terminal.
p() { printf '\033[1;32mbx\033[0m:\033[1;34m~/app\033[0m$ '; }
t() { p; sleep 0.05; printf '%s\n' "$1"; sleep 0.05; }
t 'ls'
printf '\033[1;34mconfig\033[0m  \033[1;34mmodels\033[0m  \033[1;34mviews\033[0m  Launcher.bx\n'; sleep 0.05
t 'git status -s'
printf ' \033[31mM\033[0m views/main.bxm\n\033[31m??\033[0m notes.txt\n'; sleep 0.05
t 'echo hello from a pty'
echo hello from a pty; sleep 0.05
t 'seq 1 4 | sed "s/^/line /"'
seq 1 4 | sed 's/^/line /'; sleep 0.05
t 'echo styles'
printf '\033[7m reverse \033[0m \033[1mbold\033[0m \033[4munderline\033[0m \033[38;5;208m256\033[0m \033[38;2;120;200;255mrgb\033[0m\n'; sleep 0.05
p
