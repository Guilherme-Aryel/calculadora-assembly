.data
	Msg1: .asciiz "Digite o primeiro número: "
	Msg2: .asciiz "Digite o segundo número: "
	ResultadoDivisao: .asciiz "Resultado: "
.text
	li $v0, 4
	la $a0, Msg1
	syscall
	
	li $v0, 5
	syscall
	
	move $t0, $v0
	
	li $v0, 4
	la $a0, Msg2
	syscall
	
	li $v0, 5
	syscall
	
	move $t1, $v0
	
	div $t0, $t1
	
	mflo $s3
	
	li $v0, 4
	la $a0, ResultadoDivisao
	syscall
	
	li $v0, 1
	move $a0,$s3
	syscall
