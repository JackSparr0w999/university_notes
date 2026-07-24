.globl main

.data
input: .space 50
output: .space 50

.text
main:
li a7, 8
la a0, input
li a1, 50
ecall

var:
mv s0, a0
li s1, 0xA
li s2, ' ' #spazio
li s3, 0x5A # 'Z' #se il byte letto è minore di Z allora è maiuscola
li s4, 0x61 # 'a' #se il byte letto è maggiore di a allora è minuscola
la s5, output
la s6, output
li s7, 'f' 
li s8, 'F'

jal decriptaCarattere
li a7, 4
mv a0, s6
ecall

li a7, 10
ecall

decriptaCarattere:
lb t0, 0(s0)
beq t0, s1, exit
beq t0, s2, spazio
ble t0, s3, maiuscola
bge t0, s4, minuscola

spazio:
sb t0, 0(s5)
addi s5, s5, 1 #attenzione gli indirizzi sono sfasati
addi s0, s0, 1
j decriptaCarattere

maiuscola:
ble t0, s8, add_20
addi t0, t0, -6
sb t0, 0(s5)
addi s5, s5, 1
addi s0, s0, 1
j decriptaCarattere

minuscola:
ble t0, s7, add_20
addi t0, t0, -6
sb t0, 0(s5)
addi s5, s5, 1
addi s0, s0, 1
j decriptaCarattere

add_20:
addi t0, t0, 20
sb t0, 0(s5)
addi s5, s5, 1
addi s0, s0, 1
j decriptaCarattere

exit:
ret



