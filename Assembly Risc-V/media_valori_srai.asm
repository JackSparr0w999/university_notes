  # partendo da 4 valori in memoria in word contigue
  # il risultato è sistuato in un ulteriore posizione
  # della memoria contigua a quelle usate per il calcolo.
  # sono 4 vaslori voglio la media 
  
.globl main

.data

num1: .word 26 # potevo anche scrivere solo num1: .word 26, 23, 29 sono comunque word contigue
num2: .word 23
num3: .word 29
input: .space 4 # spazio di una word (oppure .word 0)

media: .word 0 # è una word vuota

.text
main:
la s0, num1 # parto dall'indirizzo di num1 agli altri ci arrivo tanto sono word contigue
lw t0, 0(s0)
lw t1, 4(s0)
lw t2, 8(s0)

#salvo un sesto valore preso in input
li a7, 5 # leggo in input utente un intero
la a0, input # dove metto l'intero? nell'indirizzo in a0
li a1, 5 # quanti caratteri leggo?
ecall

mv t3, a0

add t4, t0, t1
add t4, t4, t2
add t4, t4, t3
srai t5, t4, 2 #divido per 4 i 4 valori

sw t5, 12(s0)

end:
mv a0, t5
li a7, 1
ecall

li a7, 10
ecall