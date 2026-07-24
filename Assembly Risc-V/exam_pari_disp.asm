#esercizio esame 12/02/25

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
li s1, 0x3F #?
li s2, 0xA  #/n
li s3, 0    #occorr. dispari
li s4, 0    #occorrrenza pari
li s5, 2
li s6, 9

jal firstchar
li a7, 1
mv a0, s4
ecall

li a7, 11
mv a0, s2
ecall

li a7, 1
mv a0, s3 
ecall

li a7, 10
ecall

firstchar:
lb t0, 0(s0)
addi s0, s0, 1

funzione:
lb t0, 0(s0)
beq t0, s2, exit
addi t0, t0, -48
ble t0, s5, minore
beq t0, s6, is_nine
andi t1, t0, 1 # confronto con and il valore in t0 e 1
beq t1, x0, is_pari
j dispari


minore:
addi s0, s0, 1
j funzione


is_nine:
addi s0, s0, 1
j funzione


is_pari:
addi s4, s4, 1 #incremento contatore
addi s0, s0, 1
j funzione

dispari:
addi s3, s3, 1 #incremento contatore
addi s0, s0, 1
j funzione

exit:
ret