# TEST: bitwise_immediates.asm
# Tabla 3:
# andi y ori con bit 15 del inmediato = 1.
# lui con bit 15 del inmediato = 1.
#
# Salida esperada: ABC

.text
.globl main

main:
    # ANDI: inmediato con bit 15 = 1 
    li   $t0, 0xFFFF8041
    andi $t1, $t0, 0x8041     # Resultado: 0x00008041
    # Byte bajo = 0x41 -> 'A'

    # ORI: inmediato con bit 15 = 1 
    li   $t2, 66               # 0x42
    ori  $t3, $t2, 0x8042     # Resultado: 0x00008042
    # Byte bajo = 0x42 -> 'B'

    #  LUI: inmediato con bit 15 = 1 
    lui  $t4, 0x8043           # Resultado: 0x80430000
    srl  $t5, $t4, 16         # Resultado: 0x00008043
    # Byte bajo = 0x43 -> 'C'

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

    # Terminar
    li   $v0, 10
    syscall