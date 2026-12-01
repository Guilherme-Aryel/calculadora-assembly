.data
    msg1: .asciiz "Digite o primeiro numero: "
    msg2: .asciiz "Digite o segundo numero: "
    resultado: .asciiz "Resultado da subtracao: "

.text
.globl main

main:
    # Solicita o primeiro numero
    li $v0, 4
    la $a0, msg1
    syscall

    # Le o primeiro numero
    li $v0, 5
    syscall
    move $t0, $v0

    # Solicita o segundo numero
    li $v0, 4
    la $a0, msg2
    syscall

    # Le o segundo numero
    li $v0, 5
    syscall
    move $t1, $v0

    # Realiza a subtracao
    sub $t2, $t0, $t1

    # Exibe a mensagem do resultado
    li $v0, 4
    la $a0, resultado
    syscall

    # Exibe o resultado
    li $v0, 1
    move $a0, $t2
    syscall

    # Encerra o programa
    li $v0, 10
    syscall