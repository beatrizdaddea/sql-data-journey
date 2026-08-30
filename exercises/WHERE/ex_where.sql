
-- Selecione todos os cliente com email cadastardo;
-- Select all clients with a registered email
SELECT * FROM clientes;
SELECT * FROM clientes WHERE flEmail <> 0;


-- Selecione todas as transações de 50 pontos (exato)
-- Select all transactions with exactly 50 points
SELECT * FROM transacoes;
SELECT * FROM transacoes WHERE QtdePontos == 50;


-- Selecione todos os clientes com mais de 500 pontos
-- Select all clients with more than 500 points
SELECT * FROM clientes;
SELECT * FROM clientes WHERE qtdePontos >= 500;

-- Selecione produtos que contem "churn" no nome
-- Select products containing "churn" in the name

SELECT * FROM produtos;
SELECT * FROM produtos WHERE DescNomeProduto LIKE '%Churn_%';

SELECT * FROM produtos WHERE DescNomeProduto IN ('Churn_10pp', 'Churn_2pp', 'Churn_5pp');
