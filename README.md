# ☕ Cafeteria BomGosto

Este repositório contém a implementação de uma atividade prática de SQL proposta pela +praTI, com o objetivo de exercitar conceitos de modelagem de dados, criação de tabelas, chaves primárias e estrangeiras, e relacionamentos no PostgreSQL.

---

## Descrição do Projeto

A cafeteria controla suas vendas por meio de **comandas**.
Cada comanda possui:

* Um código único;
* Data;
* Número da mesa;
* Nome do cliente.

Cada **item da comanda** faz referência a um café listado no **cardápio**, que contém:

* Nome único do café;
* Descrição;
* Preço unitário.
  
---

## 🏗️ Estrutura do Banco de Dados

O banco de dados é composto por três tabelas principais:

| Tabela           | Descrição                                                        |
| ---------------- | ---------------------------------------------------------------- |
| **Comanda**      | Registra as vendas realizadas (código, data, mesa, cliente)      |
| **Cardapio**     | Lista dos cafés disponíveis (nome, descrição, preço)             |
| **Item_Comanda** | Relação entre comanda e itens vendidos (quantidade, preço total) |

---

## Exercícios feitos

1) Faça uma listagem do cardápio ordenada por nome;
2) Apresente todas as comandas (código, data, mesa e nome do cliente) e os itens da comanda (código comanda, nome do café, descricão, quantidade, preço unitário e preço total do café) destas ordenados data e código da comanda e, também o nome do café;
3) Liste todas as comandas (código, data, mesa e nome do cliente) mais uma coluna com o valor total da comanda. Ordene por data esta listagem;
4) Faça a mesma listagem das comandas da questão anterior (6), mas traga apenas as comandas que possuem mais do que um tipo de café na comanda;
5) Qual o total de faturamento por data? ordene por data esta consulta.

---

## Passo a Passo para Execução

### Pré-requisitos

* **PostgreSQL** instalado.

---

### 1. Criar o banco de dados

Abra o seu client SQL e execute o comando:

```sql
CREATE DATABASE bomgosto;
```

Depois de criado, **conecte-se ao banco `bomgosto`**.

---

### 2. Executar o script principal

1. Abra o arquivo `bomgosto.sql` no seu editor SQL.
2. Selecione **somente o trecho de criação das tabelas** e execute.
3. Em seguida, selecione e execute os **inserts de exemplo**.
4. Por fim, selecione e execute as **consultas (SELECT)** numeradas de 1 a 5.

- Recomenda-se executar cada parte **em blocos separados**, garantindo que as tabelas sejam criadas antes das inserções e consultas.


