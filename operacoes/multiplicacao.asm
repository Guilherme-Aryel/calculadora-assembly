.data
mensagem1: .asciiz "Digite o primeiro numero: "
mensagem2: .asciiz "Digite o segundo numero: "
resultado: .asciiz "Resultado da multiplicacao: "

.text
.glob1 main

main:
# Solicita o primeiro numero
li $v0, 4
la $a0, mensagem1
syscall

# Le o primeiro numero
li $v0, 5
syscall
move $t0, $v0

# Solicita segundo numero
li $v0, 4
la $a0, mensagem2
syscall

# Le segundo numero
li $v0, 5
syscall
move $t1, $v0

# Realiza a multiplicacap
mult $t0, $t1
mflo $t2

# Exibe a mensagem de resultado
li $v0, 4
la $a0, resultado
syscall

# Exibe o valor calculado
li $v0, 1
move $a0, $t2
syscall

# Encerra o programa
li $v0, 10
syscall
