.data
	x: .word 0x186a00 
	y: .word 0x13880 
	z: .word 0x61a80

.text
.globl main

main:
	lui $t0,0x1001
	
	lw $t1,0 ($t0)
	srl $t1,$t1,4
	
	lw $t2,4 ($t0)
	srl $t2,$t2,4
	
	lw $t3,8 ($t0)
	
	mult $t1,$t2
	mflo $t4
	
	div $t4,$t3
	
	mflo $t5
	sw $t5,12($t0)
	
