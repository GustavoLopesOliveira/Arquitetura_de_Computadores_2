# y = x – z + 300000

.text
	lui $t0,0x1001
	
	lw $s0,0($t0)
	lw $s1,4($t0)
	
	sub $t1,$s0,$s1
	
	addi $t2,$zero,5000
	addi $t3,$zero,60
	mult $t2,$t3
	mflo $t2
	
	add $t1,$t1,$t2
	
	sw $t1, 8($t0)
	

.data
	x: .word 100000
	z: .word 200000
	y: .word 0