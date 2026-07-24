.globl main

.data
input: .space 20
vero: .asciz " è un numero positivo"
falso: .asciz " è un numero negativo"

.text
# chiedo all'utente di scrivere un intero
main:
li a7, 5
la a0, input
li a1, 20
ecall

#salvo l'intero in input in t0 e poi lo stampo
mv t0, a0

mv a0, t0
li a7, 1
ecall

# se l'intero è maggiore o uguale a zero vado a "condiz"...
bge t0, zero, condiz
la a0, falso # altrimenti stampo " è negativo"
li a7, 4
ecall
j end # sto attento a saltare condiz altimenti ottengo una stringa sbagliata

#... e stampo " è positivo"
condiz:
la, a0, vero
li a7, 4
ecall

end:
li a7, 10
ecall