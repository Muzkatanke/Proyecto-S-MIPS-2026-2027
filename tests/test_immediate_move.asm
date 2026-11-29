# TEST: immediate_move.asm
# Tabla 3:
# addi con inmediato negativo.
# addiu mediante pseudoinstruccion li (constante en rango).
# addu mediante pseudoinstruccion move.
#
# Salida esperada: ABC

.text
.globl main

main:
    # ADDI: inmediato negativo
    li   $t0, 70
    addi $t1, $t0, -5         # 70 - 5 = 65 -> 'A'

    # ADDIU: mediante li 
    li   $t2, 66              # 'B' 

    # ADDU: mediante move 
    li   $t3, 67              # 'C'
    move $t4, $t3              

    # Imprimir resultados 
    add  $a0, $t1, $zero
    li   $v0, 11
    syscall

    add  $a0, $t2, $zero
    li   $v0, 11
    syscall

    add  $a0, $t4, $zero
    li   $v0, 11
    syscall

    # Terminar
    li   $v0, 10
    syscall