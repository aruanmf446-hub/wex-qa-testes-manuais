# language: pt
Funcionalidade: Autenticação e carrinho na loja Swag Labs

  Cenário: Acessar o catálogo com uma conta válida
    Dado que estou na página de login com uma sessão nova
    Quando entro com o usuário "standard_user" e a senha de demonstração "secret_sauce"
    Então vejo o catálogo com o título "Products"

  Cenário: Rejeitar uma senha inválida
    Dado que estou na página de login com uma sessão nova
    Quando tento entrar com o usuário "standard_user" e uma senha inválida
    Então permaneço na página de login e vejo uma mensagem de erro

  Cenário: Adicionar um produto ao carrinho
    Dado que estou autenticado e meu carrinho está vazio
    Quando adiciono "Sauce Labs Backpack" e abro o carrinho
    Então vejo o produto com quantidade 1 e o contador do carrinho indica 1

  Cenário: Remover o único produto do carrinho
    Dado que estou no carrinho com apenas "Sauce Labs Backpack"
    Quando removo o produto
    Então a lista fica vazia e o contador desaparece
