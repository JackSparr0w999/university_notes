.globl main

.data
string: .asciz "Ciao"
boh: .word 45

.text
main:
li s0, '\0' # grazie ad asciz saprò che la stringa finisce quando c'è lo zero
la s1, string

loop:
lb s2, 0(s1)
beq s2, s0, exit #potevo anche mettere direttamente x0 al posto di zero

mv a0, s2
li a7, 11
ecall

addi s1, s1, 1
j loop

exit:
li a7, 10
ecall