
.text
.globl main


main:
	lui $s0,0x1001
	
	ori $s1,$zero,0x0000
	ori $s2,$zero,100
	
inicio:
	beq $s1,$s2,fim # i == 100 jump
	
	add $t0,$s1,$s1 # t0 = 2 * s1
	addi $t0,$t0,0x0001 # t0 += 1
	
	sll $t1,$s1,2 # t1 = 4 * s1
	
	add $t1,$s0,$t1
	sw $t0,0($t1)
	
	addi $s1,$s1,0x0001

	j inicio
fim:

	