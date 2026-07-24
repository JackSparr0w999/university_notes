.globl main

.data
table: .asciz "Hello"

.text
main:

li s0, 4 #colonne
li s1, 5 #righe

li a0, '|'
li a7, 11
ecall

stampo_righe:
la a0, table
li a7, 4
ecall

li a0, '|'
li a7, 11
ecall

addi s9, s9, 1

beq s9, s0, stampo_righe2
j stampo_righe

stampo_righe2:

li a7, 11
li a0, '\n'
ecall

addi s10, s10, 1 #prima riga fatta, ...

beq s10, s1, exit2
li a0, '|'
li a7, 11
ecall

li s9, 0

j stampo_righe


exit2:
li a7,10
ecall