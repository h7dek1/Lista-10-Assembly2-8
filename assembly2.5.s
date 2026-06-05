# Escreva um programa que pergunte os coeficientes de uma equação de 2° grau (A, B e C) e:
#a) se DELTA for maior que zero: imprima “DUAS RAÍZES REAIS”;
#b) se DELTA for igual a zero: imprima apenas “UMA RAÍZ REAL”;
#c) se DELTA menor que zero: imprima a mensagem “NÃO EXISTEM RAÍZES REAIS”.
#(Não é necessário calcular as raízes caso existam).

#Assembly2.5

.data
	a: .asciiz "\nDefina o coeficiente a: "
	b: .asciiz "\nDefina o coeficiente b: "
	c: .asciiz "\nDefina o coeficiente c: "
	duas_r: .asciiz "\nDUAS RAÍZES REAIS"
	uma_r: .asciiz "\nUMA RAÍZ REAL"
	nao_r: .asciiz "\nNÃO EXISTEM RAÍZES REAIS"
	
.text
main:
	li $v0, 4
	la $a0, a
	syscall
	li $v0, 5
	syscall
	move $t0, $v0
	
	li $v0, 4
	la $a0, b
	syscall
	li $v0, 5
	syscall
	move $t1, $v0
	
	li $v0, 4
	la $a0, c
	syscall
	li $v0, 5
	syscall
	move $t2, $v0
	
	mul $t3, $t1, $t1 #b²
	mul $t4, $t0, $t2 #a.c
	sll $t4, $t4, 2
	sub $t5, $t3, $t4 #b² - 4.a.c
	
	bgtz $t5, duas_raizes #delta > 0
	beqz $t5, uma_raiz #delta == 0
	bltz $t5, nenhuma_raiz #delta < 0
	
duas_raizes:
	li $v0, 4
	la $a0, duas_r
	syscall
	j fim

uma_raiz:
	li $v0, 4
	la $a0, uma_r
	syscall
	j fim
	
nenhuma_raiz:
	li $v0, 4
	la $a0, nao_r
	syscall
	j fim
	
fim:
	li $v0, 10 #encerra
	syscall