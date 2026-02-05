algoritmo "SistemaMatrizes"
var
   matriz: vetor[1..10, 1..10] de inteiro
   n, m, i, j, opcao: inteiro
   soma, maior, menor, media: real
inicio
   escreval("=== SISTEMA DE MATRIZES ===")
   escreva("Digite o número de linhas (máximo 10): ")
   leia(n)
   escreva("Digite o número de colunas (máximo 10): ")
   leia(m)

   // Preenchimento da matriz
   escreval("")
   escreval("=== PREENCHIMENTO DA MATRIZ ===")
   para i de 1 ate n faca
        para j de 1 ate m faca
             escreva("Elemento [", i, ",", j, "]: ")
             leia(matriz[i, j])
        fimpara
   fimpara

   // Menu principal
   repita
        escreval("")
        escreval("=== MENU DE OPÇÕES ===")
        escreval("1. Mostrar matriz completa")
        escreval("2. Mostrar diagonal principal (se for quadrada)")
        escreval("3. Mostrar diagonal secundária (se for quadrada)")
        escreval("4. Mostrar elementos pares")
        escreval("5. Mostrar elementos ímpares")
        escreval("6. Mostrar elementos de uma linha específica")
        escreval("7. Mostrar elementos de uma coluna específica")
        escreval("8. Calcular soma de todos elementos")
        escreval("9. Calcular média dos elementos")
        escreval("10. Encontrar maior elemento")
        escreval("11. Encontrar menor elemento")
        escreval("12. Mostrar matriz transposta")
        escreval("13. Mostrar elementos acima da diagonal principal")
        escreval("14. Mostrar elementos abaixo da diagonal principal")
        escreval("0. Sair do sistema")
        escreva("Escolha uma opção: ")
        leia(opcao)

        escolha (opcao)
        caso 1
             escreval("=== MATRIZ COMPLETA ===")
             para i de 1 ate n faca
                  para j de 1 ate m faca
                       escreva(matriz[i, j]:4)
                  fimpara
                  escreval("")
             fimpara

        caso 2
             se (n = m) entao
                  escreval("=== DIAGONAL PRINCIPAL ===")
                  para i de 1 ate n faca
                       escreva(matriz[i, i]:4)
                  fimpara
                  escreval("")
             senao
                  escreval("A matriz não é quadrada! Não tem diagonal principal.")
             fimse

        caso 3
             se (n = m) entao
                  escreval("=== DIAGONAL SECUNDÁRIA ===")
                  para i de 1 ate n faca
                       escreva(matriz[i, n - i + 1]:4)
                  fimpara
                  escreval("")
             senao
                  escreval("A matriz não é quadrada! Não tem diagonal secundária.")
             fimse

        caso 4
             escreval("=== ELEMENTOS PARES ===")
             para i de 1 ate n faca
                  para j de 1 ate m faca
                       se (matriz[i, j] % 2 = 0) entao
                            escreva(matriz[i, j]:4)
                       senao
                            escreva("   -")
                       fimse
                  fimpara
                  escreval("")
             fimpara

        caso 5
             escreval("=== ELEMENTOS ÍMPARES ===")
             para i de 1 ate n faca
                  para j de 1 ate m faca
                       se (matriz[i, j] % 2 = 1) entao
                            escreva(matriz[i, j]:4)
                       senao
                            escreva("   -")
                       fimse
                  fimpara
                  escreval("")
             fimpara

        caso 6
             escreva("Digite o número da linha (1 a ", n, "): ")
             leia(i)
             se (i >= 1) e (i <= n) entao
                  escreval("=== LINHA ", i, " ===")
                  para j de 1 ate m faca
                       escreva(matriz[i, j]:4)
                  fimpara
                  escreval("")
             senao
                  escreval("Linha inválida!")
             fimse

        caso 7
             escreva("Digite o número da coluna (1 a ", m, "): ")
             leia(j)
             se (j >= 1) e (j <= m) entao
                  escreval("=== COLUNA ", j, " ===")
                  para i de 1 ate n faca
                       escreval(matriz[i, j])
                  fimpara
             senao
                  escreval("Coluna inválida!")
             fimse

        caso 8
             soma <- 0
             para i de 1 ate n faca
                  para j de 1 ate m faca
                       soma <- soma + matriz[i, j]
                  fimpara
             fimpara
             escreval("Soma de todos elementos: ", soma)

        caso 9
             soma <- 0
             para i de 1 ate n faca
                  para j de 1 ate m faca
                       soma <- soma + matriz[i, j]
                  fimpara
             fimpara
             media <- soma / (n * m)
             escreval("Média dos elementos: ", media:0:2)

        caso 10
             maior <- matriz[1, 1]
             para i de 1 ate n faca
                  para j de 1 ate m faca
                       se (matriz[i, j] > maior) entao
                            maior <- matriz[i, j]
                       fimse
                  fimpara
             fimpara
             escreval("Maior elemento: ", maior)

        caso 11
             menor <- matriz[1, 1]
             para i de 1 ate n faca
                  para j de 1 ate m faca
                       se (matriz[i, j] < menor) entao
                            menor <- matriz[i, j]
                       fimse
                  fimpara
             fimpara
             escreval("Menor elemento: ", menor)

        caso 12
             escreval("=== MATRIZ TRANSPOSTA ===")
             para j de 1 ate m faca
                  para i de 1 ate n faca
                       escreva(matriz[i, j]:4)
                  fimpara
                  escreval("")
             fimpara

        caso 13
             se (n = m) entao
                  escreval("=== ELEMENTOS ACIMA DA DIAGONAL PRINCIPAL ===")
                  para i de 1 ate n faca
                       para j de 1 ate m faca
                            se (j > i) entao
                                 escreva(matriz[i, j]:4)
                            senao
                                 escreva("    ")
                            fimse
                       fimpara
                       escreval("")
                  fimpara
             senao
                  escreval("A matriz não é quadrada!")
             fimse

        caso 14
             se (n = m) entao
                  escreval("=== ELEMENTOS ABAIXO DA DIAGONAL PRINCIPAL ===")
                  para i de 1 ate n faca
                       para j de 1 ate m faca
                            se (j < i) entao
                                 escreva(matriz[i, j]:4)
                            senao
                                 escreva("    ")
                            fimse
                       fimpara
                       escreval("")
                  fimpara
             senao
                  escreval("A matriz não é quadrada!")
             fimse

        caso 0
             escreval("Saindo do sistema...")

        outrocaso
             escreval("Opção inválida! Digite um número entre 0 e 14.")

        fimescolha
   ate (opcao = 0)

   escreval("=== FIM DO SISTEMA ===")
fimalgoritmo