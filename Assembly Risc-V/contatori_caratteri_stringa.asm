#prograsmma che salva in un registro lunghezza stringa in input

.globl main

.data
input: .space 20

.text
main:
la a0, input
li a7, 8
li a1, 20
ecall

mv s6, a0
li s7, 0 # copmtatore caratteri
###li t0, '\n'
# parto da indirizzo e base e continuo a scorrere i byte della string afinchè trovo /n

loop:
lb s3, 0(s6) #primo carattere stringa in s2
beq s3, t0, exit
addi s7, s7, 1
addi s6, s6, 1 #incremento indirizzo
j loop

exit:
mv a0, s1
li a7, 1
ecall

li a7, 10
ecall