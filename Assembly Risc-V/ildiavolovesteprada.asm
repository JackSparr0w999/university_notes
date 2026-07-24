.data
str_src:    .asciz "ciao"
str_dest:   .space 20        # spazio vuoto per la stringa copiata

.text
.globl main

main:
    # a0 = destinazione, a1 = sorgente
    la a0, str_dest          # carica indirizzo di destinazione
    la a1, str_src           # carica indirizzo della stringa sorgente
    jal copiaStringa         # chiama la funzione

    # stampa la stringa copiata
    li a7, 4                 # syscall print_string
    la a0, str_dest
    ecall

    # termina il programma
    li a7, 10                # syscall exit
    ecall

# -------------------------------------
# void copiaStringa(char* x, char* y)
# copia byte per byte fino a '\0'
# -------------------------------------
.globl copiaStringa

copiaStringa:
    

    # a0 = x (dest), a1 = y (src)
    mv s1, a0        # s1 = x
    mv s2, a1        # s2 = y
    li s0, 0         # i = 0

loop:
    add t0, s2, s0   # t0 = y + i
    lb t1, 0(t0)     # t1 = y[i]

    add t2, s1, s0   # t2 = x + i
    sb t1, 0(t2)     # x[i] = y[i]

    beq t1, x0, fine # se y[i] == '\0', termina
    addi s0, s0, 1   # i++
    j loop

fine:
    
    ret
