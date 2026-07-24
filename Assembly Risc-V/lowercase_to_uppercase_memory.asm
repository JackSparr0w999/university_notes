.globl main

.data
input: .space 20
output: .space 20

.text
main:
li a7, 8
li a1, 20
la a0, input
ecall

var:
mv s0, a0
la s1, output
li s2, 0xA
la s3, output #indirizzo inizializato
li s4, ' '

jal funzione
li a7, 4
mv a0, s3 #non puoi fare mv a0, s1 --> s1 è sfasatoooo!!!!!!
ecall

li a7, 10
ecall

funzione:
lb t0, 0(s0)
beq t0, s2, exit
beq t0, s4, spazio #se non ce lo metto anche lo spazio riceve il -32
addi t0, t0, -32

spazio: 
sb t0, 0(s1)
addi s0, s0, 1
addi s1, s1, 1
j funzione

exit:
ret