.globl main

.data
input: .space 20

.text
main:
li a7, 8
la a0, input
li a1, 20
ecall

li s0, 0x2F #\ se lo incontro vado a capo
li s1, 0xA #\n se lo incontro è finita la stringa
la s2, input

## scrivi qui il tuo codice ##
#in memoria ho una stringa del tipo 1010/1101 deve convertire in decimale 10 a capo 10 a capo  11 e a capo 01 (a due a due) se ho un terzo lo scarto
#se incontro / vado a capo, 10 --> 0 x 2^0 + 1 x 2^1 = 2 - slli destinazione, binario (1 o 0), 0 o 1 (2^0 se primo valore, 2^1 se secondo)

jal loop
li a7,10
ecall

loop:
lb t0, 0(s2) # in t0 avrò 48 = 0 oppure 49 = 1 va convertito
beq t0, s0, a_capo 
beq t0, s1, exit 

addi t0, t0, -48
slli t1, t0, 1 # attento il primo byte è = binario * 2^1 non 2^0

addi s2, s2, 1

lb t0, 0(s2)
beq t0, s0, a_capo
beq t0, s1, exit 

addi t0, t0, -48
slli t2, t0, 0 # binario * 2^0

add t3, t2, t1

mv a0, t3
li a7, 1
ecall

continuo:
addi s2, s2, 1
j loop

a_capo:
li a7, 11
mv a0, s1
ecall
j continuo

exit:
ret
 

