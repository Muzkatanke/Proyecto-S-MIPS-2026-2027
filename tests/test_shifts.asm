# TEST: shifts.asm
# Tabla 3:
# sll, srl: shamt = 0 y shamt != 0.
# srl sobre un valor negativo (entran ceros).
#
# Salida esperada: ABCA

.text
.globl main

main:
    # SLL con shamt = 0
    li   $t0, 65
    sll  $t1, $t0, 0          # 65 -> 'A'

    # SLL con shamt != 0
    li   $t2, 33
    sll  $t3, $t2, 1          # 66 -> 'B'

    # SRL con shamt = 0
    li   $t4, 67
    srl  $t5, $t4, 0          # 67 -> 'C'

    # SRL sobre un valor negativo
    li   $t6, -84
    srl  $t7, $t6, 31         # 1
    addi $t7, $t7, 64         # 65 -> 'A'

    # Imprimir resultados
    add  $a0, $t1, $zero
    li   $v0, 11
    syscall

    add  $a0, $t3, $zero
    li   $v0, 11
    syscall

    add  $a0, $t5, $zero
    li   $v0, 11
    syscall

    add  $a0, $t7, $zero
    li   $v0, 11
    syscall

    # Terminar
    li   $v0, 10
    syscall
