#x = 1; y = 5*x + 15;

#x - $s0
#y - $s1

ori $s0,$zero,1

or $t0,$zero,$s0
add $t0,$t0,$s0
add $t0,$t0,$t0
add $t0,$t0,$s0

addi $s1,$t0,15