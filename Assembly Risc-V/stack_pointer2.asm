.globl main

.data

.text
main:

li t0, 2
li t1, 8

#salvo valori
addi sp, sp, -8 # t0=2 e t1=4 sono salvati nello stack
sw t1, 4(sp)
sw t0, 0(sp) 

jal etichetta #si salva in x1 l'indirizzo dell'istruzione dove tornare dopo
lw t1, 0(sp) #adesso qui abbiamo offset 0 in quanto sp punta gia a t1
addi sp, sp, 4

mv a0, t0
li a7, 1
ecall

li a0, '\n'
li a7, 11
ecall

mv a0, t1
li a7, 1
ecall

li a7, 10
ecall



etichetta:
#moltiplicazione
mul t0, t0, t1 #t0=2*8

mv a0, t0 #stampo
li a7, 1
ecall

li a0, '\n'
li a7, 11
ecall

lw t0, 0(sp) #riporto SOLO t0 al valore iniziale
addi sp, sp, 4 #faccio puntare lo stack a sp +4 in quanto abbiamo ancora da ripristinare lw t1, 4(sp)

#divisione
div t1, t1, t0 #non voglio mettere in t1 8/16 ma 8/2 ovvero fratto il valore originale

mv a0, t1
li a7, 1
ecall

li a0, '\n'
li a7, 11
ecall
ret


