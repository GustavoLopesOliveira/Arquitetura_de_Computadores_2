.data
	x: .word 10
	y: .word 66
	z: .word 0

.text
.globl main

main:

	lui $t0,0x1001
	
	lw $s0,0($t0)
	lw $s1,4($t0)
	
	or $t9,$s1,$zero
	ori $t8,$zero,0x0001
	
loop:
	add $t2,$t2,$s0
	sub $t9,$t9,$t8
	
	bne $t9,$zero,loop
	
	sw $t2,8($t0)