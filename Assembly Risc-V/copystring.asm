.globl main

.data
src_string: .asciz "Hello"
dest_string: .space 20

.text
main:
la s0, src_string
la s1, dest_string

jal copyString
li a7, 4
la a0, dest_string
ecall

li a7, 10
ecall

copyString:
lb t0, 0(s0)
beq t0, x0, exit
sb t0, 0(s1)
addi s0, s0, 1 #s0=29900+0 #s0=29900+1 # s0=29901+1 perfetto, il problema era se incrementavo con un registro
addi s1, s1, 1

#potevo anche fare li s2=0
#add t1, s0, s2 incremento l'indirizzo source +1,+2,+3 ma parto sempre dall'indirizo base 
#add t2, s1, s2 incremento l'indirizzo dest
#addi s2, s2, 1 incremento il contatore ovvero la i di string[i]
j copyString

exit:
jalr x0, x1, 0 #(ret)


