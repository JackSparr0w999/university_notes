# ho un intero n=9, voglio un ciclo while che itera finchè n>0
# ed ha come unica condizione: n = n-1
# il ciclo while non è altro che  un brench con una condizione:
# se n raggiunge 0, usciamo dal ciclo, se non è vera (else) n = n-1
.globl main

.text
main:
li t0, 9

loop:
beq zero, t0, end # visto che appena n = 0 il ciclo si stoppa
addi t0, t0, -1
j loop

end:
li a7, 10
ecall


