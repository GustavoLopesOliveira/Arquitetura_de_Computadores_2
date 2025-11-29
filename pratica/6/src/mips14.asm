.data
	a: .word 15

.text
.globl main

j main

impar:
	ori $t3,$zero,0x0001
	j retorno
	

main:
	lui $t0,0x1001
	lw $t1,0($t0)
	
	sll $t1,$t1,31
	srl $t1,$t1,31
	
	ori $t2,$zero,0x0001

	beq $t1,$t2,impar
	ori $t3,$zero,0x0000
retorno:
	
	sw $t3,0($t0)
	
	