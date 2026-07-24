.globl main

.data
array: .word 1,2,3,4

.text
main:
la t0, array # indirizo array in a0

lw a1, 0(t0) # in a1 metto il valore che è nell'indirizzo a0 con offset 0
mv a0, a1
li a7, 1
ecall

lw a1, 4(t0)
mv a0, a1
li a7, 1
ecall

lw a1, 8(t0)
mv a0, a1
li a7, 1
ecall

lw a1, 12(t0)
mv a0, a1
li a7, 1
ecall

#cosa c'è nella word subito dopo il 4? tutti zero
lw a1, 16(t0)
mv a0, a1
li a7, 1
ecall
