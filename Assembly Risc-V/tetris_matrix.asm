.globl main

.data
riga: .asciz "<!.........!>"
rigaf: .asciz "<\\/\\/\\/\\/\\/\\>"

.text
main:
li s0, 20 #righe
li s1, 12 #colonne
li s2, 0 #counter
li s3, 0xA

matrix:
beq s2, s0, stop

la a0, riga
li a7, 4
ecall

li a7, 11
mv a0, s3
ecall

addi s2, s2, 1
j matrix

stop:
li a7, 4
la a0, rigaf
ecall


