# TEST: branches.asm
# Tabla 3:
# beq y bne: tomados y no tomados.
# Al menos un salto hacia atras.
#
# Salida esperada: AACDC

.text
.globl main

main:
    li   $t0, 5
    li   $t1, 5

    li   $t2, 65             
    beq  $t0, $t1, beq_taken
    nop
    addi $t2, $t2, 1        
beq_taken:
    add  $a0, $t2, $zero
    li   $v0, 11
    syscall
  
    li   $t3, 66             
    li   $t1, 7
    beq  $t0, $t1, beq_not_taken
    nop
    addi $t3, $t3, -1        
beq_not_taken:
    add  $a0, $t3, $zero
    li   $v0, 11
    syscall

   
    li   $t4, 67             
    bne  $t0, $t1, bne_taken
    nop
    addi $t4, $t4, 1         
bne_taken:
    add  $a0, $t4, $zero
    li   $v0, 11
    syscall

    li   $t5, 69             
    bne  $t0, $t0, bne_not_taken
    nop
    addi $t5, $t5, -1       
bne_not_taken:
    add  $a0, $t5, $zero
    li   $v0, 11
    syscall

    li   $t6, 3
    li   $t7, 0

loop:
    addi $t7, $t7, 1
    addi $t6, $t6, -1
    bne  $t6, $zero, loop
    nop

    addi $t7, $t7, 64       
    add  $a0, $t7, $zero
    li   $v0, 11
    syscall

    # Terminar 
    li   $v0, 10
    syscall