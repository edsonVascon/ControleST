# ControleST

Sistema de **Frente de Caixa (PDV)** e **Controle de Estoque** desenvolvido em Lazarus/Free Pascal.

Ideal para pequenos comércios que precisam de uma solução simples, leve e multiplataforma para gerenciar produtos, vendas e estoque.

---

## Funcionalidades

- Cadastro de produtos (mercadorias), categorias e fornecedores
- Cadastro de clientes e usuários
- Registro de vendas
- Controle de estoque com movimentações
- Abertura e fechamento de caixa
- Relatórios diários e por período
- Formas de pagamento

> **Status atual:** Fase inicial — modelagem do banco de dados concluída e início do desenvolvimento das telas.

---

## Tecnologias

| Tecnologia       | Uso                          |
|------------------|------------------------------|
| **Lazarus 4.x**  | IDE / Interface gráfica      |
| **Free Pascal**  | Linguagem de programação     |
| **Firebird 3.0** | Banco de dados               |
| **ZeosLib**      | Acesso ao banco de dados     |

O sistema é **multiplataforma** (Windows e Linux).

---

## Estrutura do Projeto

---

## Banco de Dados

O banco foi modelado com **14 tabelas** principais:

**Cadastros**
- Categorias, Fornecedores, Clientes, Usuários, Formas de Pagamento, Produtos

**Pedidos e Vendas**
- Pedidos, Itens do Pedido, Vendas, Itens da Venda, Pagamentos

**Controle Operacional**
- Caixas, Movimentos de Caixa, Movimentos de Estoque

Os scripts SQL, dicionário de dados e diagramas estão disponíveis na pasta `projeto/`.

---

## Como executar

1. Instale o **Lazarus** e o **Firebird 3.0**
2. Configure a conexão com o banco (ZeosLib)
3. Abra o arquivo `font/ControleSt.lpi` no Lazarus
4. Compile e execute

> Em breve serão adicionadas instruções mais detalhadas de instalação e configuração.

---

## Documentação

- [Documentação Técnica](projeto/DOCUMENTACAO.md)
- [Dicionário de Dados](projeto/dicionario_dados.md)

---

## Autor

Desenvolvido por **Edson Vascon**

---

## Licença

Este projeto ainda não possui uma licença definida. Em breve será adicionada.
