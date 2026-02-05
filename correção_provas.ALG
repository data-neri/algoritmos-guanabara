algoritmo "CorrecaoProvas"
var
   gabarito: vetor[1..5] de caractere
   nomeAluno: caractere
   respostas: vetor[1..5] de caractere
   notas: vetor[1..50] de real
   nomes: vetor[1..50] de caractere
   presenca: vetor[1..50] de caractere
   i, j, numAlunos: inteiro
   acertos: inteiro
   somaNotas, media: real

inicio

   escreval("PASSO 1 - Cadastro de Gabarito")
   escreval("---")
   para i de 1 ate 5 faca
      escreva("Questao ", i, ": ")
      leia(gabarito[i])
   fimpara

   escreval()
   escreval("---")

   escreva("Quantos alunos na turma? ")
   leia(numAlunos)

   para j de 1 ate numAlunos faca
      escreval()
      escreval("ALUNO ", j)
      escreval("---")
      escreva("Nome: ")
      leia(nomeAluno)
      nomes[j] <- nomeAluno

      escreva("O aluno faltou? (S/N): ")
      leia(presenca[j])

      se (presenca[j] = "S") ou (presenca[j] = "s") entao
         notas[j] <- 0.0
      senao
         escreval("RESPOSTAS DADAS")
         acertos <- 0
         para i de 1 ate 5 faca
            escreva("Questao ", i, ": ")
            leia(respostas[i])
            se respostas[i] = gabarito[i] entao
               acertos <- acertos + 1
            fimse
         fimpara
         notas[j] <- acertos * 2.0
      fimse
   fimpara


   somaNotas <- 0
   para j de 1 ate numAlunos faca
      somaNotas <- somaNotas + notas[j]
   fimpara
   media <- somaNotas / numAlunos

   escreval()
   escreval()
   escreval("NOTAS FINAIS")
   escreval("---")

   para j de 1 ate numAlunos faca
      se (presenca[j] = "S") ou (presenca[j] = "s") entao
         escreval(nomes[j], "    T ", notas[j]:4:1)
      senao
         escreval(nomes[j], "    ", notas[j]:4:1)
      fimse
   fimpara

   escreval("---")
   escreval("Media da Turma: ", media:4:1)
   escreval()
fimalgoritmo