# TEST: logic.asm
# Tabla 3:
# and, or: operandos con unos en los 16 bits altos.
#
# Resultados esperados en el TTY: AO
# A = resultado de AND (bits bajos: 0x41)
# O = resultado de OR  (bits bajos: 0x4F)

.text
.globl main

main:
    # AND
    li   $t0, 0xFFFF0041
    li   $t1, 0xFFFF007F
    and  $t2, $t0, $t1       # 0xFFFF0041 -> 'A'

    # OR 
    li   $t3, 0xFFFF0041
    li   $t4, 0xFFFF004E
    or   $t5, $t3, $t4       # 0xFFFF004F -> 'O'

    # Imprimir resultados 
    add  $a0, $t2, $zero
    li   $v0, 11
    syscall

    add  $a0, $t5, $zero
    li   $v0, 11
    syscall

    # Terminar 
    li   $v0, 10
    syscall
