## Novas COLUNAS em SQL

Durante uma consulta SQL, podemos criar novas colunas a partir de valores que já existem na tabela.

Essas colunas são criadas apenas no resultado da consulta e **não alteram a estrutura original da tabela**.

### O que podemos fazer:

* Criar colunas através de operações matemáticas
* Manipular textos e datas
* Converter valores
* Extrair partes de uma informação
* Criar nomes para as novas colunas utilizando `AS`

## Sintaxe:

```sql
SELECT *
FROM clientes;
```

Podemos utilizar uma coluna existente para realizar cálculos e criar uma nova coluna no resultado:

```sql
SELECT
    IdCliente,
    QtdePontos,
    QtdePontos + 10 AS QtdePontosPlus10,
    QtdePontos * 2 AS QtdePontosDouble
FROM clientes;
```

Nesse exemplo:

* `QtdePontos + 10` adiciona 10 pontos ao valor original
* `QtdePontos * 2` multiplica a quantidade de pontos por 2
* `AS` define um nome para a nova coluna criada

### Manipulando datas

Também podemos criar novas colunas a partir de uma coluna de data:

```sql
SELECT
    IdCliente,
    DtCriacao,

    substr(DtCriacao, 1, 19) AS dtSubString,

    datetime(substr(DtCriacao, 1, 19)) AS dtCriacaoNova,

    strftime(
        '%w',
        datetime(substr(DtCriacao, 1, 19))
    ) AS diaSemana

FROM clientes;
```

### `substr()`

A função `substr()` permite selecionar apenas uma parte de um texto.

```sql
substr(DtCriacao, 1, 19) AS dtSubString
```

Nesse caso:

* Começa na posição `1`
* Retorna os próximos `19` caracteres
* O resultado recebe o nome `dtSubString`

### `datetime()`

A função `datetime()` converte o valor para um formato de data e hora.

```sql
datetime(substr(DtCriacao, 1, 19)) AS dtCriacaoNova
```

Primeiro utilizamos `substr()` para selecionar parte da informação e depois `datetime()` para interpretá-la como uma data e hora.

### `strftime()`

A função `strftime()` permite extrair ou formatar informações de uma data.

```sql
strftime(
    '%w',
    datetime(substr(DtCriacao, 1, 19))
) AS diaSemana
```

Nesse caso, `%w` retorna o **dia da semana** como um número.

* `0` = Domingo
* `1` = Segunda-feira
* `2` = Terça-feira
* `3` = Quarta-feira
* `4` = Quinta-feira
* `5` = Sexta-feira
* `6` = Sábado

### DICAS

* O comando `AS` é utilizado para criar um **alias**, ou seja, um nome temporário para uma coluna
* As novas colunas existem somente no resultado da consulta
* Operações matemáticas podem ser realizadas diretamente dentro do `SELECT`
* Funções como `substr()`, `datetime()` e `strftime()` podem ser utilizadas para manipular dados durante a consulta
* Funções de data podem variar de acordo com o banco de dados utilizado

---

# English Version

## Creating New COLUMNS in SQL

During a SQL query, we can create new columns using values that already exist in the table.

These columns are created only in the query result and **do not modify the original table structure**.

### What we can do:

* Create columns using mathematical operations
* Manipulate text and dates
* Convert values
* Extract parts of information
* Give names to new columns using `AS`

## Syntax:

```sql
SELECT *
FROM customers;
```

We can use an existing column to perform calculations and create a new column in the result:

```sql
SELECT
    CustomerId,
    Points,
    Points + 10 AS PointsPlus10,
    Points * 2 AS PointsDouble
FROM customers;
```

In this example:

* `Points + 10` adds 10 points to the original value
* `Points * 2` multiplies the number of points by 2
* `AS` defines a name for the newly created column

### Manipulating dates

We can also create new columns using an existing date column:

```sql
SELECT
    CustomerId,
    CreationDate,

    substr(CreationDate, 1, 19) AS dateSubstring,

    datetime(substr(CreationDate, 1, 19)) AS newCreationDate,

    strftime(
        '%w',
        datetime(substr(CreationDate, 1, 19))
    ) AS dayOfWeek

FROM customers;
```

### `substr()`

The `substr()` function allows us to select only part of a text value.

```sql
substr(CreationDate, 1, 19) AS dateSubstring
```

In this case:

* It starts at position `1`
* It returns the next `19` characters
* The result is named `dateSubstring`

### `datetime()`

The `datetime()` function converts the value into a date and time format.

```sql
datetime(substr(CreationDate, 1, 19)) AS newCreationDate
```

First, we use `substr()` to select part of the information and then `datetime()` to interpret it as a date and time value.

### `strftime()`

The `strftime()` function allows us to extract or format information from a date.

```sql
strftime(
    '%w',
    datetime(substr(CreationDate, 1, 19))
) AS dayOfWeek
```

In this case, `%w` returns the **day of the week** as a number.

* `0` = Sunday
* `1` = Monday
* `2` = Tuesday
* `3` = Wednesday
* `4` = Thursday
* `5` = Friday
* `6` = Saturday

### TIPS

* The `AS` command is used to create an **alias**, which is a temporary name for a column
* The new columns exist only in the query result
* Mathematical operations can be performed directly inside the `SELECT`
* Functions such as `substr()`, `datetime()` and `strftime()` can be used to manipulate data during a query
* Date functions may vary depending on the database management system being used
