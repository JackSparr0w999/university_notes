.globl main

.data
stringa: .asciz "Ciao" #occupa una word visto che ha 4 byte
stringa2: .asciz "Hello"

.text
main:
la s0, stringa
lw t0, 0(s0) #in t0 ho il contenuto della prima word in memoria cioè tutto ciò che sta da 0x1001000 a 0x1001003
lw t1, 4(s0)

mv a0, s0 #stampo ciao
li a7, 4
ecall

#stampo a capo
li a7, 11
li a0, '\n'
ecall

addi t2, s0, 8 #stampo quello che c'è nella terza word: "lo"
mv a0, t2
li a7, 4
ecall

#stampo a capo
li a7, 11
li a0, '\n'
ecall

lb s1, 0(s0) #metto il primo byte che trovo all'indirizzo in s0 chi c'è? 43 = C
addi s1, s1, 32 # c diventa maiuscola

li a7, 11
mv a0, s1
ecall
