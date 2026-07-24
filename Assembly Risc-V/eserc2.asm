# carica 4 numeri interi presenti in memoria in word contigue
# calcola la media
# il valore calcolato va salvato in un' ulteriore posizione della memoria
# contigua a quelle usate per il calcolo.

.globl main

.data
num1: .word 10, 12, 23, 34 # la word pesa 4 byte

finalValue: .word 0

.text
main:
la t0, num1 # metto in t0 l'indirizzo di num1
lw t1, 0(t0 ) # adesso in t1 c'è 10
lw t2, 4(t0) # prendo il 12, dall'address di num1 + 4 e lo carico in t2
lw t3, 8(t0)
lw t4, 12(t0)

#non posso sommare 4 valori insieme
add t5, t1, t2 #t1+t2
add t5, t5, t3 #ora ho t1+t2+t3
add t5, t5, t4 #in t5 ho t1+t2+t3+t4
srai t5, t5, 2 # divisione right, moltiplicazione left

sw t5, 16(t0) #metto il contenuto di t5 nell'indirizzo di memoria di num1 +16 

end: 
li a7, 10
ecall







