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
li s1, 0xA # /n
li s2, 0x2F # /
li s3, 2 # moltiplicazione per due

jal loop
li a7, 10
ecall
#

loop:
lb t0, 0(s0)
beq t0, s1, exit
beq t0, s2, skip

addi t0, t0, -48 # conversione ascii-decim
mul t0, t0, s3 # char significativo * 2^1 

addi s0, s0, 1 # aggiungo 1 all'address 

lb t1, 0(s0) # leggo il secondo char
beq t1, s1, exit
beq t1, s2, skip

addi t1, t1, -48
add t1, t0, t1 # possibile errore? metti t2

mv a0, t1
li a7, 1
ecall

mv a0, s1
li a7, 11
ecall

j loop

skip:
addi s0, s0, 1
j loop

exit:
ret


