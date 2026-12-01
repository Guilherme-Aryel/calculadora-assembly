.data
mensagem1: .asciiz "Digite um número inteiro: "
mensagem2: .asciiz "Digite o expoente (inteiro): "
mensagem3: .asciiz "Resultado da potenciação: "

.text
.globl main

main:
    # exibir mensagem1
    li $v0, 4
    la $a0, mensagem1
    syscall

    # coletar a base ($t0)
    li $v0, 5
    syscall
    move $t0, $v0

    # exibir mensagem2
    li $v0, 4
    la $a0, mensagem2
    syscall

    # coletar o expoente ($t1)
    li $v0, 5
    syscall
    move $t1, $v0

    # inicializar contador ($t2 = 0) e resultado ($t3 = 1)
    li $t2, 0
    li $t3, 1

startloop:
    beq $t2, $t1, endloop

    mult $t0, $t3
    mflo $t3

    addi $t2, $t2, 1
    j startloop

endloop:
    # exibir mensagem3
    li $v0, 4
    la $a0, mensagem3
    syscall

    # exibir resultado
    li $v0, 1
    move $a0, $t3
    syscall

    # encerrar programa
    li $v0, 10
    syscall