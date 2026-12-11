for n in 0 1 2 3 4 5 6 7; do printf "\033[3${n}m${n}\033[0m"; done; printf '\n'; sleep 0.08
for n in 0 1 2 3 4 5 6 7; do printf "\033[9${n}m${n}\033[0m"; done; printf '\n'; sleep 0.08
printf '\033[38;5;208mO\033[0m\033[38;2;255;100;0mR\033[0m\033[44;97mB\033[0m\033[48;5;22mG\033[0m\n'; sleep 0.08
printf '\033[1mbold\033[0m \033[2mdim\033[0m \033[3mital\033[0m \033[4mul\033[0m \033[7mrev\033[0m \033[9mstrike\033[0m\n'; sleep 0.08
printf '\033[1;4;31mmix\033[22mx\033[24my\033[39mz\033[0m end\n'
