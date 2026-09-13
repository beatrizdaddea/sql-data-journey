## Função COUNT

É uma função de agregação utilizada para contar registros em uma consulta SQL.

### O que essa função faz:

- Conta todas as linhas com `COUNT(*)`
- Conta somente os valores que não são `NULL` em uma coluna com `COUNT(coluna)`
- Conta valores distintos com `COUNT(DISTINCT coluna)`
- Pode ser combinada com `WHERE` para contar apenas os registros que atendem a uma condição

## Sintaxe:

Para contar todas as linhas de uma tabela:

```sql
SELECT COUNT(*) AS total_clientes
FROM clientes;
```

Para contar somente os valores que não são `NULL` em uma coluna:

```sql
SELECT COUNT(email) AS clientes_com_email
FROM clientes;
```

Para contar valores distintos:

```sql
SELECT COUNT(DISTINCT cidade) AS total_cidades
FROM clientes;
```

Também é possível aplicar uma condição antes da contagem:

```sql
SELECT COUNT(*) AS clientes_ativos
FROM clientes
WHERE ativo = 1;
```

### LIMITAÇÕES DO COUNT E DO DISTINCT

- `COUNT` conta registros, mas não soma os valores de uma coluna. Para somá-los, utilize `SUM()`
- Quando usado sem `GROUP BY`, o `COUNT` transforma o resultado em uma única linha e não mantém os registros individuais
- `COUNT(coluna)` não informa quantas linhas existem na tabela, pois ignora as linhas em que essa coluna contém `NULL`
- Em consultas com `JOIN`, uma linha pode aparecer várias vezes e aumentar a contagem. Verifique a relação entre as tabelas ou utilize `COUNT(DISTINCT coluna)` quando quiser contar entidades únicas
- Em um `LEFT JOIN`, `COUNT(*)` também conta a linha preservada mesmo quando não existe correspondência na tabela da direita. Para contar apenas as correspondências, use uma coluna não nula dessa tabela:

```sql
SELECT
    clientes.id,
    COUNT(pedidos.id) AS total_pedidos
FROM clientes
LEFT JOIN pedidos
    ON pedidos.cliente_id = clientes.id
GROUP BY clientes.id;
```

- `COUNT(DISTINCT coluna)` elimina valores repetidos antes da contagem, mas continua ignorando `NULL`
- A forma de contar combinações distintas de várias colunas varia entre os bancos de dados. Uma alternativa mais compatível é utilizar uma subconsulta:

```sql
SELECT COUNT(*) AS total_localidades
FROM (
    SELECT DISTINCT cidade, estado
    FROM clientes
) AS localidades;
```

- O resultado de `DISTINCT` pode depender das regras de comparação do banco, como diferenciação entre letras maiúsculas e minúsculas
- `COUNT(*)` e `COUNT(DISTINCT ...)` podem ser lentos em tabelas muito grandes, principalmente quando filtros e índices adequados não estão disponíveis

### DICAS

- `COUNT(*)` conta todas as linhas, mesmo quando existem colunas com valor `NULL`
- `COUNT(coluna)` ignora os valores `NULL` da coluna informada
- `COUNT(DISTINCT coluna)` ignora valores repetidos e também não conta `NULL`
- `AS` pode ser utilizado para dar um nome mais claro ao resultado da contagem
- `COUNT` pode ser combinado com `GROUP BY` para contar registros por categoria
- Por questões de legibilidade, os comandos SQL são escritos em MAIÚSCULO

---

# English Version

## COUNT Function

It is an aggregate function used to count records in an SQL query.

### What this function does:

- Counts all rows with `COUNT(*)`
- Counts only non-`NULL` values in a column with `COUNT(column)`
- Counts distinct values with `COUNT(DISTINCT column)`
- Can be combined with `WHERE` to count only records that meet a condition

## Syntax:

To count all rows in a table:

```sql
SELECT COUNT(*) AS total_customers
FROM customers;
```

To count only non-`NULL` values in a column:

```sql
SELECT COUNT(email) AS customers_with_email
FROM customers;
```

To count distinct values:

```sql
SELECT COUNT(DISTINCT city) AS total_cities
FROM customers;
```

It is also possible to apply a condition before counting:

```sql
SELECT COUNT(*) AS active_customers
FROM customers
WHERE active = 1;
```

### COUNT AND DISTINCT LIMITATIONS

- `COUNT` counts records but does not add the values in a column. Use `SUM()` to add them
- When used without `GROUP BY`, `COUNT` turns the result into a single row and does not preserve the individual records
- `COUNT(column)` does not show the total number of rows in the table because it ignores rows in which that column contains `NULL`
- In queries with a `JOIN`, a row may appear multiple times and increase the count. Check the relationship between the tables or use `COUNT(DISTINCT column)` when you need to count unique entities
- In a `LEFT JOIN`, `COUNT(*)` also counts the preserved row when there is no match in the right table. To count only matches, use a non-nullable column from that table:

```sql
SELECT
    customers.id,
    COUNT(orders.id) AS total_orders
FROM customers
LEFT JOIN orders
    ON orders.customer_id = customers.id
GROUP BY customers.id;
```

- `COUNT(DISTINCT column)` removes duplicate values before counting but still ignores `NULL`
- The syntax for counting distinct combinations of multiple columns varies across database systems. A more portable alternative is to use a subquery:

```sql
SELECT COUNT(*) AS total_locations
FROM (
    SELECT DISTINCT city, state
    FROM customers
) AS locations;
```

- The result of `DISTINCT` can depend on the database comparison rules, such as whether uppercase and lowercase letters are treated as different
- `COUNT(*)` and `COUNT(DISTINCT ...)` can be slow on very large tables, especially when suitable filters and indexes are not available

### TIPS

- `COUNT(*)` counts every row, even when some columns contain `NULL`
- `COUNT(column)` ignores `NULL` values in the specified column
- `COUNT(DISTINCT column)` ignores duplicate values and does not count `NULL`
- `AS` can be used to give the count result a clearer name
- `COUNT` can be combined with `GROUP BY` to count records by category
- For readability purposes, SQL commands are written in UPPERCASE
