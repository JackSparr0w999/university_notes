###
#Obiettivo
#Leggere una word in memoria x che rappresenta la lunghezza dell’array.

#L’array inizia subito dopo questa word, ed è lungo x elementi.

#Sommare tutti gli elementi dell’array.

#Stampare la somma.
###

.globl main

.data
length: .word 4
array: .word -2, 3, 5, 9


.text
main:
la t0, length # carico in t0 l'indirizzo della variabile length
lw t1, 0(t0) # leggiamo il valore contenuto in length, cioè 4, e lo mettiamo in t1

li t2, 0 # inizializziamo la somma a 0, t2 sarà il registro in cui accumuliamo il totale
li t3,0 # inizializziamo un contatore a 0, ci servirà per sapere quanti numeri dell'array abbiamo già sommato

la t4, array #carichiamo in t4 l'indirizzo dell'array

# geniale:
loop:
bge t3, t1 end #se il contatore t3 è >= al numero totale di elementi t1, esci dal ciclo
lw t5, 0(t4) ## in t5 metto il primo elemento dell'array, poi il sec, ...
add t2, t2, t5 # prima somma la mettiamo nell'accumulatore t2
addi t4, t4, 4 # così passiamo all'elemento successivo dell'array, +4 byte all'indirizzo
addi t3, t3, 1 # incrementiamo il contatore t3 di 1
j loop

end:
mv a0, t2 # add a0, t2, zero
li a7, 1
ecall










