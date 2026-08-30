## Cláusula WHERE

* É usada para filtrar os dados retornados pela consulta de acordo com uma condição

* Permite retornar apenas os registros que atendem aos critérios definidos

* Pode ser utilizada com operadores de comparação como `=`, `>`, `<`, `>=`, `<=` e `<>`

* Também pode ser combinada com operadores como `AND`, `OR` e `NOT`

* Pode utilizar o operador `LIKE` para buscar valores que correspondam a um padrão

  * `%` representa zero ou vários caracteres
  * `_` representa apenas um caractere

## Sintaxe

```sql
SELECT nome, idade
FROM clientes
WHERE idade >= 18;
```

### Uso do LIKE

```sql
SELECT nome
FROM clientes
WHERE nome LIKE 'Ana%';
```

Nesse caso, serão retornados os nomes que começam com `Ana`.

```sql
SELECT nome
FROM clientes
WHERE nome LIKE '%Silva';
```

Nesse caso, serão retornados os nomes que terminam com `Silva`.

```sql
SELECT nome
FROM clientes
WHERE nome LIKE '%Maria%';
```

Nesse caso, serão retornados os nomes que possuem `Maria` em qualquer posição.

```sql
SELECT nome
FROM clientes
WHERE nome LIKE 'A_a';
```

Nesse caso, `_` representa exatamente um caractere, podendo encontrar valores como `Ana` ou `Ala`.

---

# English Version

## WHERE Clause

* It is used to filter the data returned by the query according to a condition

* It allows you to return only the records that meet the defined criteria

* It can be used with comparison operators such as `=`, `>`, `<`, `>=`, `<=` and `<>`

* It can also be combined with operators such as `AND`, `OR` and `NOT`

* It can use the `LIKE` operator to search for values that match a pattern

  * `%` represents zero or multiple characters
  * `_` represents exactly one character

## Syntax

```sql
SELECT name, age
FROM customers
WHERE age >= 18;
```

### Using LIKE

```sql
SELECT name
FROM customers
WHERE name LIKE 'Ana%';
```

In this case, names that start with `Ana` will be returned.

```sql
SELECT name
FROM customers
WHERE name LIKE '%Silva';
```

In this case, names that end with `Silva` will be returned.

```sql
SELECT name
FROM customers
WHERE name LIKE '%Maria%';
```

In this case, names that contain `Maria` anywhere in the text will be returned.

```sql
SELECT name
FROM customers
WHERE name LIKE 'A_a';
```

In this case, `_` represents exactly one character and can match values such as `Ana` or `Ala`.
