#conversione binaria decimale
.globl main

.data
stringa: .asciz "10011101"

.text
main:
la s0, stringa
li s1, 0  # risultato = 0
li s2, 0x0        

loop:
lb t0, 0(s0)
beq t0, s2, exit # = \0 esco
addi t0, t0, -48
slli s1, s1, 1
add s1, s1, t0 #aggiungo o 1 o 0
addi s0, s0, 1
j loop

exit:
li a7, 1
mv a0, s1
ecall

li a7, 10
ecall
    # a1 contiene ora il valore intero
