algoritmo "ReservaCinema"
var
   lugares: vetor[1..10] de inteiro
   i, lugar: inteiro
   opcao: caractere
   reservas: inteiro
inicio
   // Inicializar (0 = livre, 1 = reservado)
   para i de 1 ate 10 faca
      lugares[i] <- 0
   fimpara

   reservas <- 0
   opcao <- "S"
   repita
      // Mostrar lugares
      escreval("======================")
      escreval("   LUGARES CINEMA")
      escreval("======================")
      escreval("")
      escreval("Lugares 1-5:")
      para i de 1 ate 5 faca
         se lugares[i] = 0 entao
            escreva("[B", i, "] ")
         senao
            escreva("[----] ")
         fimse
      fimpara
      escreval("")
      escreval("")
      escreval("Lugares 6-10:")
      para i de 6 ate 10 faca
         se lugares[i] = 0 entao
            escreva("[B", i, "] ")
         senao
            escreva("[----] ")
         fimse
      fimpara
      escreval("")
      escreval("")
      escreva("Escolha um lugar (1-10): ")
      leia(lugar)
      se (lugar < 1) ou (lugar > 10) entao
         escreval("Erro: Escolha entre 1 e 10!")
      senao
         se lugares[lugar] = 1 entao
            escreval("Lugar já reservado!")
         senao
            lugares[lugar] <- 1
            reservas <- reservas + 1
            escreval("Lugar B", lugar, " reservado!")
         fimse
      fimse
      escreval("")
      escreva("Nova reserva? (S/N): ")
      leia(opcao)
   ate (opcao = "N") ou (opcao = "n")
   escreval("")
   escreval("Total de reservas: ", reservas)
   escreval("Programa encerrado.")

fimalgoritmo