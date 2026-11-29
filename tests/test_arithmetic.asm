# TEST: arithmetic.asm
# Tabla 3:
# add, sub: operandos positivos y al menos un operando negativo.
#
# Resultados esperados en el TTY: ABCD
# A = 30 + 35  = 65  ('A')
# B = 80 - 15  = 65  ('A')
# C = -5 + 70  = 65  ('A')
# D = -5 - (-70)= 65 ('A')

.text
.globl main

main:
    # ADD con operandos positivos
    li   $t0, 30
    li   $t1, 35
    add  $t2, $t0, $t1       # 65 = 'A'

    # SUB con operandos positivos 
    li   $t3, 80
    li   $t4, 15
    sub  $t5, $t3, $t4       # 65 = 'A'

    # ADD con un operando negativo 
    li   $t6, -5
    li   $t7, 70
    add  $s0, $t6, $t7       # 65 = 'A'

    # SUB con operandos negativos 
    li   $s1, -5
    li   $s2, -70
    sub  $s3, $s1, $s2       # 65 = 'A'

    # Imprimir los cuatro resultados 
    add  $a0, $t2, $zero
    li   $v0, 11
    syscall

    add  $a0, $t5, $zero
    li   $v0, 11
    syscall

    add  $a0, $s0, $zero
    li   $v0, 11
    syscall

    add  $a0, $s3, $zero
    li   $v0, 11
    syscall

    # Terminar
    li   $v0, 10
    syscall
