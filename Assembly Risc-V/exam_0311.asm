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
li s2, 0 #numero cifre
li s3, 0 #somma parziale a due a due
li s4, 0 #somma totale cifra input
li s5, 10

jal funzione
li a7, 1
mv a0, s4
ecall

li a7, 11
mv a0, s1
ecall

li a7, 1
mv a0, s2
ecall

li a7, 10
ecall

funzione:
lb t0, 0 (s0)
beq t0, s1, exit
addi s2, s2, 1 #è una cifra quindi increm. il contatore
addi t0, t0, -48
mul s3, s3, s5 # 0*10
add s3, s3, t0

addi s0, s0, 1

lb t0, 0 (s0)
beq t0, s1, add_rest #in questo caso la cifra in input ha una lunghezza dispari
addi s2, s2, 1
addi t0, t0, -48
mul s3, s3, s5 # 0*10
add s3, s3, t0

add s4, s4, s3
addi s0, s0, 1
li s3, 0
j funzione 

add_rest:
add s4, s4, s3

exit:
ret