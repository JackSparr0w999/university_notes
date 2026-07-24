.globl main

.data
input: .space 20

.text
main:
li a7, 8
la a0, input
li a1, 20
ecall

#quanti 1? quanti 0?

li s0, 0 #cont 0
li s1, 0 #cont 1
mv s2, a0
li s3, '\n' #se metto '\n'?

li s4, 1 #attenzione in input avrò 49
li s5, 0

jal loop

mv a0, s0
li a7, 1
ecall

li a7, 11
li a0, '\n'
ecall

mv a0, s1
li a7, 1
ecall

li a7, 10
ecall

loop:
lb t0, 0(s2)
beq t0, s3, exit
addi t0, t0, -48
beq t0, s5, is_zero
addi s1, s1, 1 #altrimenti è uno, incremento
addi s2, s2, 1 #incremento indirizzo
j loop

is_zero:
addi s0, s0, 1 #incremento contatore di uno
addi s2, s2, 1 #vado al prox byte
j loop

exit:
ret