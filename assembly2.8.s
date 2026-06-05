#Escreva um algoritmo que leia (em números inteiros) o valor da compra de um produto da Loja Vende Tudo.
#A loja só vende produtos de valor entre R$1000.00 e R$9999.99 (Que deve ser validado na entrada).
#A loja permite pagar o valor em parcelas fixas.
#O algoritmo deve ler também o valor da parcela a ser paga, que deve ser um valor entre
#R$100.00 e R$500.00 (Que deve ser validado na entrada). O algoritmo, sabendo que
#a última parcela pode ser de valor inferior às anteriores, deve calcular quantas 
#parcelas serão pagas

#Assembly2.8

.data
	compra: .asciiz "\nQual foi o valor de sua compra? R$"
	parcela: .asciiz "\Qual o valor da parcela? R$"
	error1: .asciiz "\nValor da compra é inválido"
	error2: .asciiz "\nValor da parcela é inválido"
	n_parcela: .asciiz "\nA quantidade de parcela é: "
		
.text
main:
	li $v0, 4
	la $a0, compra
	syscall
	li $v0, 5
	syscall
	move $t0, $v0
	
	bgt $t0, 9999, erro_compra #if valor >9999, erro
	blt $t0, 1000, erro_compra #if valor <1000, erro

	li $v0, 4
	la $a0, parcela
	syscall
	li $v0, 5
	syscall
	move $t1, $v0
	
	bgt $t1, 500, erro_parcela #if parcela >500, erro
	blt $t1, 100, erro_parcela #if parcela <100, erro
	
	div $t0, $t1
	mflo $t2 #numero de parcelas com valor igual
	mfhi $t3 #o resto, é o valor da última parcela
	
	beqz $t3, resto
	addi $t2, $t2, 1 #if resto, adiciona mais uma parcela (a de valor menor)
	
resto:
	li $v0, 4
	la $a0, n_parcela
	syscall
	li $v0, 1
	move $a0, $t2
	syscall
	j fim
	
erro_compra:
	li $v0, 4
	la $a0, error1
	syscall
	j fim

erro_parcela:
	li $v0, 4
	la $a0, error2
	syscall
	j fim
	
fim:
	li $v0, 10 #encerra o programa
	syscall