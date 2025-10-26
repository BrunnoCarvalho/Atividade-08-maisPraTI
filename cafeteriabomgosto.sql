CREATE TABLE Comanda (
    id_comanda SERIAL PRIMARY KEY,
    data DATE NOT NULL,
    nr_mesa INT NOT NULL,
    nome_cliente VARCHAR(100) NOT NULL
);

CREATE TABLE Cardapio (
    id_cardapio SERIAL PRIMARY KEY,
    nome_item VARCHAR(100) UNIQUE NOT NULL,
    descricao TEXT,
    preco_unitario DECIMAL(10,2) NOT NULL
);

CREATE TABLE Item_Comanda (
    id_item_comanda SERIAL PRIMARY KEY,
    quantidade INT NOT NULL,
    id_comanda INT NOT NULL,
    id_cardapio INT NOT NULL,
    FOREIGN KEY (id_comanda) REFERENCES Comanda (id_comanda) ON DELETE CASCADE,
    FOREIGN KEY (id_cardapio) REFERENCES Cardapio (id_cardapio) ON DELETE RESTRICT
);

INSERT INTO Cardapio (nome_item, descricao, preco_unitario) VALUES
('Espresso', 'Café espresso tradicional', 6.00),
('Cappuccino', 'Café com leite vaporizado', 8.50),
('Latte', 'Café espresso com leite cremoso', 7.00),
('Mocha', 'Café com chocolate e chantilly', 8.00),
('Duplo', 'Café espresso duplo', 6.50);

INSERT INTO Comanda (data, nr_mesa, nome_cliente) VALUES
('2025-10-19', 1, 'Bruno'),
('2025-10-19', 2, 'Ana'),
('2025-10-20', 3, 'Pedro'),
('2025-10-20', 4, 'Joao');

INSERT INTO Item_Comanda (quantidade, id_comanda, id_cardapio) VALUES
(2, 1, 1), -- 2 Espressos na comanda 1
(1, 1, 2), -- 1 Cappuccino na comanda 1
(3, 2, 3), -- 3 Latte na comanda 2
(1, 3, 1), -- 1 Espresso na comanda 3
(2, 3, 4), -- 2 Mochas na comanda 3
(1, 4, 5), -- 1 Duplo na comanda 4
(1, 4, 1); -- 1 Espresso na comanda 4

-- 1) Listagem do cardápio ordenada por nome
SELECT 
    id_cardapio,
    nome_item,
    descricao,
    preco_unitario
FROM Cardapio
ORDER BY nome_item;

-- 2) Todas as comandas e os itens de cada uma
SELECT 
    c.id_comanda,
    c.data,
    c.nr_mesa,
    c.nome_cliente,
    ca.nome_item AS nome_cafe,
    ca.descricao,
    ic.quantidade,
    ca.preco_unitario,
    (ic.quantidade * ca.preco_unitario) AS preco_total_cafe
FROM Comanda c
JOIN Item_Comanda ic ON c.id_comanda = ic.id_comanda
JOIN Cardapio ca ON ic.id_cardapio = ca.id_cardapio
ORDER BY c.data, c.id_comanda, ca.nome_item;

-- 3) Comandas com o valor total (somando todos os cafés)
SELECT 
    c.id_comanda,
    c.data,
    c.nr_mesa,
    c.nome_cliente,
    SUM(ic.quantidade * ca.preco_unitario) AS valor_total_comanda
FROM Comanda c
JOIN Item_Comanda ic ON c.id_comanda = ic.id_comanda
JOIN Cardapio ca ON ic.id_cardapio = ca.id_cardapio
GROUP BY c.id_comanda, c.data, c.nr_mesa, c.nome_cliente
ORDER BY c.data, c.id_comanda;

-- 4) Comandas com mais de um tipo de café
SELECT 
    c.id_comanda,
    c.data,
    c.nr_mesa,
    c.nome_cliente,
    SUM(ic.quantidade * ca.preco_unitario) AS valor_total_comanda,
    COUNT(DISTINCT ic.id_cardapio) AS tipos_cafe
FROM Comanda c
JOIN Item_Comanda ic ON c.id_comanda = ic.id_comanda
JOIN Cardapio ca ON ic.id_cardapio = ca.id_cardapio
GROUP BY c.id_comanda, c.data, c.nr_mesa, c.nome_cliente
HAVING COUNT(DISTINCT ic.id_cardapio) > 1
ORDER BY c.data, c.id_comanda;

-- 5) Total de faturamento por data
SELECT 
    c.data,
    SUM(ic.quantidade * ca.preco_unitario) AS faturamento_total
FROM Comanda c
JOIN Item_Comanda ic ON c.id_comanda = ic.id_comanda
JOIN Cardapio ca ON ic.id_cardapio = ca.id_cardapio
GROUP BY c.data
ORDER BY c.data;