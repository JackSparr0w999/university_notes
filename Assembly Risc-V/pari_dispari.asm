.globl main

.data
ispari: .asciz "Il numero è pari"
isdispari: .asciz "Il numero è dispari"

.text
main:
li s0, 7  # s0 contiene il numero da controllare
andi t1, s0, 1  # t1 = s0 & 1 --> confronta il bit meno significativo del valore contenuto in s0 con 1
#quindi sostanzialmente confronta l'ultimo bit a dx di 1000 = 8 con l'immediato 0001, questo permette di capire
#se un numero è pari, il confronto tra 0 and 1 darà 0 quindi verrà salvato in t1 0, contrariamente 
#confronto 1 (bit meno significativo di un numero in s0) con 1, 1 and 1 è 1 quindi salvo 1 in t1.
#poi farò beq: se ciò che sta in t1 è zero allora è pari, altrimenti è dispari.

beq t1, x0, pari    # se t1 == 0 → vai all'etichetta 'pari'
j dispari           # altrimenti vai a 'dispari'

pari:
  # codice per numero pari
  la, a0, ispari
  li a7, 4
  ecall
  j fine

dispari:
  # codice per numero dispari
  la a0, isdispari
  li a7, 4
  ecall

fine:
