#voglio contare il numero di occorrenze in cui un carattere è preceduto da un caratere identico
#e poi a capo la somma totale dei valori numerici presi una cifra alla volta
.globl main

.data
input: .space 20

.text
main:
li a7, 8
la a0, input
li a1, 20
ecall

var:
mv s0, a0
li s1, 0xA
li s2, 0 #contatore occorrenze
mv s3, a0

addi sp, sp, -4  #attenzione l'indirizzo s0 è grande 4 byte, cioè una word, non un solo byte
sw s0, 0(sp)

jal contaOccorrenze
li a7, 10
ecall

contaOccorrenze:
addi s0, s0, 1
lb t0, 0(s0)
beq t0, s1, result

addi s0, s0, -1
lb t1, 0(s0)

beq t0, t1, match
addi s0, s0, 1
j contaOccorrenze

match:
addi s2, s2, 1
addi s0, s0, 1
j contaOccorrenze

result:
li a7, 1
mv a0, s2
ecall

li a7, 11
mv a0, s1
ecall

lw s0, 0(sp)
addi sp, sp, 4 #avrei potuto anche evitare di usare lo stack, e mettere un altro indirizzo

somma:
lb t2, 0(s0)
beq t2, s1, exit
addi t2, t2, -48
add s4, s4, t2
addi s0, s0, 1
j somma

exit:
li a7, 1
mv a0, s4
ecall

ret


