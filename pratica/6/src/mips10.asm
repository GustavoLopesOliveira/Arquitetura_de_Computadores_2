#y = 127x – 65z + 1
.text
	lui $t0,0x1001
	
	lw $t1,0($t0)
	lw $t2,4($t0)
	
	or $t3,$t1,$zero
	sll $t1,$t1,7
	sub $t1,$t1,$t3
	
	or $t3,$t2,$zero
	sll $t2,$t2,6
	add $t2,$t2,$t3
	
	sub $t1,$t1,$t2
	
	addi $t1,$t1,0x0001
	
	sw $t1,8($t0)
	


.data
	x: .word 5
	z: .word 7
	y: .word 0
	