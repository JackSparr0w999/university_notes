#PROGRAMMA CHE DECRIPTA PAROLE CRIPTATE IN CIFRATURA DI CESARE CON CHIAVE 6 

#Se il carattere è tra A (65) e Z (90), sottrae 6

#Se il risultato è inferiore a A, aggiunge 26 (lettere alfab inglese) per ritornare nell'alfabeto
#ma attenzione, l'alfabeto nel compito non aveva K e J

#Stessa logica delle maiuscole con range a (97)-z (122)

.globl main

.data
input: .space 40 #stringa criptata secondo la cifratura di cesare in chiave 6
output: .space 40 #stringa decriptata

.text
main:
la a0, input
li a7, 8
li a1, 40
ecall

mv s0, a0
li s1, '\n'
li s2, 'A'
li s3, 'z'
la s4, output
li s5, ' '
mv s6, s4

jal decript
#qui stampo il valore finale
mv a0, s4 #attenzione qui s4 è sballato
li a7, 4
ecall

li a7, 10
ecall #CHIUDEREEEEEEE DEVI CHIUDEREEEEEEEEEEE!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
#ALTRIMENTI STAMPA AMOREAMOREAMOREAMOREAMORE 

decript:
lb t0, 0(s0)
beq t0, s1, exit
beq t0, s5, space #attento: lo spazio non è x0
addi t0, t0, -6
blt t0, s2, outofrange
#in t0 ho l'ascii del carattere maiuscolo decriptato
sb t0, 0(s6)
addi s0, s0, 1
addi s6, s6, 1
j decript

space:
sb t0, 0(s6)
addi s0, s0, 1
addi s6, s6, 1
j decript

outofrange:
addi t0, t0, 26 #se sottrai semplicemente 6 ad 'A' (65), ottieni 59, che corrisponde a ';' in ASCII, non ad una lettera maiuscola. Per evitare questo errore, bisogna implementare il cosiddetto wrap-around, cioè riportare il carattere alla fine dell’alfabeto se si va “sotto” 'A'.
sb t0, 0(s6)
addi s0, s0, 1
addi s6, s6, 1
j decript

exit:
sb x0, 0(s6) #facoltativo in questo caso, ma se ci fossero altre cose attaccate in memoria senza il terminatore le stamperebbe
ret



