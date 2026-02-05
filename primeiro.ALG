algoritmo "semnome"
var
  en, r, P, T :real
inicio
  escreval("Qual o valor do emprestimo?")
   leia (En)
    r <- (En *20)/100
     En <- (r+En)
      escreval("Da um total de", En, " gostaria parcelas em quantas vezes?")
       Leia(P)
        T <- En / P
         escreva("O total de parcelas que deverão ser pagas serão de", T)
fimalgoritmo