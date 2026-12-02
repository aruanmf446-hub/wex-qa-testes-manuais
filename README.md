# Testes manuais funcionais — Swag Labs

Projeto da trilha WEX da DIO. O escopo cobre autenticação e carrinho em [Swag Labs](https://www.saucedemo.com/), com contas de demonstração mostradas pelo próprio site. Os casos abaixo são roteiros com resultados esperados.

## Plano e fluxo de trabalho

1. Registrar as histórias US-01 e US-02 no Jira e vincular os testes aos critérios de aceite.
2. Revisar os roteiros antes da execução e documentar escopo, ambiente e evidências no Confluence.
3. Executar cada caso em sessão limpa. Ao identificar uma falha, registrar passos, resultado observado, resultado esperado e evidência.
4. Retestar a correção e repetir os casos relacionados antes de encerrar o item.

Fluxo no Jira: A fazer → Em andamento → Em teste → Concluído. Se um teste falhar, o item volta para Em andamento com o defeito vinculado.

## Histórias de usuário

| História | Critérios de aceite |
| --- | --- |
| US-01 — Como cliente, quero entrar na loja para acessar o catálogo. | Credenciais válidas abrem o catálogo. Credenciais inválidas exibem erro e mantêm a tela de login. |
| US-02 — Como cliente, quero gerenciar meu carrinho antes de comprar. | Adicionar um item atualiza o contador e exibe o item no carrinho. Removê-lo atualiza a lista e o contador. |

## Mapa mental

- Autenticação
  - Credenciais válidas → catálogo
  - Senha inválida → erro e permanência no login
- Carrinho
  - Adicionar item → contador e lista atualizados
  - Remover item → lista vazia e contador removido

## Casos de teste passo a passo

| Caso | Pré-condição | Passos | Resultado esperado |
| --- | --- | --- | --- |
| CT-01 — Login válido | Sessão nova na tela inicial | 1. Digitar `standard_user`. 2. Digitar `secret_sauce`. 3. Clicar em Login. | O catálogo aparece com o título Products. |
| CT-02 — Senha inválida | Sessão nova na tela inicial | 1. Digitar `standard_user`. 2. Digitar uma senha incorreta. 3. Clicar em Login. | A tela de login permanece aberta e exibe mensagem de erro. |
| CT-03 — Adicionar produto | Usuário autenticado e carrinho vazio | 1. Adicionar Sauce Labs Backpack. 2. Abrir o carrinho. | O contador mostra 1 e o carrinho apresenta o produto com quantidade 1. |
| CT-04 — Remover produto | Sauce Labs Backpack no carrinho | 1. Abrir o carrinho. 2. Clicar em Remove para o produto. | O produto desaparece da lista e o contador deixa de aparecer. |
