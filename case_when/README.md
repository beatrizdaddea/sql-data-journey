## Expressão CASE WHEN

É utilizada para criar condições dentro de uma consulta SQL e retornar valores diferentes para cada situação.

### O que essa expressão faz:

- Verifica uma ou mais condições em sequência
- Retorna um valor quando a primeira condição verdadeira é encontrada
- Permite definir um resultado alternativo com `ELSE`
- Pode criar classificações e novas colunas no resultado da consulta

## Sintaxe:

```sql
SELECT
    nome,
    idade,
    CASE
        WHEN idade >= 18 THEN 'Maior de idade'
        ELSE 'Menor de idade'
    END AS faixa_etaria
FROM clientes;
```

Também é possível verificar várias condições:

```sql
SELECT
    nome,
    pontos,
    CASE
        WHEN pontos >= 1000 THEN 'Ouro'
        WHEN pontos >= 500 THEN 'Prata'
        WHEN pontos >= 100 THEN 'Bronze'
        ELSE 'Sem categoria'
    END AS categoria
FROM clientes;
```

### DICAS

- As condições são verificadas de cima para baixo
- O resultado da primeira condição verdadeira é utilizado e as demais não são verificadas
- `ELSE` é opcional; quando ele não é informado e nenhuma condição é verdadeira, o resultado será `NULL`
- Toda expressão `CASE` deve ser encerrada com `END`
- `AS` pode ser utilizado para dar um nome à coluna criada
- Por questões de legibilidade, os comandos SQL são escritos em MAIÚSCULO

---

# English Version

## CASE WHEN Expression

It is used to create conditions inside an SQL query and return different values for each situation.

### What this expression does:

- Checks one or more conditions in sequence
- Returns a value when the first true condition is found
- Allows you to define an alternative result with `ELSE`
- Can create classifications and new columns in the query result

## Syntax:

```sql
SELECT
    name,
    age,
    CASE
        WHEN age >= 18 THEN 'Adult'
        ELSE 'Minor'
    END AS age_group
FROM customers;
```

It is also possible to check multiple conditions:

```sql
SELECT
    name,
    points,
    CASE
        WHEN points >= 1000 THEN 'Gold'
        WHEN points >= 500 THEN 'Silver'
        WHEN points >= 100 THEN 'Bronze'
        ELSE 'No category'
    END AS category
FROM customers;
```

### TIPS

- Conditions are checked from top to bottom
- The result of the first true condition is used, and the remaining conditions are not checked
- `ELSE` is optional; when it is omitted and no condition is true, the result will be `NULL`
- Every `CASE` expression must end with `END`
- `AS` can be used to name the newly created column
- For readability purposes, SQL commands are written in UPPERCASE
