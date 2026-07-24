.globl main

.data
input: .space 10

.text
main:
la a0, input
li a7, 8
li a1, 20
ecall


#"Hello World" occupa tre word (11 byte  + l'accapo dell'invio che facciamo)
#lw t0, 0(s0) #domanda: in t0 che cosa ci va? solo "Hell" ?? si

#voglio stampare ciò che ho scritto in input
li a7, 4
ecall
