ori $t0,$zero,0x1234
sll $t0,$t0,16
ori $t0,$t0,0x5678


srl $t1,$t0,24

sll $t2,$t0,8
srl $t2,$t2,24

sll $t3,$t0,16
srl $t3,$t3,24

sll $t4,$t0,24
srl $t4,$t4,24