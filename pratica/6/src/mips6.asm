# x = o maior inteiro possível; y = 300000; z =  x - 4y

ori $t0,$zero,0x7FFF
sll $t0,$t0,16
ori $t0,$t0,0xFFFF
or $s0,$t0,$zero

ori $t0,$zero,50000
addi $t0,$t0,25000
sll $s1,$t0,2

sll $t0,$t0,6
sub $s2,$s0,$t0
