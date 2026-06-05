#Ler dois valores para 2 registradores e efetuar a troca dos valores de forma que
#o valor do primeiro registrador passe ao segundo e o segundo passe ao primeiro.
#Apresentar os valores após a efetivação do processamento da troca.

#Assembly2.2

.data
	n1: .asciiz "\nDefina o valor 1: "
	n2: .asciiz "\nDefina o valor 2: "
	res1: .asciiz "\nO valor 1 agora é: "
	res2: .asciiz "\nO valor 2 agora é: "
	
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
	
	move $t2, $t0 #n1 passando para registrador provisório
	move $t0, $t1 #n2 passando para registrador n1
	move $t1, $t2 #n1 passando para registrador n2
	
	li $v0, 4
	la $a0, res1
	syscall
	li $v0, 1
	move $a0, $t0
	syscall
	
	li $v0, 4
	la $a0, res2
	syscall
	li $v0, 1
	move $a0, $t1
	syscall