# TEST: comparisons.asm
# Tabla 3:
# slt, slti: resultado 1 y 0.
# Comparacion con negativo: signed vs unsigned.
#
# Salida esperada: 101101

.text
.globl main

main:
    # SLT: resultado verdadero
    li   $t0, 5
    li   $t1, 10
    slt  $t2, $t0, $t1       # 5 < 10 -> 1

    # SLT: resultado falso
    li   $t3, 10
    li   $t4, 5
    slt  $t5, $t3, $t4       # 10 < 5 -> 0

    # SLT: comparación con negativo 
    li   $t6, -1
    li   $t7, 1
    slt  $s0, $t6, $t7       # -1 < 1 -> 1 (signed)

    # SLTI: resultado verdadero 
    li   $s1, 5
    slti $s2, $s1, 10        # 5 < 10 -> 1

    # SLTI: resultado falso 
    li   $s3, 10
    slti $s4, $s3, 5         # 10 < 5 -> 0

    # SLTI: comparación con negativo 
    li   $s5, -1
    slti $s6, $s5, 1         # -1 < 1 -> 1 (signed)

    # Imprimir resultados
    addi $a0, $t2, 48
    li   $v0, 11
    syscall

    addi $a0, $t5, 48
    li   $v0, 11
    syscall

    addi $a0, $s0, 48
    li   $v0, 11
    syscall

    addi $a0, $s2, 48
    li   $v0, 11
    syscall

    addi $a0, $s4, 48
    li   $v0, 11
    syscall

    addi $a0, $s6, 48
    li   $v0, 11
    syscall

    # --- Terminar ---
    li   $v0, 10
    syscall