## Cláusula ORDER BY

É utilizada para ordenar os resultados de uma consulta SQL.

### O que essa cláusula faz:

- Organiza os resultados de acordo com uma ou mais colunas
- Ordena os valores em ordem crescente com `ASC`
- Ordena os valores em ordem decrescente com `DESC`
- Usa a ordem crescente como padrão quando `ASC` ou `DESC` não é informado

## Sintaxe:

```sql
SELECT nome, idade
FROM clientes
ORDER BY nome ASC;
```

```sql
SELECT nome, idade
FROM clientes
ORDER BY idade DESC;
```

Também é possível ordenar por mais de uma coluna:

```sql
SELECT nome, idade
FROM clientes
ORDER BY idade DESC, nome ASC;
```

### DICAS

- `ORDER BY` normalmente é escrito no final da consulta
- Cada coluna pode ter sua própria direção de ordenação
- O uso de `ORDER BY` em subconsultas é limitado e depende do banco de dados
  - Alguns bancos não permitem seu uso em uma subconsulta sem cláusulas como `LIMIT`, `OFFSET` ou `TOP`
  - Mesmo quando permitido, a ordenação do resultado final só é garantida por um `ORDER BY` na consulta principal
  - Quando houver incompatibilidade, reescreva a consulta e aplique o `ORDER BY` apenas na consulta externa
- Por questões de legibilidade, os comandos SQL são escritos em MAIÚSCULO

---

# English Version

## ORDER BY Clause

It is used to sort the results of an SQL query.

### What this clause does:

- Organizes the results according to one or more columns
- Sorts values in ascending order with `ASC`
- Sorts values in descending order with `DESC`
- Uses ascending order by default when neither `ASC` nor `DESC` is specified

## Syntax:

```sql
SELECT name, age
FROM customers
ORDER BY name ASC;
```

```sql
SELECT name, age
FROM customers
ORDER BY age DESC;
```

It is also possible to sort by more than one column:

```sql
SELECT name, age
FROM customers
ORDER BY age DESC, name ASC;
```

### TIPS

- `ORDER BY` is normally written at the end of the query
- Each column can have its own sorting direction
- The use of `ORDER BY` in subqueries is limited and depends on the database system
  - Some database systems do not allow it in a subquery without clauses such as `LIMIT`, `OFFSET`, or `TOP`
  - Even when it is allowed, the final result order is guaranteed only by an `ORDER BY` in the outer query
  - When it is not supported, rewrite the query and apply `ORDER BY` only to the outer query
- For readability purposes, SQL commands are written in UPPERCASE
