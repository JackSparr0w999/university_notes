.globl main

.data 
input: .space 20

.text
main:
la a0, input
li a7, 8
li a1, 20
ecall

var:
li s0, 0xA #'/n'
li s1, 0x30 #0
li s2, 0x31 #1
li s3, 0 #occorrenze zero
li s4, 0 #occorenze uno
mv s5, a0

jal funzione
mv a0, s3
li a7, 1
ecall

li a0, 0xA
li a7, 11
ecall

mv a0, s4
li a7, 1
ecall

li a7, 10
ecall

funzione:
lb t1, 0(s5)
beq t1, s0, exit
beq t1, s1, iszero
beq t1, s2, one


iszero:
addi s3, s3, 1
addi s5, s5, 1
j funzione

one:
addi s4, s4, 1
addi s5, s5, 1
j funzione

exit:
ret






