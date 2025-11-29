.text
	lui $t0,0x1001
	
	lw $t1,0($t0)
	lw $t2,4($t0)
	
	add $t1,$t1,$t2
	
	lw $t2,8($t0)
	
	add $t1,$t1,$t2
	
	lw $t2,12($t0)
	add $t1,$t1,$t2
	
	lw $t2,16($t0)
	add $t1,$t1,$t2
	
	sw $t1,16($t0)

.data 
	x1: .word 15
	x2: .word 25
	x3: .word 13
	x4: .word 17
	soma: .word -1


