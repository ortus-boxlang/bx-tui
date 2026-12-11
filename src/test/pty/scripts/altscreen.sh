printf 'main screen\nprompt$ '; sleep 0.1
printf '\033[?1049h\033[2J\033[1;1HALT SCREEN\033[3;3H\033(0lqqqqqk\033[4;3Hx\033(B edit\033(0x\033[5;3Hmqqqqqj\033(B'; sleep 0.1
printf '\033[?1049lback\n'
