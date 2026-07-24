.globl main

.data
input: .space 24

.text
main:

li a7, 8
la a0, input
li a1, 20
ecall

li s0, 0xA #'\n'
li s1, 0x2B # +
la s2, input
li s3, 0 #risultato parziale
li s4, 0

jal sommaNumeri
li a7, 1
mv a0, s3
ecall

li a7, 10
ecall

sommaNumeri:
lb t0, 0(s2)
beq t0, s0, exit
beq t0, s1, isPlus
addi t0, t0, -48
slli s3, s3, 1 #attenzione s3 dopo aver visto il + va riazzerato
add s3, s3, t0 #in s3 ho valore parziale
addi s2, s2, 1
j sommaNumeri

isPlus: #trovo il piu che faccio? devo puntare al prossimo byte
addi s2, s2, 1
add s4, s4, s3 #in s4 ci metto il vecchio e il nuovo.
li s3, 0
j sommaNumeri

exit:
ret




