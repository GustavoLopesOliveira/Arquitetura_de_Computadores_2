#a - s0
#b - s1
#c - s2
#d - s3
#x - s4
#y - s5

# a =2; b =3; c =4; d =5; x = (a+b) - (c+d); y = a – b + x; b = x – y; 

ori $s0,$zero,2
ori $s1,$zero,3
ori $s2,$zero,4
ori $s3,$zero,5

add $t0,$s0,$s1
add $t1,$s2,$s3
sub $s4,$t0,$t1

sub $t0,$s0,$s1
add $s5,$t0,$s4

sub $s1,$s4,$s5
