# Sistema Controle ST — Dicionário de Dados

**Projeto:** Sistema Controle ST — Frente de Caixa (PDV)  
**Banco de dados:** Firebird 3.0  
**Versão do documento:** 1.0  
**Status:** Documentação da estrutura inicial do banco de dados

---

## 1. Objetivo

Este documento descreve a estrutura do banco de dados do Sistema Controle ST, incluindo tabelas, campos, tipos de dados, chaves primárias, chaves estrangeiras, restrições de unicidade e regras identificadas no script SQL.

O objetivo é servir como referência durante o desenvolvimento, manutenção e evolução do sistema.

## 2. Convenções utilizadas

- **PK (Primary Key):** chave primária que identifica unicamente um registro.
- **FK (Foreign Key):** chave estrangeira que estabelece um relacionamento entre tabelas.
- **UK (Unique Key):** restrição que impede valores duplicados.
- **NOT NULL:** campo obrigatório no banco de dados.
- **DEFAULT:** valor utilizado quando a inserção não informa outro valor.
- **SEQUENCE/GENERATOR:** mecanismo de geração de identificadores.
- **TRIGGER:** rotina executada automaticamente pelo banco em determinado evento.

### Observação sobre os campos

Quando um campo não possui `NOT NULL` no script, ele permite `NULL`, mesmo que tenha um valor padrão. Os valores padrão descritos neste documento correspondem aos definidos no script SQL original.

---

# 3. Tabelas de cadastro

## 3.1. CATEGORIAS

**Finalidade:** armazenar as categorias utilizadas para classificar os produtos.

| Campo | Tipo | Obrigatório | Regra/Descrição |
|---|---|---|---|
| ID_CATEGORIA | INTEGER | Sim | PK; identificador da categoria. |
| DESCRICAO | VARCHAR(100) | Sim | Descrição da categoria. |
| ATIVO | BOOLEAN | Não | Indica se a categoria está ativa. Padrão TRUE. |

**Chave primária:** ID_CATEGORIA.

**Geração de ID:** GEN_CATEGORIAS_ID, por meio da trigger TRG_CATEGORIAS_BI.

**Relacionamentos:** pode estar relacionada a vários registros da tabela PRODUTOS.

---

## 3.2. FORNECEDORES

**Finalidade:** armazenar os fornecedores dos produtos comercializados.

| Campo | Tipo | Obrigatório | Regra/Descrição |
|---|---|---|---|
| ID_FORNECEDOR | INTEGER | Sim | PK; identificador do fornecedor. |
| NOME | VARCHAR(150) | Sim | Nome ou razão social. |
| CNPJ_CPF | VARCHAR(18) | Não | CPF ou CNPJ do fornecedor. |
| TELEFONE | VARCHAR(20) | Não | Telefone de contato. |
| EMAIL | VARCHAR(100) | Não | Endereço de e-mail. |
| ATIVO | BOOLEAN | Não | Indica se o fornecedor está ativo. Padrão TRUE. |

**Chave primária:** ID_FORNECEDOR.

**Geração de ID:** GEN_FORNECEDORES_ID, por meio da trigger TRG_FORNECEDORES_BI.

**Relacionamentos:** pode estar relacionado a vários produtos.

---

## 3.3. CLIENTES

**Finalidade:** armazenar os clientes cadastrados no sistema.

| Campo | Tipo | Obrigatório | Regra/Descrição |
|---|---|---|---|
| ID_CLIENTE | INTEGER | Sim | PK; identificador do cliente. |
| NOME | VARCHAR(150) | Sim | Nome ou razão social. |
| CPF_CNPJ | VARCHAR(18) | Não | CPF ou CNPJ do cliente. |
| TELEFONE | VARCHAR(20) | Não | Telefone de contato. |
| EMAIL | VARCHAR(100) | Não | Endereço de e-mail. |
| ATIVO | BOOLEAN | Não | Indica se o cliente está ativo. Padrão TRUE. |

**Chave primária:** ID_CLIENTE.

**Geração de ID:** GEN_CLIENTES_ID, por meio da trigger TRG_CLIENTES_BI.

**Relacionamentos:**
- PEDIDOS.ID_CLIENTE.
- VENDAS.ID_CLIENTE.

O relacionamento com pedidos e vendas é opcional, pois esses campos permitem NULL.

---

## 3.4. USUARIOS

**Finalidade:** armazenar os usuários que operam o sistema.

| Campo | Tipo | Obrigatório | Regra/Descrição |
|---|---|---|---|
| ID_USUARIO | INTEGER | Sim | PK; identificador do usuário. |
| NOME | VARCHAR(100) | Sim | Nome do usuário. |
| LOGIN | VARCHAR(50) | Sim | Login de acesso; valor único. |
| SENHA_HASH | VARCHAR(255) | Sim | Armazena o hash da senha. |
| PERFIL | VARCHAR(30) | Não | Perfil ou nível de acesso. |
| ATIVO | BOOLEAN | Não | Indica se o usuário está ativo. Padrão TRUE. |

**Chave primária:** ID_USUARIO.

**Restrição UNIQUE:** LOGIN.

**Geração de ID:** GEN_USUARIOS_ID, por meio da trigger TRG_USUARIOS_BI.

**Relacionamentos:**
- PEDIDOS.ID_USUARIO.
- VENDAS.ID_USUARIO.
- CAIXAS.ID_USUARIO.
- MOVIMENTOS_CAIXA.ID_USUARIO.
- MOVIMENTOS_ESTOQUE.ID_USUARIO.

**Observação de segurança:** a aplicação deverá armazenar somente hashes de senha produzidos por um algoritmo apropriado para senhas, com os parâmetros e o salt necessários. Nunca armazenar a senha em texto puro.

---

## 3.5. FORMAS_PAGAMENTO

**Finalidade:** cadastrar as formas de pagamento disponíveis.

| Campo | Tipo | Obrigatório | Regra/Descrição |
|---|---|---|---|
| ID_FORMA | INTEGER | Sim | PK; identificador da forma de pagamento. |
| DESCRICAO | VARCHAR(50) | Sim | Descrição da forma de pagamento. |
| ATIVO | BOOLEAN | Não | Indica se a forma está ativa. Padrão TRUE. |

**Chave primária:** ID_FORMA.

**Geração de ID:** GEN_FORMAS_PAGAMENTO_ID, por meio da trigger TRG_FORMAS_PAGAMENTO_BI.

**Relacionamentos:** pode estar relacionada a vários registros de PAGAMENTOS.

---

## 3.6. PRODUTOS

**Finalidade:** armazenar os produtos vendidos pelo sistema, seus preços e informações de estoque.

| Campo | Tipo | Obrigatório | Regra/Descrição |
|---|---|---|---|
| ID_PRODUTO | INTEGER | Sim | PK; identificador do produto. |
| CODIGO_BARRAS | VARCHAR(50) | Não | Código de barras do produto. |
| DESCRICAO | VARCHAR(200) | Sim | Nome ou descrição do produto. |
| ID_CATEGORIA | INTEGER | Não | FK para CATEGORIAS.ID_CATEGORIA. |
| ID_FORNECEDOR | INTEGER | Não | FK para FORNECEDORES.ID_FORNECEDOR. |
| PRECO_CUSTO | DECIMAL(15,2) | Não | Custo de aquisição. Padrão 0. |
| PRECO_VENDA | DECIMAL(15,2) | Não | Preço de venda. Padrão 0. |
| ESTOQUE_ATUAL | DECIMAL(15,3) | Não | Quantidade atual em estoque. Padrão 0. |
| ESTOQUE_MINIMO | DECIMAL(15,3) | Não | Quantidade mínima desejada. Padrão 0. |
| ATIVO | BOOLEAN | Não | Indica se o produto está ativo. Padrão TRUE. |

**Chave primária:** ID_PRODUTO.

**Chaves estrangeiras:**
- FK_PRODUTO_CATEGORIA → CATEGORIAS.ID_CATEGORIA.
- FK_PRODUTO_FORNECEDOR → FORNECEDORES.ID_FORNECEDOR.

**Geração de ID:** GEN_PRODUTOS_ID, por meio da trigger TRG_PRODUTOS_BI.

**Relacionamentos:** PEDIDO_ITENS, VENDA_ITENS e MOVIMENTOS_ESTOQUE referenciam produtos.

**Observação:** CODIGO_BARRAS não possui restrição UNIQUE no script atual. Portanto, o banco não impede códigos de barras repetidos.

---

# 4. Tabelas de pedidos

## 4.1. PEDIDOS

**Finalidade:** registrar os pedidos realizados no sistema.

| Campo | Tipo | Obrigatório | Regra/Descrição |
|---|---|---|---|
| ID_PEDIDO | INTEGER | Sim | PK; identificador do pedido. |
| ID_CLIENTE | INTEGER | Não | FK para CLIENTES.ID_CLIENTE. |
| ID_USUARIO | INTEGER | Sim | FK para USUARIOS.ID_USUARIO. |
| DATA_PEDIDO | TIMESTAMP | Não | Data e hora do pedido. Padrão CURRENT_TIMESTAMP. |
| TOTAL | DECIMAL(15,2) | Não | Valor total do pedido. Padrão 0. |
| STATUS | VARCHAR(30) | Não | Situação atual do pedido. |

**Chave primária:** ID_PEDIDO.

**Chaves estrangeiras:**
- FK_PEDIDO_CLIENTE → CLIENTES.ID_CLIENTE.
- FK_PEDIDO_USUARIO → USUARIOS.ID_USUARIO.

**Geração de ID:** GEN_PEDIDOS_ID, por meio da trigger TRG_PEDIDOS_BI.

**Relacionamentos:** um pedido pode possuir vários itens em PEDIDO_ITENS.

**Observação:** o script não define quais valores podem ser usados em STATUS.

---

## 4.2. PEDIDO_ITENS

**Finalidade:** registrar os produtos e as quantidades pertencentes a cada pedido.

| Campo | Tipo | Obrigatório | Regra/Descrição |
|---|---|---|---|
| ID_ITEM_PEDIDO | INTEGER | Sim | PK; identificador do item. |
| ID_PEDIDO | INTEGER | Sim | FK para PEDIDOS.ID_PEDIDO. |
| ID_PRODUTO | INTEGER | Sim | FK para PRODUTOS.ID_PRODUTO. |
| QUANTIDADE | DECIMAL(15,3) | Sim | Quantidade solicitada. |
| PRECO_UNITARIO | DECIMAL(15,2) | Sim | Preço unitário registrado no pedido. |
| DESCONTO | DECIMAL(15,2) | Não | Desconto aplicado ao item. Padrão 0. |
| TOTAL_ITEM | DECIMAL(15,2) | Sim | Valor total do item. |

**Chave primária:** ID_ITEM_PEDIDO.

**Chaves estrangeiras:**
- FK_ITEM_PEDIDO → PEDIDOS.ID_PEDIDO.
- FK_ITEM_PRODUTO_PED → PRODUTOS.ID_PRODUTO.

**Restrição UNIQUE:** UNQ_PEDIDO_PRODUTO (ID_PEDIDO, ID_PRODUTO).

**Geração de ID:** GEN_PEDIDO_ITENS_ID, por meio da trigger TRG_PEDIDO_ITENS_BI.

**Regra:** o mesmo produto não pode aparecer em duas linhas do mesmo pedido. Se ele for adicionado novamente, a aplicação deverá atualizar a quantidade da linha existente ou tratar a restrição.

---

# 5. Tabelas de vendas

## 5.1. VENDAS

**Finalidade:** registrar as vendas efetivadas ou em processamento no sistema.

| Campo | Tipo | Obrigatório | Regra/Descrição |
|---|---|---|---|
| ID_VENDA | INTEGER | Sim | PK; identificador da venda. |
| ID_CLIENTE | INTEGER | Não | FK para CLIENTES.ID_CLIENTE. |
| ID_USUARIO | INTEGER | Sim | FK para USUARIOS.ID_USUARIO. |
| DATA_VENDA | TIMESTAMP | Não | Data e hora da venda. Padrão CURRENT_TIMESTAMP. |
| SUBTOTAL | DECIMAL(15,2) | Não | Soma dos itens antes dos descontos gerais. Padrão 0. |
| DESCONTO | DECIMAL(15,2) | Não | Desconto geral da venda. Padrão 0. |
| TOTAL | DECIMAL(15,2) | Não | Valor final da venda. Padrão 0. |
| STATUS | VARCHAR(30) | Não | Situação atual da venda. |

**Chave primária:** ID_VENDA.

**Chaves estrangeiras:**
- FK_VENDA_CLIENTE → CLIENTES.ID_CLIENTE.
- FK_VENDA_USUARIO → USUARIOS.ID_USUARIO.

**Geração de ID:** GEN_VENDAS_ID, por meio da trigger TRG_VENDAS_BI.

**Relacionamentos:** VENDA_ITENS, PAGAMENTOS e MOVIMENTOS_ESTOQUE podem referenciar uma venda.

**Observação:** o script não estabelece relacionamento direto entre PEDIDOS e VENDAS.

---

## 5.2. VENDA_ITENS

**Finalidade:** armazenar os produtos e as quantidades de cada venda.

| Campo | Tipo | Obrigatório | Regra/Descrição |
|---|---|---|---|
| ID_ITEM_VENDA | INTEGER | Sim | PK; identificador do item vendido. |
| ID_VENDA | INTEGER | Sim | FK para VENDAS.ID_VENDA. |
| ID_PRODUTO | INTEGER | Sim | FK para PRODUTOS.ID_PRODUTO. |
| QUANTIDADE | DECIMAL(15,3) | Sim | Quantidade vendida. |
| PRECO_UNITARIO | DECIMAL(15,2) | Sim | Preço unitário praticado na venda. |
| DESCONTO | DECIMAL(15,2) | Não | Desconto do item. Padrão 0. |
| TOTAL_ITEM | DECIMAL(15,2) | Sim | Valor total do item. |

**Chave primária:** ID_ITEM_VENDA.

**Chaves estrangeiras:**
- FK_ITEM_VENDA → VENDAS.ID_VENDA.
- FK_ITEM_PRODUTO_VEN → PRODUTOS.ID_PRODUTO.

**Restrição UNIQUE:** UNQ_VENDA_PRODUTO (ID_VENDA, ID_PRODUTO).

**Geração de ID:** GEN_VENDA_ITENS_ID, por meio da trigger TRG_VENDA_ITENS_BI.

**Regra:** o mesmo produto não pode aparecer em duas linhas da mesma venda. A aplicação deverá acumular quantidades ou atualizar o item existente.

---

## 5.3. PAGAMENTOS

**Finalidade:** registrar os pagamentos associados às vendas, incluindo valores recebidos e troco.

| Campo | Tipo | Obrigatório | Regra/Descrição |
|---|---|---|---|
| ID_PAGAMENTO | INTEGER | Sim | PK; identificador do pagamento. |
| ID_VENDA | INTEGER | Sim | FK para VENDAS.ID_VENDA. |
| ID_FORMA | INTEGER | Sim | FK para FORMAS_PAGAMENTO.ID_FORMA. |
| VALOR | DECIMAL(15,2) | Sim | Valor atribuído ao pagamento. |
| VALOR_RECEBIDO | DECIMAL(15,2) | Não | Valor recebido do cliente. |
| TROCO | DECIMAL(15,2) | Não | Valor devolvido ao cliente. |

**Chave primária:** ID_PAGAMENTO.

**Chaves estrangeiras:**
- FK_PAGAMENTO_VENDA → VENDAS.ID_VENDA.
- FK_PAGAMENTO_FORMA → FORMAS_PAGAMENTO.ID_FORMA.

**Geração de ID:** GEN_PAGAMENTOS_ID, por meio da trigger TRG_PAGAMENTOS_BI.

**Relacionamentos:** uma venda pode possuir vários pagamentos, permitindo a utilização de mais de uma forma de pagamento.

**Observação:** o script não vincula diretamente o pagamento à tabela CAIXAS.

---

# 6. Tabelas de controle de caixa

## 6.1. CAIXAS

**Finalidade:** registrar a abertura e o fechamento dos caixas operados pelos usuários.

| Campo | Tipo | Obrigatório | Regra/Descrição |
|---|---|---|---|
| ID_CAIXA | INTEGER | Sim | PK; identificador do caixa. |
| ID_USUARIO | INTEGER | Sim | FK para USUARIOS.ID_USUARIO. |
| DATA_ABERTURA | TIMESTAMP | Não | Data e hora de abertura. Padrão CURRENT_TIMESTAMP. |
| DATA_FECHAMENTO | TIMESTAMP | Não | Data e hora de fechamento. |
| VALOR_INICIAL | DECIMAL(15,2) | Não | Valor inicial do caixa. Padrão 0. |
| VALOR_FINAL | DECIMAL(15,2) | Não | Valor final registrado no fechamento. |
| STATUS | VARCHAR(20) | Não | Situação do caixa. |

**Chave primária:** ID_CAIXA.

**Chave estrangeira:** FK_CAIXA_USUARIO → USUARIOS.ID_USUARIO.

**Geração de ID:** GEN_CAIXAS_ID, por meio da trigger TRG_CAIXAS_BI.

**Relacionamentos:** MOVIMENTOS_CAIXA registra movimentações associadas ao caixa.

**Observação:** o script não contém uma restrição que impeça dois caixas abertos simultaneamente para o mesmo usuário.

---

## 6.2. MOVIMENTOS_CAIXA

**Finalidade:** registrar entradas e saídas financeiras realizadas no caixa, como suprimentos e retiradas.

| Campo | Tipo | Obrigatório | Regra/Descrição |
|---|---|---|---|
| ID_MOVIMENTO | INTEGER | Sim | PK; identificador do movimento. |
| ID_CAIXA | INTEGER | Sim | FK para CAIXAS.ID_CAIXA. |
| ID_USUARIO | INTEGER | Sim | FK para USUARIOS.ID_USUARIO. |
| DATA_MOVIMENTO | TIMESTAMP | Não | Data e hora da movimentação. Padrão CURRENT_TIMESTAMP. |
| TIPO | VARCHAR(20) | Sim | Tipo de movimento, por exemplo, ENTRADA ou SAIDA. |
| VALOR | DECIMAL(15,2) | Sim | Valor financeiro movimentado. |
| DESCRICAO | VARCHAR(200) | Não | Descrição ou justificativa da movimentação. |

**Chave primária:** ID_MOVIMENTO.

**Chaves estrangeiras:**
- FK_MOV_CAIXA → CAIXAS.ID_CAIXA.
- FK_MOV_USUARIO_CAIXA → USUARIOS.ID_USUARIO.

**Geração de ID:** GEN_MOVIMENTOS_CAIXA_ID, por meio da trigger TRG_MOVIMENTOS_CAIXA_BI.

**Observação:** os valores permitidos em TIPO ainda não estão restritos por uma constraint no script.

---

# 7. Tabela de movimentação de estoque

## 7.1. MOVIMENTOS_ESTOQUE

**Finalidade:** registrar o histórico de movimentações de estoque dos produtos.

| Campo | Tipo | Obrigatório | Regra/Descrição |
|---|---|---|---|
| ID_MOVIMENTO | INTEGER | Sim | PK; identificador da movimentação. |
| ID_PRODUTO | INTEGER | Sim | FK para PRODUTOS.ID_PRODUTO. |
| ID_VENDA | INTEGER | Não | FK para VENDAS.ID_VENDA, quando a movimentação estiver associada a uma venda. |
| ID_USUARIO | INTEGER | Sim | FK para USUARIOS.ID_USUARIO. |
| DATA_MOVIMENTO | TIMESTAMP | Não | Data e hora da movimentação. Padrão CURRENT_TIMESTAMP. |
| TIPO | VARCHAR(20) | Sim | Tipo de movimento, como ENTRADA, SAIDA ou AJUSTE. |
| QUANTIDADE | DECIMAL(15,3) | Sim | Quantidade movimentada. |
| OBSERVACAO | VARCHAR(200) | Não | Justificativa ou informação adicional. |

**Chave primária:** ID_MOVIMENTO.

**Chaves estrangeiras:**
- FK_MOV_ESTOQUE_PROD → PRODUTOS.ID_PRODUTO.
- FK_MOV_ESTOQUE_VENDA → VENDAS.ID_VENDA.
- FK_MOV_ESTOQUE_USUARIO → USUARIOS.ID_USUARIO.

**Geração de ID:** GEN_MOVIMENTOS_ESTOQUE_ID, por meio da trigger TRG_MOVIMENTOS_ESTOQUE_BI.

**Observação:** o script não determina como o estoque será atualizado automaticamente. Essa regra deverá ser implementada e documentada na aplicação ou em rotinas específicas do banco.

---

# 8. Resumo dos relacionamentos

| Tabela de origem | Campo FK | Tabela de destino | Campo referenciado |
|---|---|---|---|
| PRODUTOS | ID_CATEGORIA | CATEGORIAS | ID_CATEGORIA |
| PRODUTOS | ID_FORNECEDOR | FORNECEDORES | ID_FORNECEDOR |
| PEDIDOS | ID_CLIENTE | CLIENTES | ID_CLIENTE |
| PEDIDOS | ID_USUARIO | USUARIOS | ID_USUARIO |
| PEDIDO_ITENS | ID_PEDIDO | PEDIDOS | ID_PEDIDO |
| PEDIDO_ITENS | ID_PRODUTO | PRODUTOS | ID_PRODUTO |
| VENDAS | ID_CLIENTE | CLIENTES | ID_CLIENTE |
| VENDAS | ID_USUARIO | USUARIOS | ID_USUARIO |
| VENDA_ITENS | ID_VENDA | VENDAS | ID_VENDA |
| VENDA_ITENS | ID_PRODUTO | PRODUTOS | ID_PRODUTO |
| PAGAMENTOS | ID_VENDA | VENDAS | ID_VENDA |
| PAGAMENTOS | ID_FORMA | FORMAS_PAGAMENTO | ID_FORMA |
| CAIXAS | ID_USUARIO | USUARIOS | ID_USUARIO |
| MOVIMENTOS_CAIXA | ID_CAIXA | CAIXAS | ID_CAIXA |
| MOVIMENTOS_CAIXA | ID_USUARIO | USUARIOS | ID_USUARIO |
| MOVIMENTOS_ESTOQUE | ID_PRODUTO | PRODUTOS | ID_PRODUTO |
| MOVIMENTOS_ESTOQUE | ID_VENDA | VENDAS | ID_VENDA |
| MOVIMENTOS_ESTOQUE | ID_USUARIO | USUARIOS | ID_USUARIO |

---

# 9. Sequences e triggers

O script cria 14 sequences e 14 triggers de inserção, uma dupla para cada tabela.

| Tabela | Sequence | Trigger |
|---|---|---|
| CATEGORIAS | GEN_CATEGORIAS_ID | TRG_CATEGORIAS_BI |
| FORNECEDORES | GEN_FORNECEDORES_ID | TRG_FORNECEDORES_BI |
| CLIENTES | GEN_CLIENTES_ID | TRG_CLIENTES_BI |
| USUARIOS | GEN_USUARIOS_ID | TRG_USUARIOS_BI |
| FORMAS_PAGAMENTO | GEN_FORMAS_PAGAMENTO_ID | TRG_FORMAS_PAGAMENTO_BI |
| PRODUTOS | GEN_PRODUTOS_ID | TRG_PRODUTOS_BI |
| PEDIDOS | GEN_PEDIDOS_ID | TRG_PEDIDOS_BI |
| PEDIDO_ITENS | GEN_PEDIDO_ITENS_ID | TRG_PEDIDO_ITENS_BI |
| VENDAS | GEN_VENDAS_ID | TRG_VENDAS_BI |
| VENDA_ITENS | GEN_VENDA_ITENS_ID | TRG_VENDA_ITENS_BI |
| PAGAMENTOS | GEN_PAGAMENTOS_ID | TRG_PAGAMENTOS_BI |
| CAIXAS | GEN_CAIXAS_ID | TRG_CAIXAS_BI |
| MOVIMENTOS_CAIXA | GEN_MOVIMENTOS_CAIXA_ID | TRG_MOVIMENTOS_CAIXA_BI |
| MOVIMENTOS_ESTOQUE | GEN_MOVIMENTOS_ESTOQUE_ID | TRG_MOVIMENTOS_ESTOQUE_BI |

As triggers estão definidas como `BEFORE INSERT`, na posição 0, e atribuem o próximo valor da sequence quando o ID recebido é NULL.

**Atenção:** como os campos de ID são declarados `NOT NULL`, o funcionamento esperado depende da execução da trigger antes da validação final da inserção, conforme o comportamento do Firebird.

---

# 10. Restrições de unicidade

O script possui as seguintes restrições explícitas de unicidade:

| Restrição | Tabela | Campos |
|---|---|---|
| UNIQUE do LOGIN | USUARIOS | LOGIN |
| UNQ_PEDIDO_PRODUTO | PEDIDO_ITENS | ID_PEDIDO, ID_PRODUTO |
| UNQ_VENDA_PRODUTO | VENDA_ITENS | ID_VENDA, ID_PRODUTO |

Os campos que compõem chaves primárias também são únicos por definição.

Não há restrição UNIQUE explícita para CPF/CNPJ, código de barras ou descrição de produto.

---

# 11. Regras de negócio ainda não definidas no banco

Os seguintes comportamentos não estão implementados diretamente no script inicial e deverão ser definidos durante o desenvolvimento:

1. Conversão de pedidos em vendas e rastreamento dessa conversão.
2. Vínculo entre pagamentos e o caixa em que ocorreram.
3. Cálculo automático dos subtotais, descontos e totais.
4. Atualização do estoque após vendas, cancelamentos e devoluções.
5. Regras para impedir estoque negativo, caso essa seja a política escolhida.
6. Controle de abertura simultânea de caixas.
7. Validação dos valores permitidos em STATUS e TIPO.
8. Cancelamento e estorno de vendas e pagamentos.
9. Registro de auditoria das alterações relevantes.
10. Regras para descontos, troco e pagamentos divididos.

Esses pontos são pendências de especificação, não funcionalidades já implementadas.

---

# 12. Histórico de versões

| Versão | Descrição |
|---|---|
| 1.0 | Documentação inicial baseada no script SQL apresentado para o Firebird 3.0. |

**Regra de manutenção:** quando houver alterações na estrutura do banco, este documento deverá ser atualizado para refletir os campos, relacionamentos, restrições e rotinas efetivamente existentes.

