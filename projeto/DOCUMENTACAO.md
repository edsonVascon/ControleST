# Sistema Controle ST
## Documentação técnica do projeto

**Versão da documentação:** 1.0  
**Status:** Fase inicial — modelagem do banco de dados  
**Projeto:** Frente de Caixa (PDV)

---

## 1. Objetivo

Desenvolver um sistema de frente de caixa para gerenciamento de produtos, clientes, pedidos, vendas, pagamentos, estoque e movimentações de caixa.

O sistema será desenvolvido gradualmente, com separação entre interface, regras de negócio e acesso aos dados.

## 2. Tecnologias definidas

| Tecnologia | Finalidade |
|---|---|
| Lazarus 4.x | Ambiente de desenvolvimento |
| Free Pascal | Linguagem de programação |
| Firebird 3.0 | Sistema gerenciador de banco de dados |
| ZeosLib | Biblioteca de acesso ao banco |
| Windows | Ambiente de desenvolvimento no trabalho |
| Zorin OS Linux | Ambiente de desenvolvimento em casa |

**Premissa:** manter o código-fonte multiplataforma, evitando dependências desnecessárias de um sistema operacional específico.

## 3. Escopo inicial

O sistema deverá contemplar:

- Cadastro de produtos, categorias e fornecedores.
- Cadastro de clientes e usuários.
- Cadastro de formas de pagamento.
- Registro de pedidos e respectivos itens.
- Registro de vendas e respectivos itens.
- Registro de pagamentos.
- Abertura e fechamento de caixa.
- Movimentações financeiras de caixa.
- Movimentações de estoque.

Impressora fiscal ou térmica, gaveta de dinheiro e balança não fazem parte da primeira etapa.

## 4. Banco de dados

O banco foi modelado inicialmente com 14 tabelas:

### Cadastros
1. CATEGORIAS
2. FORNECEDORES
3. CLIENTES
4. USUARIOS
5. FORMAS_PAGAMENTO
6. PRODUTOS

### Pedidos e vendas
7. PEDIDOS
8. PEDIDO_ITENS
9. VENDAS
10. VENDA_ITENS
11. PAGAMENTOS

### Controle operacional
12. CAIXAS
13. MOVIMENTOS_CAIXA
14. MOVIMENTOS_ESTOQUE

O script inicial contém chaves primárias, chaves estrangeiras, restrições de unicidade, sequences e triggers para geração automática dos identificadores.

O script SQL original deve ser preservado como referência da estrutura efetivamente criada.

## 5. Regras e relacionamentos identificados

- Cada produto pode estar associado a uma categoria e a um fornecedor.
- Cada pedido possui um usuário responsável e pode estar associado a um cliente.
- Cada pedido possui seus itens, vinculados aos produtos.
- Cada venda possui um usuário responsável e pode estar associada a um cliente.
- Cada venda possui seus itens e pode receber registros de pagamento.
- Cada pagamento está associado a uma forma de pagamento.
- Cada caixa está associado a um usuário.
- Os movimentos de caixa estão vinculados a um caixa e a um usuário.
- Os movimentos de estoque estão vinculados a um produto e a um usuário, podendo referenciar uma venda.

## 6. Decisões técnicas pendentes

Antes de avançar para a implementação completa, deverão ser definidos:

1. Como relacionar pedidos com vendas quando um pedido for convertido em venda.
2. Como vincular pagamentos ao caixa em que foram recebidos.
3. Como tratar cancelamentos, devoluções e estornos.
4. Como garantir a consistência das movimentações de estoque.
5. Como controlar permissões e autenticação dos usuários.
6. Como realizar backups e transportar dados entre os ambientes, caso necessário.
7. Como padronizar os status de pedidos, vendas e caixas.

Esses pontos ainda não devem ser considerados implementados.

## 7. Organização prevista do projeto

A estrutura definitiva de diretórios e units será registrada quando for definida durante a implementação.

A arquitetura deverá separar:

- Interface gráfica.
- Regras de negócio.
- Acesso ao banco de dados.
- Configurações e inicialização.
- Scripts SQL e documentação.

## 8. Histórico do desenvolvimento

### Etapa 1 — Definição tecnológica
**Status:** Definida.

- Lazarus 4.x.
- Free Pascal.
- Firebird 3.0.
- ZeosLib.
- Desenvolvimento em Windows e Zorin OS Linux.

### Etapa 2 — Modelagem inicial do banco
**Status:** Script apresentado e estrutura documentada.

- 14 tabelas.
- Chaves primárias e estrangeiras.
- Restrições de unicidade.
- Sequences e triggers para geração de IDs.

### Próxima etapa
Revisar a modelagem do banco, validar as regras operacionais e definir a arquitetura de conexão antes de iniciar as telas do sistema.

---

**Regra de manutenção:** toda alteração relevante no banco, nas regras de negócio ou na arquitetura deverá ser registrada nesta documentação, com data, descrição e motivo da decisão.

