#DATI 3 INTERI NEI REGISTRI X5, X6 E X7 SCRIVERE UN
#PROGRAMMA CHE SOMMA I 3 INTERI E METTE IL RISULTATO IN X8

.globl main

.text
main:
li t0, 10
li t1, 2
li t2, 6

add s0, t0, t1
add s0, s0, t2

li a7, 1
add a0, s0, zero 
ecall