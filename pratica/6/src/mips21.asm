.data
	x: .word -2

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
	mult $t2, $s0
	mflo $t2
	addi $t9,$zero,0x0001
	slt $t1, $zero, $s0
	beq $t1,$t9, maior

menorOuIgual:
	addi $t3, $zero, 1
	mult $t2, $s0
	mflo $t2
	add $t3, $t3, $t2
	j fim

maior:
	addi $t3, $t2, 1
		
fim:
	add $s1, $zero, $t3
	sw $s1, 4($t0)
