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
li s1, 0xA
li s2, 0x2F
li s3, 0

jal funzione
li a7, 10
ecall

funzione:
lb t0, 0(s0)
beq t0, s1, exit
beq t0, s2, acapo
addi t0, t0, -48
slli s3, s3, 1 #0*2
add s3, s3, t0 # +byte

addi s0, s0, 1

lb t0, 0(s0)
beq t0, s1, exit
beq t0, s2, acapo
addi t0, t0, -48
slli s3, s3, 1 #0*2
add s3, s3, t0 # +byte

print:
li a7, 1
mv a0, s3
ecall

addi s0, s0, 1
li s3, 0
j funzione

acapo:
li a7, 11
mv a0, s1
ecall

addi s0, s0, 1
j funzione

exit:
ret