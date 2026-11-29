# TEST: zero.asm
# Tabla 3:
# Intentar escribir en $zero y comprobar que sigue siendo 0.
#
# Salida esperada: A

.text
.globl main

main:
    # Intentar modificar $zero
    li   $t0, 65
    add  $zero, $t0, $zero    # Intentar escribir 65 en $zero

    # Comprobar que $zero sigue siendo 0 
    add  $t1, $zero, $zero    # $t1 debe ser 0
    addi $t1, $t1, 65         # 0 + 65 = 65 -> 'A'

    # Imprimir resultado 
    add  $a0, $t1, $zero
    li   $v0, 11
    syscall

    # Terminar
    li   $v0, 10
    syscall