#x = 3; y = 4 ; z = ( 15*x + 67*y)*4 

ori $s0,$zero,3
ori $s1,$zero,4

or $t0,$zero,$s0

add $t0,$t0,$t0
add $t0,$t0,$t0
add $t0,$t0,$t0
add $t0,$t0,$t0
sub $t0,$t0,$s0


or $t1,$zero,$s1

add $t1,$t1,$t1
add $t1,$t1,$t1
add $t1,$t1,$t1
add $t1,$t1,$t1
add $t1,$t1,$t1
add $t1,$t1,$t1

add $t1,$t1,$s1
add $t1,$t1,$s1
add $t1,$t1,$s1

add $t2,$t0,$t1

add $t2,$t2,$t2
add $s2,$t2,$t2



