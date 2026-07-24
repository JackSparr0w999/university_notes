# while (vettore[i] == k)
#        i+=1;

.globl main

.data 

vettore: .word 0,1,2,3,4,5,6,7

# ho vettore[4] per accedere al quarto elemento
# devo aggiungere 16 all'indirizzo base del vettore

.text
main:
li t0, 5  # k = 5
li t3, 0  # i = 0
la t1, vettore  # indirizzo base del vettore

ciclo:
slli t2, t3, 2  # t2 = i*4
add t2, t2, t1  # t2 = indirizzo di vettore[i]

lw s1, 0(t2) # in s1 carico valore presente in vettore[i]

#non dimentichiamoci che è un ciclo, usciamo quando vettore[i] diverso da k

beq s1, t0, exit_block
addi t3, t3, 1 # se vettore[i] diverso k incrementiamo i di 1 
j ciclo # beq x0, x0, ciclo

exit_block:
add a0, s1, zero
li a7, 1
ecall

li a7, 10
ecall



