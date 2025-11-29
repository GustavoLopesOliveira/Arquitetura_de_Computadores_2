# int ***x; 

.data
	x: .word 5
	p1: .word x
	p2: .word p1

.text
.globl main

main:
	lui $t0,0x1001
	addi $t0,$t0,8 # int***
	
	lw $t0,0($t0)# int **
	lw $t0,0($t0)# int *
	lw $t1,0($t0)# int
	
	add $t1,$t1,$t1
	
	sw $t1,0($t0)
	
	

	

