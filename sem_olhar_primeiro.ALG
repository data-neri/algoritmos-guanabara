algoritmo "semnome"
var
 L1, L2, L3: INTEIRO
  EQ, ES: LOGICO
inicio
   ESCREVAL ("INFORME ONE NUMBER")
   LEIA (L1)
   ESCREVAL ("INFORME ONE NUMBER")
   LEIA (L2)
   ESCREVAL ("INFORME ONE NUMBER")
   LEIA (L3)
   EQ <- (L1=L2) e (L2=L3)
   ES <- (L1<>L2) E (L2<>L3) E (L1<>L3)
   ESCREVAL ("O /\ É EQUILATERO",EQ)
   ESCREVAL ("O /\ É ESCALENO",ES)
fimalgoritmo