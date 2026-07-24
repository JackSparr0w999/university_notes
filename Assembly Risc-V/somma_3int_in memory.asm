#Dati 2 interi in memoria in word contigue, 
#in x5 l'indirizzo del primo intero, --> load address
#scrivere un programma che mette in x6 la somma dei 2 interi.

.globl main

.data
interi: .word 5, 6

.text
main:
la t0, interi
lw t2, 0(t0)
lw t3, 4(t0)

add t1, t2, t3

li a7, 1
add a0, t1, zero
ecall












