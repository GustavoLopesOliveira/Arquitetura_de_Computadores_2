.data
	x: .word 3

.text
.globl main
main:
	ori $t0, $zero, 0x1001
	sll $t0, $t0, 16

	lw $s0, 0($t0)
	andi $t1, $s0, 1

	add $t2, $zero, $s0
	mult $t2, $t2
	mflo $t2

	beq $t1, $zero, ehPar

ehImpar:
	mult $t2, $s0
	mflo $t2

	sub $t3, $zero, $t2

	mult $t2, $s0
	mflo $t2
	mult $t2, $s0
	mflo $t2

	add $t3, $t3, $t2
	addi $t3, $t3, 1
	j fim
	
ehPar:
	add $t3, $t2, $t2
	sub $t3, $zero, $t3

	mult $t2, $s0
	mflo $t2

	add $t3, $t2, $t3

	mult $t2, $s0
	mflo $t2

	add $t3, $t2, $t3

fim:
	add $s1, $zero, $t3
	sw $s1, 4($t0)
