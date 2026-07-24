.globl main

.data
input: .space 24

.text
main:
li a7, 8
la a0, input
li a1, 24
ecall

var:
mv s0, a0
li s1, 0x2B
li s2, 0xA
li s3, 0 #somma parziale
li s4, 0 #somma totale

jal funzione
li a7, 1
mv a0, s4
ecall

li a7, 10
ecall

funzione:
lb t0, 0(s0)
beq t0, s2, exit
beq t0, s1, somma
addi t0, t0, -48
slli s3, s3, 1
add s3, s3, t0

addi s0, s0, 1
j funzione

somma:
add s4, s4, s3
li s3, 0
addi s0, s0, 1
j funzione

exit:
add s4, s4, s3
ret