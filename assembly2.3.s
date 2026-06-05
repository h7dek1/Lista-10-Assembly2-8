#Crie um programa que lê o mês e o ano de nascimento de uma pessoa e o mês e ano atual.
#Calcule e mostre qual é: a idade da pessoa em meses.

#Assembly2.3

.data
	mes_n: .asciiz "\nMês de nascimento: "
	ano_n: .asciiz "\nAno de nascimento: "
	mes_a: .asciiz "\nMês atual: "
	ano_a: .asciiz "\nAno atual: "
	idade: .asciiz "\nA idade em meses é: "

.text
main:

	li $v0, 4
	la $a0, mes_n
	syscall
	li $v0, 5
	syscall
	move $t0, $v0
	
	li $v0, 4
	la $a0, ano_n
	syscall
	li $v0, 5
	syscall
	move $t1, $v0
	
	li $v0, 4
	la $a0, mes_a
	syscall
	li $v0, 5
	syscall
	move $t2, $v0
	
	li $v0, 4
	la $a0, ano_a
	syscall
	li $v0, 5
	syscall
	move $t3, $v0
	
	sub $t4, $t3, $t1 #ano atual - ano nasc
	mul $t4, $t4, 12 #anos de vida *12 = meses de vida
	
	sub $t5, $t2, $t0 #mes atual - mes nasc = dif meses
	bltz $t5, ajuste_mes #se dif mes ficar negativo, vai pra "ajuste_mes"
	j soma_mes #se não, pula para "soma mes"
	
ajuste_mes:
	addi $t4, $t4, -12
	addi $t5, $t5, 12
	
soma_mes:
	add $t6, $t4, $t5 #meses de vida + dif de meses
	
	li $v0, 4
	la $a0, idade
	syscall
	li $v0, 1
	move $a0, $t6
	syscall