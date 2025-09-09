programa {
  inclua biblioteca Util --> u

  inteiro labirinto[5][5]
  inteiro mapa [5][5]
  inteiro x, y = 0
  inteiro i, j = 0
  inteiro tesouroX
  inteiro tesouroY
  inteiro armadilhaX
  inteiro armadilhaY
  cadeia direcao
  
  funcao inicio() 
  {

    escreva("Você chega na entrada da pirâmide, a sua frente um labirinto e além dele o tesouro perdido. \n ")

    // Inicializa o labirinto com espaços vazios (0).
    para (x = 0; x < 5; x++) 
    {
      para (y = 0; y < 5; y++) 
      {
        labirinto[x][y] = 0
      }
    }

    // Coloca as paredes (1). 
    labirinto[1][1] = 1
    labirinto[1][3] = 1
    labirinto[2][1] = 1
    labirinto[2][2] = 1
    labirinto[3][4] = 1
    labirinto[4][1] = 1
    labirinto[4][2] = 1
    labirinto[4][4] = 1

    // Posição inicial para o explorador.
    x = 0
    y = 0
    i = 0
    j = 0

    // Começa a função de sorteio do tesouro e armadilha.
    sorteio(4,4,0,4)

    // Monta o "mapa" igual o labirinto.
    mapa = labirinto

    // Começa a função para seguir a posição do jogador.
    telemetria(x,y)
  }

  funcao sorteio(inteiro tesouroX, inteiro tesouroY, inteiro armadilhaX, inteiro armadilhaY) 
  {
    // Colocar o tesouro.
    inteiro tesouroX = u.sorteia(0,4)
    inteiro tesouroY = u.sorteia(0,4)

    se (labirinto[tesouroX][tesouroY] == 0) 
    {
      labirinto[tesouroX][tesouroY] = 9
    } senao 
    {
      sorteio(4,4,0,4)
    }
    // Colocar a armadilha.
    inteiro armadilhaX = u.sorteia(0,4)
    inteiro armadilhaY = u.sorteia(0,4)

    se (labirinto[armadilhaX][armadilhaY] == 0) 
    {
      labirinto[armadilhaX][armadilhaY] = 3
    } senao 
    {
      sorteio(4,4,0,4)
    }

    // localização do tesouro e armadilha (Para Testes).
    escreva(" Tesouro em ",tesouroX,", " , tesouroY, "\n" )
    escreva(" Armadilha em ", armadilhaX,", " , armadilhaY, "\n" )
  }

  // Função para seguir o posicionamento do jogador.
  funcao telemetria(inteiro x, inteiro y)  
  {
    // Enquanto não encontrar o tesouro.
    enquanto (labirinto[x][y] != 9) 
    {
      escreva("Explorador está na posição: (", x, ",", y, ") \n")
      
      escreva(" para onde ele deve seguir? (escreva a NORTE, SUL, LESTE ou OESTE): ")

      leia( direcao )

      se (direcao == "NORTE" ou direcao == "norte") 
      {
        j = (j-1)
      } senao se (direcao == "SUL" ou direcao == "sul") 
      {
        j = (j+1)
      } senao se (direcao == "LESTE" ou direcao == "leste") 
      {
        i = (i+1)
      } senao se (direcao == "OESTE" ou direcao == "oeste")
      {
        i = (i-1)
      } senao 
      {
        escreva("Essa direção não existe.")
      }

      se (mapa[i][j] == 1) 
      {
        escreva("Tem uma parede nessa direção!!! \n")
        i = x
        j = y
      } senao 
      {
        x = i
        y = j
      }

      se (labirinto[x][y] == 3) 
      {
        escreva("Você caio na armadilha!!!")
        x = 0
        y = 0
      }

    }
      // Quando achar o tesouro.
        escreva("Você encontrou o tesouro!!! \n")
      
  }
}
