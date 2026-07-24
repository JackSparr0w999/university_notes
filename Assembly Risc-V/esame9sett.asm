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
li s2, 0 # contatore caratteri uguali
mv s3, a0

loop:
addi s0, s0, 1
lb t0, 0(s0) # leggo il secondo carattere
beq s1, t0, result
addi s0, s0, -1
lb t1, 0(s0) # leggo il primo
beq t0, t1, contatore # ho trovato il carattere uguale
addi s0, s0, 1
j loop

contatore:
addi s2, s2, 1 # contatore char uguali
addi s0, s0, 1
j loop

result:
mv a0, s2
li a7, 1
ecall

li a7, 11
li a0, 0xA
ecall

#scrivo la somma
# mv s3, a0
somma:
lb t2, 0(s3)
beq t2, s1, exit # è finito il numero
addi t2, t2, -48
add t3, t3, t2
addi s3, s3, 1 
j somma

exit:
mv a0, t3 #sommatot
li a7, 1
ecall

li a7, 10
ecall
# mv s3, a0


