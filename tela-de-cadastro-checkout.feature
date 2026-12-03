# language: pt

Funcionalidade: Cadastro do cliente no Checkout
  Como cliente da EBAC-SHOP
  Quero concluir meu cadastro
  Para finalizar minha compra

  Contexto:
    Dado que o cliente esteja na tela de cadastro do Checkout

  @cadastro @positivo
  Cenário: Concluir cadastro preenchendo todos os campos obrigatórios
    Quando o cliente preencher todos os campos obrigatórios, identificados com asterisco, com dados válidos
    E informar um endereço de e-mail em formato válido
    E confirmar o cadastro
    Então o sistema deve concluir o cadastro do cliente
    E deve permitir que o cliente prossiga com a finalização da compra

  @cadastro @obrigatorios @negativo
  Cenário: Tentar concluir cadastro com campos obrigatórios vazios
    Quando o cliente deixar um ou mais campos obrigatórios vazios
    E tentar confirmar o cadastro
    Então o sistema deve impedir a conclusão do cadastro
    E deve exibir uma mensagem de alerta informando que os campos obrigatórios devem ser preenchidos

  @cadastro @email @negativo
  Esquema do Cenário: Impedir cadastro com endereço de e-mail em formato inválido
    Quando o cliente preencher todos os campos obrigatórios com dados válidos
    E informar o e-mail "<email>"
    E tentar confirmar o cadastro
    Então o sistema deve impedir a conclusão do cadastro
    E deve exibir uma mensagem de erro referente ao formato inválido do e-mail

    Exemplos:
      | email                 |
      | cliente               |
      | cliente@              |
      | @exemplo.com          |
      | cliente@exemplo       |
      | cliente exemplo.com   |
