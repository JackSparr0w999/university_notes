.globl main

.text
main:
li t0, 10
addi sp, sp, -4 #voglio mettere un valore nello stack, prelevo una word di spazio
sw t0, 0(sp) #metto t0 in sp

li t1, 5
li t2, 4
add t0, t1, t2

li a7, 1
mv a0, t0
ecall #qui verrà stampato t0=5+4


li a0, '\n'
li a7, 11
ecall


lw t0, 0(sp)
addi sp, sp, 4

mv a0, t0
li a7, 1
ecall #qui verrà prelevato il t0 dallo stack e stamperò il suo valore originale

