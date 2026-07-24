.globl main

.data
input: .space 50
output: .space 50

.text
main:
li a7, 8
li a1, 50
la a0, input
ecall
la a1, output

var:
mv s0, a0
mv s1, a1
la s7, output
li s2, 0xA
li s3, ' '
li s4, 0x41
li s5, 0x2D
li s6, 0x5A

jal trasformaCarattere
li a7, 4
mv a0, s7
ecall

li a7, 10
ecall

trasformaCarattere:
lb t0, 0(s0) #0X42
beq t0, s2, exit
beq t0, s3, spazio

addi s0, s0, 1

lb t1, 0(s0) #-
beq t1, s5, meno
addi t1, t1, -48
add t2, t0, t1

check:
blt t2, s4, aggiungi_26
bgt t2, s6, sottrai_26
sb t2, 0(s1)
addi s1, s1, 1
addi s0, s0, 1
j trasformaCarattere

meno:
addi s0, s0, 1
lb t1, 0(s0) #2+48
addi t1, t1, -48 #RICORDAAAAA!!! in t0 ci sarà 3 codificato in ASCII!!!! devi fare -48!!!!!
sub t2, t0, t1
j check

sottrai_26:
addi t2, t2, -26
sb t2, 0(s1)
addi s1, s1, 1
addi s0, s0, 1
j trasformaCarattere

aggiungi_26:
addi t2, t2, 26
sb t2, 0(s1)
addi s1, s1, 1
addi s0, s0, 1
j trasformaCarattere

spazio:
sb t0, 0(s1)
addi s1, s1, 1
addi s0, s0, 1
j trasformaCarattere

exit:
ret