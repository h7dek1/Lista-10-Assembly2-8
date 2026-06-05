#O proprietário da empresa ABC LTDA precisa de um programa de computador para calcular
#o novo salário que seus funcionários irão receber a partir do mês que vem.
#Sabendo que o aumento de salário para todos os funcionários será de 25%,
#faça um programa que lê o valor do salário atual do funcionário e informa
#o seu novo salário acrescido de 25% (Por se tratar de apenas número inteiros,
#para calcular 25% deve-se multiplicar o valor por 25 e dividir por 100).

#Assembly2.4

.data
	sal_a: .asciiz "\nApresente o valor do seu sálario atual: "
	sal_n: .asciiz "\nO novo sálrio com reajuste de 25% é R$"

.text
main:
	li $v0, 4
	la $a0, sal_a
	syscall
	li $v0, 5
	syscall
	move $t0, $v0
	
	mul $t1, $t0, 25 #salario *25
	div $t2, $t1, 100 #salario *25 / 100
	add $t3, $t0, $t2 #25% do salario + salario atual
	
	li $v0, 4
	la $a0, sal_n
	syscall
	li $v0, 1
	move $a0, $t3
	syscall