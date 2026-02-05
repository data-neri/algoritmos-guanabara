algoritmo "numerar"
var
 vet: vetor[1..10]de inteiro
 i, j,aux:inteiro
inicio
   para i<- 1 ate 10 faca
    escreva("escreva um valor")
    leia(vet[i])
   fimpara

   para i <-1 ate 10 faca
     para j <-i+1 ate 10 faca
         Se(vet[i] > vet[j]) então
          aux <-vet[i]
          vet[i]<-vet[j]
          vet[j]<-aux
          fimse
     fimpara
   fimpara

  para i<-1 ate 10 faca
   escreva("{", vet[i]," }")
  fimpara
fimalgoritmo