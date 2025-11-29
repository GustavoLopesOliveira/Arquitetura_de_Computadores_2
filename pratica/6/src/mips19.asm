.data
	x: .word 8
	y: .word 2

.text
.globl main
main:
	ori $t2, $zero, 0x1001
	sll $t2, $t2, 16

	lw $s0, 0($t2)
	lw $s1, 4($t2)
	ori $s2, $zero, 0

	beq $s0, $zero, store2
	beq $s1, $zero, store2

	addi $t0, $zero, 0
	addi $t1, $zero, 0

	or $t3, $s0, $zero
	or $t4, $s1, $zero

cont1:
	addi $t0, $t0, 1
	srl $t3, $t3, 1
	bne $t3, $zero, cont1

cont2:
	addi $t1, $t1, 1
	srl $t4, $t4, 1
	bne $t4, $zero, cont2

check:
	slti $t5, $t0, 32
	slti $t6, $t1, 32
	add $t7, $t5, $t6
		
	slti $t7, $t7, 2
	beq $t7, $zero, multi2

multi1:
	mult $s0, $s1
	mflo $s2
	mfhi $s3
	j store1
	
multi2:
	mult $s0, $s1
	mflo $s2
	j store2

store1:
	sw $s2, 8($t2)
	sw $s3, 12($t2)
	j fim

store2:
	sw $s2, 8($t2)

fim:
