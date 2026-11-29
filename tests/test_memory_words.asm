# TEST: memory_words.asm
# Tabla 3:
# lw y sw con desplazamientos positivos y negativos.
#
# Salida esperada: AB

.text
.globl main

main:
    la   $t0, buffer

    # SW y LW con desplazamiento positivo 
    li   $t1, 65
    sw   $t1, 8($t0)           # buffer + 8
    lw   $t2, 8($t0)           # Recuperar 65 -> 'A'

    # SW y LW con desplazamiento negativo 
    addi $t3, $t0, 8           # Base = buffer + 8
    li   $t4, 66
    sw   $t4, -4($t3)          # buffer + 4
    lw   $t5, -4($t3)          # Recuperar 66 -> 'B'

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

.data
buffer: .word 0, 0, 0