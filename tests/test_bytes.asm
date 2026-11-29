# TEST: bytes.asm
# Tabla 3:
# lb y lbu: bit 7 = 1, lanes diferentes.
# sb: lanes 0,1,2,3.
# lw: verificar la palabra tras cada sb.
#
# Salida esperada: AAEBCDEFCDEFGDEFGH

.text
.globl main

main:
    la   $t0, buffer

    # LB: bit 7 = 1, lane 0 
    li   $t1, 0x81
    sb   $t1, 0($t0)
    lb   $t2, 0($t0)
    addi $t2, $t2, 192        # -127 + 192 = 65 ('A')

    # LBU: bit 7 = 1, lane 2
    li   $t3, 0xC3
    sb   $t3, 2($t0)
    lbu  $t4, 2($t0)
    addi $t4, $t4, -130       # 195 - 130 = 65 ('A')

    add  $a0, $t2, $zero
    li   $v0, 11
    syscall

    add  $a0, $t4, $zero
    li   $v0, 11
    syscall

    # Inicializar ABCD 
    li   $t5, 0x44434241
    sw   $t5, 0($t0)

    # SB lane 0: A -> E 
    li   $t6, 69
    sb   $t6, 0($t0)
    lw   $s0, 0($t0)

    lbu  $a0, 0($t0)
    li   $v0, 11
    syscall
    lbu  $a0, 1($t0)
    li   $v0, 11
    syscall
    lbu  $a0, 2($t0)
    li   $v0, 11
    syscall
    lbu  $a0, 3($t0)
    li   $v0, 11
    syscall

    # SB lane 1: B -> F 
    li   $t6, 70
    sb   $t6, 1($t0)
    lw   $s1, 0($t0)

    lbu  $a0, 0($t0)
    li   $v0, 11
    syscall
    lbu  $a0, 1($t0)
    li   $v0, 11
    syscall
    lbu  $a0, 2($t0)
    li   $v0, 11
    syscall
    lbu  $a0, 3($t0)
    li   $v0, 11
    syscall

    # SB lane 2: C -> G
    li   $t6, 71
    sb   $t6, 2($t0)
    lw   $s2, 0($t0)

    lbu  $a0, 0($t0)
    li   $v0, 11
    syscall
    lbu  $a0, 1($t0)
    li   $v0, 11
    syscall
    lbu  $a0, 2($t0)
    li   $v0, 11
    syscall
    lbu  $a0, 3($t0)
    li   $v0, 11
    syscall

    # SB lane 3: D -> H 
    li   $t6, 72
    sb   $t6, 3($t0)
    lw   $s3, 0($t0)

    lbu  $a0, 0($t0)
    li   $v0, 11
    syscall
    lbu  $a0, 1($t0)
    li   $v0, 11
    syscall
    lbu  $a0, 2($t0)
    li   $v0, 11
    syscall
    lbu  $a0, 3($t0)
    li   $v0, 11
    syscall

    # Terminar 
    li   $v0, 10
    syscall

.data
buffer: .word 0