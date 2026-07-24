.globl main

.data
input: .space 26

.text
main:
li a7, 8
la a0, input
li a1, 26
ecall

var:
mv s0, a0
li s1, 0 #convertitore inizializz
li s2, 0x2F # /
li s3, 0xA  # /n
li s4, 2

jal funzione
li a7, 10
ecall

funzione:
lb t0, 0(s0)
beq t0, s2, acapo
beq t0, s3, exit 
addi t0, t0, -48
mul s1, s1, s4 # oppure slli shift logico a sinistra: aggiungo uno zero = mul per 2
add s1, s1, t0

addi s0, s0, 1

lb t0, 0(s0)
beq t0, s2, acapo
beq t0, s3, exit
addi t0, t0, -48
mul s1, s1, s4 # oppure slli shift logico a sinistra: aggiungo uno zero = mul per 2
add s1, s1, t0

addi s0, s0, 1

lb t0, 0(s0)
beq t0, s2, acapo
beq t0, s3, exit
addi t0, t0, -48
mul s1, s1, s4 # oppure slli shift logico a sinistra: aggiungo uno zero = mul per 2
add s1, s1, t0
j print #stampo solo se raggiungo la tripletta

print: 
mv a0, s1 
li a7, 1
ecall
li s1, 0
addi s0, s0, 1
j funzione

acapo:
li a7, 11
mv a0, s3
ecall
li s1, 0
addi s0, s0, 1
j funzione


exit:
ret
