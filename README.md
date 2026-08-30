# Estudos de SQL | SQL Studies

[Português](#português) · [English](#english)

Repositório criado para registrar meus estudos, anotações e exercícios de SQL com base no curso gratuito do **Teo Me Why**.

Repository created to document my SQL studies, notes, and exercises based on the free course by **Teo Me Why**.

---

## Português

### Sobre o projeto

Este repositório acompanha a playlist [Curso de SQL — Teo Me Why](https://youtube.com/playlist?list=PLvlkVRRKOYFRo651oD0JptVqfQGDvMi3j&si=g4iCOUzyMjr9SOB_). O conteúdo é organizado por assunto e inclui consultas, anotações e dados para prática.

O objetivo é consolidar os principais conceitos de SQL por meio de exercícios práticos. O material será atualizado conforme o avanço no curso.

### Conteúdo atual

- `SELECT`: valores literais e seleção de todas ou de algumas colunas;
- `FROM`: definição da tabela de origem e uso de comentários e `LIMIT`;
- Colunas derivadas: aliases, operações matemáticas e manipulação de datas;
- `WHERE`: filtros, operadores de comparação, `LIKE` e `IN`;
- Exercícios práticos de filtragem;
- Consultas em uma base de dados SQLite.

### Tópicos

| Tópico | Consultas | Anotações |
| --- | --- | --- |
| `SELECT` | [`select/01_select.sql`](select/01_select.sql) | [`select/README.MD`](select/README.MD) |
| `FROM` | [`from/01_from.sql`](from/01_from.sql) | [`from/README.md`](from/README.md) |
| Colunas derivadas | [`columns/01_select_col.sql`](columns/01_select_col.sql) | [`columns/README.md`](columns/README.md) |
| `WHERE` | [`where/01_where.sql`](where/01_where.sql) | [`where/README.md`](where/README.md) |
| Exercícios de `WHERE` | [`exercises/WHERE/ex_where.sql`](exercises/WHERE/ex_where.sql) | — |

### Estrutura do repositório

```text
sql-data-journey/
├── columns/
│   ├── 01_select_col.sql   # Colunas derivadas e funções de data
│   └── README.md           # Anotações sobre novas colunas
├── exercises/
│   └── WHERE/
│       └── ex_where.sql    # Exercícios práticos com WHERE
├── from/
│   ├── 01_from.sql         # Exemplos com FROM e LIMIT
│   └── README.md           # Anotações sobre FROM
├── select/
│   ├── 01_select.sql       # Exercícios com SELECT
│   └── README.MD           # Anotações sobre SELECT
├── where/
│   ├── 01_where.sql        # Exemplos de filtragem
│   └── README.md           # Anotações sobre WHERE
├── clientes.csv            # Dados dos clientes
├── produtos.csv            # Catálogo de produtos
├── transacoes.csv          # Histórico de transações
├── transacao_produto.csv   # Relação entre transações e produtos
├── database.db             # Base de dados SQLite utilizada nos exercícios
└── README.md
```

Os arquivos CSV usam ponto e vírgula (`;`) como delimitador.

### Como usar

1. Clone este repositório:

   ```bash
   git clone https://github.com/beatrizdaddea/sql-data-journey.git
   cd sql-data-journey
   ```

2. Abra o arquivo `database.db` em uma ferramenta compatível com SQLite.

3. Abra um dos arquivos `.sql`, como `select/01_select.sql`.

4. Execute as consultas na base de dados e altere-as para praticar.

Se você tiver o cliente SQLite instalado, também poderá usar o terminal:

```bash
sqlite3 database.db
.read select/01_select.sql
```

### Tecnologias e ferramentas

- SQL;
- SQLite;
- CSV;
- Um editor de código ou cliente de banco de dados de sua preferência.

### Referência

- [Playlist do curso de SQL — Teo Me Why](https://youtube.com/playlist?list=PLvlkVRRKOYFRo651oD0JptVqfQGDvMi3j&si=g4iCOUzyMjr9SOB_)

> Este é um repositório pessoal de estudos, sem vínculo oficial com o autor do curso.

---

## English

### About the project

This repository follows the [SQL Course — Teo Me Why](https://youtube.com/playlist?list=PLvlkVRRKOYFRo651oD0JptVqfQGDvMi3j&si=g4iCOUzyMjr9SOB_) playlist. Its content is organized by topic and includes queries, notes, and practice data.

The goal is to reinforce key SQL concepts through hands-on exercises. The material will be updated as I progress through the course.

### Current content

- `SELECT`: literal values and selection of all or specific columns;
- `FROM`: source table definition, comments, and `LIMIT`;
- Derived columns: aliases, mathematical operations, and date manipulation;
- `WHERE`: filters, comparison operators, `LIKE`, and `IN`;
- Hands-on filtering exercises;
- Queries against a SQLite database.

### Topics

| Topic | Queries | Notes |
| --- | --- | --- |
| `SELECT` | [`select/01_select.sql`](select/01_select.sql) | [`select/README.MD`](select/README.MD) |
| `FROM` | [`from/01_from.sql`](from/01_from.sql) | [`from/README.md`](from/README.md) |
| Derived columns | [`columns/01_select_col.sql`](columns/01_select_col.sql) | [`columns/README.md`](columns/README.md) |
| `WHERE` | [`where/01_where.sql`](where/01_where.sql) | [`where/README.md`](where/README.md) |
| `WHERE` exercises | [`exercises/WHERE/ex_where.sql`](exercises/WHERE/ex_where.sql) | — |

### Repository structure

```text
sql-data-journey/
├── columns/
│   ├── 01_select_col.sql   # Derived columns and date functions
│   └── README.md           # Notes about derived columns
├── exercises/
│   └── WHERE/
│       └── ex_where.sql    # Hands-on WHERE exercises
├── from/
│   ├── 01_from.sql         # FROM and LIMIT examples
│   └── README.md           # Notes about FROM
├── select/
│   ├── 01_select.sql       # SELECT exercises
│   └── README.MD           # Notes about SELECT
├── where/
│   ├── 01_where.sql        # Filtering examples
│   └── README.md           # Notes about WHERE
├── clientes.csv            # Customer data
├── produtos.csv            # Product catalog
├── transacoes.csv          # Transaction history
├── transacao_produto.csv   # Relationship between transactions and products
├── database.db             # SQLite database used in the exercises
└── README.md
```

The CSV files use a semicolon (`;`) as their delimiter.

### How to use

1. Clone this repository:

   ```bash
   git clone https://github.com/beatrizdaddea/sql-data-journey.git
   cd sql-data-journey
   ```

2. Open `database.db` with a SQLite-compatible tool.

3. Open one of the `.sql` files, such as `select/01_select.sql`.

4. Run the queries against the database and modify them for further practice.

If the SQLite client is installed, you can also use the terminal:

```bash
sqlite3 database.db
.read select/01_select.sql
```

### Technologies and tools

- SQL;
- SQLite;
- CSV;
- Any code editor or database client of your choice.

### Reference

- [SQL course playlist — Teo Me Why](https://youtube.com/playlist?list=PLvlkVRRKOYFRo651oD0JptVqfQGDvMi3j&si=g4iCOUzyMjr9SOB_)

> This is a personal study repository and is not officially affiliated with the course creator.
