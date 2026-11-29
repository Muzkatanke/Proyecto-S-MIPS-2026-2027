# TEST: jumps.asm
# Tabla 3:
# j al menos una vez.
# jal y jr en llamadas anidadas (no leaf).
# Guardar $ra en la pila y retornar correctamente.
#
# Salida esperada: ABCD

.text
.globl main

main:
    # Imprimir A
    li   $a0, 65
    li   $v0, 11
    syscall

    # J: saltar por encima de un bloque
    j    jump_target
    nop

    # Este bloque NO debe ejecutarse
    li   $a0, 88              # X
    li   $v0, 11
    syscall

jump_target:
    # Imprimir B 
    li   $a0, 66
    li   $v0, 11
    syscall

    # Llamar a outer 
    jal  outer
    nop

    # Imprimir D tras retornar 
    li   $a0, 68
    li   $v0, 11
    syscall

    # Terminar 
    li   $v0, 10
    syscall

# outer: llama a inner, guardando su $ra.
outer:
    addi $sp, $sp, -4
    sw   $ra, 0($sp)

    jal  inner
    nop

    lw   $ra, 0($sp)
    addi $sp, $sp, 4

    jr   $ra
    nop

# inner: imprime C y retorna a outer.
inner:
    li   $a0, 67              # C
    li   $v0, 11
    syscall

    jr   $ra
    nop