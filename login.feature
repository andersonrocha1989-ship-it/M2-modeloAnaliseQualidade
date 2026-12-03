# language: pt

Funcionalidade: Login na plataforma EBAC-SHOP
  Como cliente da EBAC-SHOP
  Quero fazer o login (autenticação) na plataforma
  Para visualizar meus pedidos

  Contexto:
    Dado que o cliente esteja na página de login da EBAC-SHOP

  Cenário: Realizar login com dados válidos
    Quando o cliente informar um usuário válido
    E informar uma senha válida
    E confirmar o login
    Então o sistema deve autenticar o cliente
    E direcioná-lo para a tela de checkout

  Cenário: Tentar realizar login com usuário inválido
    Quando o cliente informar um usuário inválido
    E informar uma senha válida
    E confirmar o login
    Então o sistema deve exibir a mensagem "Usuário ou senha inválidos"
    E não deve direcionar o cliente para a tela de checkout

  Cenário: Tentar realizar login com senha inválida
    Quando o cliente informar um usuário válido
    E informar uma senha inválida
    E confirmar o login
    Então o sistema deve exibir a mensagem "Usuário ou senha inválidos"
    E não deve direcionar o cliente para a tela de checkout

  Esquema do Cenário: Validar tentativas de login com credenciais inválidas
    Quando o cliente informar o usuário "<usuario>"
    E informar a senha "<senha>"
    E confirmar o login
    Então o sistema deve exibir a mensagem "Usuário ou senha inválidos"
    E não deve direcionar o cliente para a tela de checkout

    Exemplos:
      | usuario           | senha          |
      | usuario_invalido  | senha_valida   |
      | usuario_valido    | senha_invalida |
