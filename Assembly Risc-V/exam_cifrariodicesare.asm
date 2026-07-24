.globl main

.data
input: .space 50
output: .space 50 #stringa decriptata

.text
main:
li a7, 8
la a0, input
li a1, 50
ecall

var:
mv s0, a0
li s1, 0xA
li s2, ' '
li s3, 'Z' #se il carattere è minore di zeta (0x5A) è maiuscolo
li s4, 'a' #se il char è maggiore di a (0x61) sarà minuscolo
li s5, 'F' #se è maiuscolo ed è minore di F compreso, aggiungo 18
li s6, 'f' #se è minuscolo ed è minore di f compreso, aggiungo 18
la s7, output
la s8, output

jal check
li a7, 4
mv a0, s8
ecall

li a7, 10
ecall

check:
lb t0, 0(s0)
beq t0, s1, exit
beq t0, s2, space
ble t0, s3, is_upper
bge t0, s4, is_lower

is_upper:
ble t0, s5, outofrange
addi t0, t0, -6
sb t0, 0(s7)
addi s0, s0, 1
addi s7, s7, 1
j check

is_lower:
ble t0, s6, outofrange
addi t0, t0, -6
sb t0, 0(s7)
addi s0, s0, 1
addi s7, s7, 1
j check

outofrange:
addi t0, t0, 20
sb t0, 0(s7)
addi s0, s0, 1
addi s7, s7, 1
j check

space:
sb t0, 0(s7)
addi s0, s0, 1
addi s7, s7, 1
j check

exit:
ret






