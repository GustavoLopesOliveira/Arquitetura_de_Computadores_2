.data
	x: .word 3
	y: .word 3

.text
.globl main
main:
	ori $t0, $zero, 0x1001 
	sll $t0, $t0, 16

	lw $s0, 0 ($t0)
	lw $s1, 4 ($t0) 

	ori $s2, $zero, 1 

	ori $t1, $zero, 0
	ori $t2, $zero, 0
	ori $t3, $zero, 0 
	ori $t4, $s0, 0 

pot:
	addi $t1, $t1, 1
	ori $t2, $zero, 0
	ori $t3, $zero, 0
	bne $t1, $s1, multi
	j fim
	
multi:
	add $t3, $t3, $t4
	addi $t2, $t2, 1 
	bne $t2, $s0, multi 
	ori $t4, $t3, 0 
	j pot
	
fim:
	add $s2, $zero, $t4 
	sw $s2, 8 ($t0) 
