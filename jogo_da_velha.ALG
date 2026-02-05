algoritmo "Jogo_da_Velha"
var
   tab: vetor [1..3, 1..3] de caractere
   l, c, jogadas, linha, coluna: inteiro
   jogador: caractere
   venceu: logico
   p: caractere // Para as pausas de erro

inicio
   // Inicializar o tabuleiro com espaços vazios
   para l de 1 ate 3 faca
      para c de 1 ate 3 faca
         tab[l,c] <- " "
      fimpara
   fimpara

   jogador <- "X"
   jogadas <- 0
   venceu <- falso

   repita
      limpatela
      escreval("      JOGO DA VELHA")
      escreval("-------------------------")
      para l de 1 ate 3 faca
         escreval("   ", tab[l,1], "  |  ", tab[l,2], "  |  ", tab[l,3])
         se l < 3 entao
            escreval("  --------------")
         fimse
      fimpara
      escreval("-------------------------")

      se venceu entao
         escreval("PARABENS! O JOGADOR [", jogador, "] VENCEU!")
         interrompa
      fimse

      se jogadas = 9 entao
         escreval("DEU VELHA! Ninguém venceu.")
         interrompa
      fimse

      escreval("Vez do jogador [", jogador, "]")
      escreva("Escolha a LINHA (1-3): ")
      leia(linha)
      escreva("Escolha a COLUNA (1-3): ")
      leia(coluna)

      // Validação de limites e posição ocupada
      se (linha < 1) ou (linha > 3) ou (coluna < 1) ou (coluna > 3) entao
         escreval("ERRO: Escolha de 1 a 3! Aperte ENTER.")
         leia(p)
      senao
         se tab[linha, coluna] <> " " entao
            escreval("ERRO: Essa casa ja esta ocupada! Aperte ENTER.")
            leia(p)
         senao
            // Registra a jogada
            tab[linha, coluna] <- jogador
            jogadas <- jogadas + 1

            // Verificar se houve vencedor (Linhas e Colunas)
            para l de 1 ate 3 faca
               se (tab[l,1] = jogador) e (tab[l,2] = jogador) e (tab[l,3] = jogador) entao
                  venceu <- verdadeiro
               fimse
               se (tab[1,l] = jogador) e (tab[2,l] = jogador) e (tab[3,l] = jogador) entao
                  venceu <- verdadeiro
               fimse
            fimpara

            // Verificar Diagonais
            se (tab[1,1] = jogador) e (tab[2,2] = jogador) e (tab[3,3] = jogador) entao
               venceu <- verdadeiro
            fimse
            se (tab[1,3] = jogador) e (tab[2,2] = jogador) e (tab[3,1] = jogador) entao
               venceu <- verdadeiro
            fimse

            // Se não venceu, troca o jogador
            se venceu = falso entao
               se jogador = "X" entao
                  jogador <- "O"
               senao
                  jogador <- "X"
               fimse
            fimse
         fimse
      fimse
   ate falso

   escreval("Fim da partida.")
fimalgoritmo