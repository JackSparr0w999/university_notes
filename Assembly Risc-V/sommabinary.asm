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
mv s0, a0
mv t2, a0
li s1, '\n'
li s2, 0 #tot caratteri
li s3, 0 #somma parziale
li s4, 10
li s5, 0


jal funzione
mv a0, s5
li a7, 1
ecall

mv a0, s1
li a7, 11
ecall

mv a0, s2
li a7, 1
ecall

li a7, 10
ecall

funzione:
lb t0, 0(s0) 
beq t0, s1, exit
addi s2, s2, 1 #incremento la variabile lunghezza stringa
mul s3, s3, s4 # 0*10
add s3, s3, t0
addi s3, s3, -48
addi s0, s0, 1

lb t0, 0(s0) 
beq t0, s1, somma2
addi s2, s2, 1
mul s3, s3, s4 # 0*10
add s3, s3, t0
addi s3, s3, -48
addi s0, s0, 1

somma:
add s5, s5, s3  #primi due byte
li s3, 0
j funzione

somma2:
add s5, s5, s3


exit:
ret






