printf '\033[2J\033[Hheader\n'; sleep 0.08
printf '\033[2;5r\033[5;1H'; sleep 0.08
for n in 1 2 3 4 5 6 7 8; do printf "line $n\n"; sleep 0.03; done
printf '\033[r\033[6;1Hfooter'
