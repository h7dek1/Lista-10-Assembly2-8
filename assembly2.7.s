#Ler um número inteiro e imprimir a saída da seguinte forma:
#CENTENA = x
#DEZENA = y
#UNIDADE = z

#Exemplo:
#Entrada = 517
#Saída:
#CENTENA = 5
#DEZENA = 1
#UNIDADE = 7
#*Sabe-se que a entrada deve ser um número entre 100 e 999,
#validar a entrada para que não permita números fora deste intervalo

#Assembly2.7

.data
	n1: .asciiz "\nDefina um número inteiro: "
	error: "\nEntrada inválida:"
	saida: .asciiz "\nSáida:"
	c: .asciiz "\nCentena = "
	d: .asciiz "\nDezena = "
	u: .asciiz "\nUnidade = "
	
.text
main:
	li $v0, 4
	la $a0, n1
	syscall
	li $v0, 5
	syscall
	move $t0, $v0
	
	blt $t0, 100, invalido
	bgt $t0, 999, invalido
	
	li $t5, 100 #chumbando 100 a um registrador
	div $t0, $t0, $t5 # n1 / 100
	mflo $t1 #separa a casa da centena
	mfhi $t2 #resto da div
	
	li $t6, 10 #chumbando 10 a um registrador
	div $t2, $t2, $t6 # resto da div / 10 
	mflo $t3 #separa a casa da dezena
	mfhi $t4 #resto (já vira a unidade)
	
	li $v0, 4
	la $a0, saida
	syscall
	
	li $v0, 4
	la $a0, c
	syscall
	li $v0, 1
	move $a0, $t1
	syscall
	
	li $v0, 4
	la $a0, d
	syscall
	li $v0, 1
	move $a0, $t3
	syscall
	
	li $v0, 4
	la $a0, u
	syscall
	li $v0, 1
	move $a0, $t4
	syscall
	
	j fim

invalido:
	li $v0, 4
	la $a0, error
	syscall

fim:
	li $v0, 10
	syscall