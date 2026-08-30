-- =============================================================================
-- REVISÃO DE EXERCÍCIOS: CLÁUSULA WHERE
-- WHERE CLAUSE EXERCISES REVIEW
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 01. Lista de transações com apenas 1 ponto
-- List of transactions with only 1 point
-- -----------------------------------------------------------------------------

SELECT * FROM transacoes;

SELECT *
FROM transacoes
WHERE QtdePontos = 1;


-- -----------------------------------------------------------------------------
-- 02. Lista de pedidos realizados no fim de semana
-- List of orders placed on the weekend
-- Dica: Em SQLite usa strftime('%w', ...), no Postgres usa EXTRACT(DOW FROM ...)
-- -----------------------------------------------------------------------------
SELECT IdTransacao,
       DtCriacao,
       strftime('%w', datetime(substr(DtCriacao,1,19))) AS diaSemana

FROM transacoes

WHERE strftime('%w', datetime(substr(DtCriacao,1,19))) IN ('6','0')


-- -----------------------------------------------------------------------------
-- 03. Lista de clientes com 0 (zero) pontos
-- List of clients with 0 (zero) points
-- -----------------------------------------------------------------------------
SELECT IdCliente,
       QtdePontos

FROM clientes

WHERE QtdePontos = 0


-- -----------------------------------------------------------------------------
-- 04. Lista de clientes com 100 a 200 pontos (inclusive ambos)
-- List of clients with 100 to 200 points (inclusive)
-- -----------------------------------------------------------------------------
SELECT IdCliente,
       QtdePontos

FROM clientes

-- WHERE QtdePontos BETWEEN 100 AND 200
WHERE QtdePontos >= 100
AND QtdePontos <= 200


-- -----------------------------------------------------------------------------
-- 05. Lista de produtos com nome que começa com "Venda de"
-- List of products whose name starts with "Venda de"
-- -----------------------------------------------------------------------------
SELECT *
FROM products
WHERE product_name LIKE 'Venda de%';


-- -----------------------------------------------------------------------------
-- 06. Lista de produtos com nome que termina com "Lover"
-- List of products whose name ends with "Lover"
-- -----------------------------------------------------------------------------
SELECT *

FROM produtos

WHERE DescProduto LIKE 'Venda de%'


-- -----------------------------------------------------------------------------
-- 07. Lista de produtos que são "chapéu"
-- List of products that are "chapéu" (hat)
-- -----------------------------------------------------------------------------
SELECT *

FROM produtos

WHERE DescProduto LIKE '%Chapéu%'


-- -----------------------------------------------------------------------------
-- 08. Lista de transações com o produto "Resgatar Ponei"
-- List of transactions containing the product "Resgatar Ponei"
-- -----------------------------------------------------------------------------
SELECT *

FROM transacao_produto

where IdProduto = 15


-- -----------------------------------------------------------------------------
-- 09. Listar todas as transações adicionando uma coluna nova sinalizando 
--     "baixo", "médio" e "alto" para o valor dos pontos (<10; <500; >=500)
-- List all transactions adding a new column flagging "low", "medium", and "high"
-- -----------------------------------------------------------------------------
SELECT
       IdTransacao,
       QtdePontos,

       CASE
            WHEN QtdePontos < 10 THEN 'Baixo'
            WHEN QtdePontos < 500 THEN 'Médio'
            ELSE 'Alto'
       END AS FlQtdePontos

FROM transacoes

ORDER BY QtdePontos desc