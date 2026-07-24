.globl main

.text
main:
li t0, 3 # g
li t1, 2 # h
li t2, 6 # i
li s0, 1  # j

jal x1, funzione
#dopo il ritorno a0 conterrà f e potremo stamparlo
li a7, 1
ecall
li a7, 10
ecall


funzione:
# --- Salvataggio dello stato nello stack ---
addi sp, sp, -16  # facciamo posto a 4 elementi
sw t0, 12(sp)
sw t1, 8(sp)      # salviamo il contenuto dei registri nello stack agli indirizzi di sp con vari offset
sw t2, 4(sp)      
sw s0, 0(sp)

# --- Faccio i conti che mi servono ---
add t0, t0, t1 # g+h
add t2, t2, s0 # i+j
sub s0, t0, t2 # f = (g+h)-(i+j)

add a0, s0, zero

# --- Rimetto tutte le variabili a posto ---
lw s0, 0(sp) # riprendo i valori che avevo salvato nello stack e li rimetto nei registri.
lw t2, 4(sp)
lw t1, 8(sp) 
lw t1, 12(sp) 

addi sp, sp, 12

jalr x0, x1, 0 # vado all'indirizzo in x1 +0 e non salvo l'indirizzo di ritorno, quindi sto facendo ret, e ritorno all'istruzione dopo jal




