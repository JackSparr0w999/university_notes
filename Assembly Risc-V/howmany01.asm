# programma che conta quanti 1 e 0 ci sono nella stringa in input


.globl main

.data
input: .space 20

.text

main:
li a7, 8
la a0, input
li a1, 20
ecall

var:
mv s0, a0
li s1, 0xA
li s2, 1
li s3, 0
li s4, 0
li s5, 0


jal funzione
mv a0, s4 # uno
li a7, 1
ecall

li a0, 0xA
li a7, 11
ecall

mv a0, s5 # zero
li a7, 1
ecall

li a7, 10
ecall


funzione:
lb t0, 0(s0)
beq t0, s1, exit
addi t0, t0, -48
beq t0, s3, iszero
beq t0, s2, isuno

iszero:
addi s4, s4, 1 # incremento il contatore di 0
addi s0, s0, 1 # incremento l'indirizzo
j funzione

isuno:
addi s5, s5, 1 # incremento il contatore di 0
addi s0, s0, 1 # incremento l'indirizzo
j funzione


exit:
ret
