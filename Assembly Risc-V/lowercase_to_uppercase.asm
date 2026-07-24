.globl main

.data 
input: .space 20

.text
#scrivere una parola in input in minuscolo e traformare ogni carattere in maiuscolo
main:
li s1, '\n'
la a0, input
li a7, 8
li a1, 20
ecall

mv s0, a0

loop:
lb t0, 0(s0)
beq t0, s1, exit
addi t0, t0, -32

mv a0, t0
li a7, 11
ecall

addi s0, s0, 1
j loop

exit:

li a7, 10
ecall