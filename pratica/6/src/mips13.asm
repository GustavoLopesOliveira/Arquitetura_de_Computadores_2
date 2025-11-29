.data
	a: .word 12
	
	
.text
.globl main

main:
	lui $t0,0x1001
	lw $s0,0($t0)
	
	srl $t1,$s0,31
	ori $t2,$zero,0x0001
	
	bne $t1,$t2,nequal_1
	sub $s0,$zero,$s0
	
nequal_1:
	sw $s0,0($t0)
		
	