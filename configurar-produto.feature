# language: pt

Funcionalidade: Configurar produto
  Como cliente da EBAC-SHOP
  Quero configurar meu produto de acordo com meu tamanho e gosto e escolher a quantidade
  Para depois inserir no carrinho

  Contexto:
    Dado que estou na página de configuração de um produto

  Cenário: Configurar produto informando cor, tamanho e quantidade
    Quando seleciono uma cor disponível
    E seleciono um tamanho disponível
    E informo a quantidade "2"
    Então o produto deve estar configurado com a cor selecionada
    E o produto deve estar configurado com o tamanho selecionado
    E a quantidade do produto deve ser "2"
    E devo poder inserir o produto no carrinho

  Esquema do Cenário: Validar o limite de quantidade por venda
    Quando seleciono uma cor disponível
    E seleciono um tamanho disponível
    E informo a quantidade "<quantidade>"
    Então o sistema deve apresentar o resultado "<resultado>"

    Exemplos:
      | quantidade | resultado                                      |
      | 1          | aceitar a quantidade                          |
      | 10         | aceitar a quantidade                          |
      | 11         | impedir a quantidade e informar o limite de 10 |

  Cenário: Impedir a configuração sem selecionar uma cor
    Quando não seleciono uma cor
    E seleciono um tamanho disponível
    E informo a quantidade "1"
    Então o sistema deve informar que a cor é obrigatória
    E não devo poder inserir o produto no carrinho

  Cenário: Impedir a configuração sem selecionar um tamanho
    Quando seleciono uma cor disponível
    E não seleciono um tamanho
    E informo a quantidade "1"
    Então o sistema deve informar que o tamanho é obrigatório
    E não devo poder inserir o produto no carrinho

  Cenário: Impedir a configuração sem informar a quantidade
    Quando seleciono uma cor disponível
    E seleciono um tamanho disponível
    E deixo a quantidade sem preenchimento
    Então o sistema deve informar que a quantidade é obrigatória
    E não devo poder inserir o produto no carrinho

  Cenário: Limpar a configuração e retornar ao estado original
    Dado que selecionei uma cor disponível
    E selecionei um tamanho disponível
    E informei a quantidade "3"
    Quando clico no botão "limpar"
    Então a cor deve voltar ao estado original
    E o tamanho deve voltar ao estado original
    E a quantidade deve voltar ao valor inicial
