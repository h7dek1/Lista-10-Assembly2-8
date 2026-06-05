#Escreva um programa que pergunte dois números e indique se são iguais ou diferentes.
#Caso sejam diferentes, mostre o maior e o menor (nesta ordem).

#Assembly2.6

.data
	n1: .asciiz "\nDefina n1: "
	n2: .asciiz "\nDefina n2: "
	ig: .asciiz "\nOs números definidos são iguais"
	dif: .asciiz "\nOs números definidos são diferentes"
	mai: .asciiz "\nSendo o maior: "
	men: .asciiz "\nSendo o menor: "
	
.text
main:
	li $v0, 4
	la $a0, n1
	syscall
	li $v0, 5
	syscall
	move $t0, $v0
	
	li $v0, 4
	la $a0, n2
	syscall
	li $v0, 5
	syscall
	move $t1, $v0
	
	beq $t1, $t0, igual #if n1 == n2, vai pro módulo "igual"
	
	li $v0, 4 
	la $a0, dif #print conteúdo contido em "dif" 
	syscall
	
	bgt $t0, $t1, n1maior #if n1 > n2, vai pro módulo "n1maior"

n2maior:
	li $v0, 4
	la $a0, mai
	syscall
	li $v0, 1
	move $a0, $t1
	syscall
	
	li $v0, 4
	la $a0, men
	syscall
	li $v0, 1
	move $a0, $t0
	syscall
	j fim
	
n1maior:
	li $v0, 4
	la $a0, mai
	syscall
	li $v0, 1
	move $a0, $t0
	syscall
	
	li $v0, 4
	la $a0, men
	syscall
	li $v0, 1
	move $a0, $t1
	syscall
	j fim
	
igual:
	li $v0, 4
	la $a0, ig
	syscall
		
fim:
	li $v0, 10 #encerra o programa
	syscall 