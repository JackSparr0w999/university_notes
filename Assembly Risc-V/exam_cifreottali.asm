 #questo programmino stampa le cifre ottali partendo da un numero binario;
 #le stampa tutte attaccate, poi va a capo e stampa 0 se il numero delle cifre del numero
 #binario era un multiplo di tre (es. 111000111 -> cifre 9) oppure stampa 1 se mancano dei simboli
 #poi ancora va a capo e stampa il numero di cifre ottali stampate.
.globl main

.data
buffer: .space 26
output: .byte 0,0,0,0,0,0,0,0,0 #array di byte in memoria

.text
main:
li a7, 8
la a0, buffer
li a1, 26
ecall

la a2, output

var:
mv s0, a0
li s1, 0xA
li s2, 0 # totale cifre ottali convertite
li s3, 1 # simbolo mancante
li s4, 0 # terzetti perfetti
li s5, 0 # cifra ottale

jal funzione
li a7, 11
mv a0, s1
ecall

li a7, 1
mv a0, s2
ecall

li a7, 10
ecall

funzione:
lb t0, 0(s0)
beq t0, s1, exit
addi t0, t0, -48
slli s4, s4, 1 # s4 = s4*2^1
add s4, s4, t0
addi s0, s0, 1

lb t0, 0(s0)
beq t0, s1, missing_2_3 #ho letto 1 byte manca il secondo e il terzo
addi t0, t0, -48
slli s4, s4, 1 # s4 = s4*2^1
add s4, s4, t0
addi s0, s0, 1

lb t0, 0(s0)
beq t0, s1, missing_3 #ho letto due byte manca il terzo
addi t0, t0, -48
slli s4, s4, 1 # s4 = s4*2^1
add s4, s4, t0

print:
li a7, 1
mv a0, s4
ecall

save:
addi s4, s4, 48
sb s4, 0(a2)
addi s0, s0, 1 # incremento indirizzo prossimo byte da leggere
addi a2, a2, 1 # incremento indirizzo prossimo salvataggio in memoria
addi s2, s2, 1 # arrivati qui abbiamo ottenuto la prima cifra ottale, incremento contatore
li s4, 0 # s4 va azzerato per riniziare a contare
j funzione

missing_2_3:
slli s4, s4, 2 #moltiplico s4 per due e poi per due quindi per 4 che è come aggiungere due bit=0
li a7, 1
mv a0, s4  #stampo la cifra 
ecall

addi s4, s4, 48
sb s4, 0(a2)

addi s2, s2, 1 #incremento contatore cifra ottale
j exit2

missing_3:
slli s4, s4, 1 # moltiplico per due s4, è come aggiungere il bit 0

li a7, 1
mv a0, s4
ecall

addi s4, s4, 48
sb s4, 0(a2)

addi s2, s2, 1 #incremento contatore cifra ottale
j exit2

exit:
li a7, 11 #vado a capo
mv a0, s1
ecall

li a7, 1 #stampo 0 in quanto il terzetto è perfetto
mv a0, s4
ecall
j exit3

exit2:
li a7, 11 #vado a capo
mv a0, s1
ecall

li a7, 1 #stampo 1 in quanto il terzxetto non è perfetto
mv a0, s3
ecall

exit3:
ret