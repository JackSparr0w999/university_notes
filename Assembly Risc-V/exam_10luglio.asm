.globl main

.data
input: .space 20
output: .space 20

.text
main:
li a7, 8
la a0, input
li a1, 20
ecall

var:
la s0, input
la s1, output
li s2, 0xA
li s3, 0x2D # -
li s4, 0x41
li s5, 0x5A
la s6, output
li s7, ' '

jal funzione
li a7, 4
mv a0, s6
ecall

li a7, 10
ecall

funzione:
lb t0, 0(s0)
beq t0, s2, exit
beq t0, s7, spazio

addi s0, s0, 1

lb t1, 0(s0)
beq t1, s3, meno
beq t1, s7, spazio
addi t1, t1, -48
add t2, t0, t1

check:
blt t2, s4, aggiungi_26
bgt t2, s5, sottrai_26
sb t2, 0(s1)
addi s1, s1, 1
addi s0, s0, 1
j funzione

meno:
addi s0, s0, 1
lb t1, 0(s0) #ANCHE QUESTO NUMERO è IN ASCIII!!!!
addi t1, t1, -48
sub t2, t0, t1
j check

aggiungi_26:
addi t2, t2, 26
sb t2, 0(s1)
addi s1, s1, 1
addi s0, s0, 1
j funzione

sottrai_26:
addi t2, t2, -26
sb t2, 0(s1)
addi s1, s1, 1
addi s0, s0, 1
j funzione

spazio:
sb s7, 0(s1)
addi s1, s1, 1
addi s0, s0, 1
j funzione

exit:
ret