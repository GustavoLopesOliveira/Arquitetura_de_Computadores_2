#x = 3; 
#y = 4 ;
# z = ( 15*x + 67*y)*4

ori $s0,$zero,3
ori $s1,$zero,4

sll $t0,$s0,4
sub $t0,$t0,$s0

sll $t1,$s1,6
add $t1,$t1,$s1
add $t1,$t1,$s1
add $t1,$t1,$s1

add $t0,$t0,$t1
sll $s2,$t0,2
