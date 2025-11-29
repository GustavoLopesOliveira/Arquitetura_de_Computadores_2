.data
    x: .word 6
    y: .word 7
    res_low:  .word 0
    res_high: .word 0

.text
.globl main
main:
    ori $t0, $zero, 0x1001
    sll $t0, $t0, 16

    lw $s0, 0($t0)      # x
    lw $s1, 4($t0)      # y

    ori $t2, $zero, 0   # low
    ori $t3, $zero, 0   # high

loop:
    beq $s1, $zero, fim

    andi $t4, $s1, 1
    beq  $t4, $zero, shift

    addu $t2, $t2, $s0
    sltu $t5, $t2, $s0
    addu $t3, $t3, $t5

shift:
    sll $s0, $s0, 1
    srl $t6, $s0, 31
    sll $t3, $t3, 1
    or  $t3, $t3, $t6
    srl $s1, $s1, 1
    j loop

fim:
    sw $t2, 8($t0)
    sw $t3, 12($t0)
