printf 'abcdef'; sleep 0.05
printf '\033[3D'; printf 'X'; sleep 0.05
printf '\033[1;1H'; printf '\033[2@'; printf 'IN'; sleep 0.05
printf '\033[1;5H\033[2P'; sleep 0.05
printf '\033[2;1Hsecond\nthird\nfourth'; sleep 0.05
printf '\033[3;1H\033[L'; printf 'ins'; sleep 0.05
printf '\033[2;1H\033[M'; sleep 0.05
printf '\033[1;1H\033[3X'; sleep 0.05
printf '\033[6;1H0123456789012345678901234'; sleep 0.05
printf '\033[5;1Htab\tstop\tmore\bX'
