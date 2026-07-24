# ITERARE SU UN ARRAY DATO IN MEMORIA FINCHE' TROVO X

.globl main

.data

array: .word 1,2,3,4,5,6,7

.text
#idea: ho l'array devo visitare ogni suo elemento
#quando trvo che l'elemento dell'array è uguale a quello che voglio trovare
#esco dal loop e lo voglio stampare
main:
li s0, 5 #elemento da trovare: 5
li s1, 0 # per vedere il primo elemento farò indirizzo array + 0 poi +4 poi +8
la s3, array #indirizzo array

loop:
slli s5, s1, 2 # i=0*2^2 - in s5 ho il nuovo registro, in s3 lascio quello base
add s5, s5, s3 # nuovo indirizzo: indirizzo base + 4, +8,...
lw s4, 0(s5) #il corrente elemento
beq s4, s0, exit
addi s1, s1, 1 
j loop

exit:
#elemento trovato lo stampo
mv a0, s4
li a7, 1
ecall

#alternativa loop: invece si sommare 4 all'indirizzo avrei potuto usare slli


