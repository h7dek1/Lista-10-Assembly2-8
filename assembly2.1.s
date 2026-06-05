#Elaborar um programa que apresente o valor da conversão em real (R$) 
#de um valor lido em dólar (US$).O programa deve considerar a cotação
#do dólar em R$5. (Usar apenas números inteiros).

#Assembly2.1

.data
	dol: .asciiz "\nDefina um valor em dólar: "
	real: .asciiz "\nO valor da conversão em reais é: R$"
	
.text
main:
	li $v0, 4
	la $a0, dol
	syscall
	li $v0, 5
	syscall
	move $t0, $v0
	
	li $t1, 5 #chumbando valor da cotação em 5
	
	mul $t2, $t1, $t0 # mult o valor em dólar pela cotação e guardando em $t2
	
	li $v0, 4
	la $a0, real
	syscall
	li $v0, 1
	move $a0, $t2
	syscall