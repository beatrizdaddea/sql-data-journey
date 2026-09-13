# Estudos de SQL | SQL Studies

[Português](#português) · [English](#english)

Repositório de anotações, exemplos e exercícios práticos para o estudo de SQL com SQLite.

Repository of notes, examples, and hands-on exercises for learning SQL with SQLite.

---

## Português

### Sobre o projeto

Este projeto registra meu aprendizado de SQL por meio de consultas executadas em uma base SQLite local e de exercícios complementares do SQLBolt.

Os estudos têm como referências principais:

- A playlist [Curso de SQL — Teo Me Why](https://youtube.com/playlist?list=PLvlkVRRKOYFRo651oD0JptVqfQGDvMi3j&si=g4iCOUzyMjr9SOB_)
- As lições interativas do [SQLBolt](https://sqlbolt.com/)

O conteúdo está organizado por assunto. Cada tópico pode conter um arquivo SQL com exemplos e um README bilíngue com o resumo do conceito.

### Conteúdo atual

- `SELECT` e `FROM`
- Seleção de colunas e criação de colunas derivadas
- Alias com `AS`
- Filtros com `WHERE`
- Operadores de comparação, `BETWEEN`, `IN`, `LIKE` e `NOT`
- Ordenação com `ORDER BY`, `ASC` e `DESC`
- Limitação de resultados com `LIMIT` e paginação com `OFFSET`
- Remoção de valores repetidos com `DISTINCT`
- Condições com `CASE WHEN`
- Contagens com `COUNT` e `COUNT(DISTINCT ...)`
- Funções de texto e data do SQLite, como `substr()`, `datetime()` e `strftime()`

### Tópicos e anotações

| Tópico | Consultas | Resumo bilíngue |
| --- | --- | --- |
| `SELECT` | [`select/01_select.sql`](select/01_select.sql) | [`select/README.MD`](select/README.MD) |
| `FROM` e `LIMIT` | [`from/01_from.sql`](from/01_from.sql) | [`from/README.md`](from/README.md) |
| Colunas derivadas | [`columns/01_select_col.sql`](columns/01_select_col.sql) | [`columns/README.md`](columns/README.md) |
| `WHERE` | [`where/01_where.sql`](where/01_where.sql) | [`where/README.md`](where/README.md) |
| `ORDER BY` | [`order_by/01_order_by.sql`](order_by/01_order_by.sql) | [`order_by/README.md`](order_by/README.md) |
| `CASE WHEN` | [`case_when/01_case_when.sql`](case_when/01_case_when.sql) | [`case_when/README.md`](case_when/README.md) |
| `COUNT` e `COUNT(DISTINCT ...)` | [`count/01_count.sql`](count/01_count.sql) e [`count/02_count_distinct.sql`](count/02_count_distinct.sql) | [`count/README.md`](count/README.md) |

### Exercícios

| Assunto | Arquivo | Origem |
| --- | --- | --- |
| Consultas com `SELECT` | [`exercises/SELECT/ex1_select.sql`](exercises/SELECT/ex1_select.sql) | SQLBolt |
| Restrições com `WHERE` | [`exercises/constraints/ex1_constraints.sql`](exercises/constraints/ex1_constraints.sql) | SQLBolt |
| `DISTINCT`, `ORDER BY`, `LIMIT` e `OFFSET` | [`exercises/DISTINCT/ex1_distinct.sql`](exercises/DISTINCT/ex1_distinct.sql) | SQLBolt |
| Filtros na base local | [`exercises/WHERE/ex_where.sql`](exercises/WHERE/ex_where.sql) | Base SQLite |
| Revisão de filtros e `CASE WHEN` | [`exercises/WHERE/ex2_where.sql`](exercises/WHERE/ex2_where.sql) | Base SQLite |

> Os exercícios do SQLBolt usam a tabela `movies` disponibilizada pela própria plataforma. Essa tabela não faz parte do arquivo local `database.db`.

### Estrutura do repositório

```text
sql-data-journey/
├── case_when/
│   ├── 01_case_when.sql
│   └── README.md
├── columns/
│   ├── 01_select_col.sql
│   └── README.md
├── count/
│   ├── 01_count.sql
│   ├── 02_count_distinct.sql
│   └── README.md
├── exercises/
│   ├── constraints/
│   │   └── ex1_constraints.sql
│   ├── DISTINCT/
│   │   └── ex1_distinct.sql
│   ├── SELECT/
│   │   └── ex1_select.sql
│   └── WHERE/
│       ├── ex_where.sql
│       └── ex2_where.sql
├── from/
│   ├── 01_from.sql
│   └── README.md
├── order_by/
│   ├── 01_order_by.sql
│   └── README.md
├── select/
│   ├── 01_select.sql
│   └── README.MD
├── where/
│   ├── 01_where.sql
│   └── README.md
├── clientes.csv
├── produtos.csv
├── transacoes.csv
├── transacao_produto.csv
├── database.db
└── README.md
```

### Base de dados

O arquivo `database.db` é uma base SQLite utilizada nos exemplos locais. O repositório também contém os dados em CSV:

- `clientes.csv`: informações e pontuação dos clientes
- `produtos.csv`: catálogo e categorias dos produtos
- `transacoes.csv`: histórico de transações e pontos
- `transacao_produto.csv`: relação entre transações e produtos

Os arquivos CSV usam ponto e vírgula (`;`) como delimitador.

### Como usar

1. Clone o repositório:

   ```bash
   git clone https://github.com/beatrizdaddea/sql-data-journey.git
   cd sql-data-journey
   ```

2. Abra `database.db` em uma ferramenta compatível com SQLite.

3. Escolha um arquivo `.sql` e execute suas consultas.

4. Consulte o README da pasta para revisar o conceito em português e inglês.

Com o cliente SQLite instalado, também é possível executar um arquivo pelo terminal:

```bash
sqlite3 database.db
.read order_by/01_order_by.sql
```

### Tecnologias e ferramentas

- SQL
- SQLite
- CSV
- SQLBolt
- Editor de código ou cliente de banco de dados

### Referências

- [Curso de SQL — Teo Me Why](https://youtube.com/playlist?list=PLvlkVRRKOYFRo651oD0JptVqfQGDvMi3j&si=g4iCOUzyMjr9SOB_)
- [SQLBolt — Introdução às consultas SELECT](https://sqlbolt.com/lesson/select_queries_introduction)
- [SQLBolt — Consultas com restrições](https://sqlbolt.com/lesson/select_queries_with_constraints)
- [SQLBolt — Filtragem e ordenação de resultados](https://sqlbolt.com/lesson/filtering_sorting_query_results)

> Este é um repositório pessoal de estudos e não possui vínculo oficial com o autor do curso ou com o SQLBolt.

---

## English

### About the project

This project documents my SQL learning through queries executed against a local SQLite database and additional exercises from SQLBolt.

The main learning resources are:

- The [SQL Course — Teo Me Why](https://youtube.com/playlist?list=PLvlkVRRKOYFRo651oD0JptVqfQGDvMi3j&si=g4iCOUzyMjr9SOB_) playlist
- The interactive lessons from [SQLBolt](https://sqlbolt.com/)

The content is organized by subject. Each topic may contain an SQL file with examples and a bilingual README summarizing the concept.

### Current content

- `SELECT` and `FROM`
- Column selection and derived columns
- Aliases with `AS`
- Filtering with `WHERE`
- Comparison operators, `BETWEEN`, `IN`, `LIKE`, and `NOT`
- Sorting with `ORDER BY`, `ASC`, and `DESC`
- Result limiting with `LIMIT` and pagination with `OFFSET`
- Duplicate removal with `DISTINCT`
- Conditions with `CASE WHEN`
- Counting with `COUNT` and `COUNT(DISTINCT ...)`
- SQLite text and date functions such as `substr()`, `datetime()`, and `strftime()`

### Topics and notes

| Topic | Queries | Bilingual summary |
| --- | --- | --- |
| `SELECT` | [`select/01_select.sql`](select/01_select.sql) | [`select/README.MD`](select/README.MD) |
| `FROM` and `LIMIT` | [`from/01_from.sql`](from/01_from.sql) | [`from/README.md`](from/README.md) |
| Derived columns | [`columns/01_select_col.sql`](columns/01_select_col.sql) | [`columns/README.md`](columns/README.md) |
| `WHERE` | [`where/01_where.sql`](where/01_where.sql) | [`where/README.md`](where/README.md) |
| `ORDER BY` | [`order_by/01_order_by.sql`](order_by/01_order_by.sql) | [`order_by/README.md`](order_by/README.md) |
| `CASE WHEN` | [`case_when/01_case_when.sql`](case_when/01_case_when.sql) | [`case_when/README.md`](case_when/README.md) |
| `COUNT` and `COUNT(DISTINCT ...)` | [`count/01_count.sql`](count/01_count.sql) and [`count/02_count_distinct.sql`](count/02_count_distinct.sql) | [`count/README.md`](count/README.md) |

### Exercises

| Subject | File | Source |
| --- | --- | --- |
| `SELECT` queries | [`exercises/SELECT/ex1_select.sql`](exercises/SELECT/ex1_select.sql) | SQLBolt |
| Constraints with `WHERE` | [`exercises/constraints/ex1_constraints.sql`](exercises/constraints/ex1_constraints.sql) | SQLBolt |
| `DISTINCT`, `ORDER BY`, `LIMIT`, and `OFFSET` | [`exercises/DISTINCT/ex1_distinct.sql`](exercises/DISTINCT/ex1_distinct.sql) | SQLBolt |
| Local database filters | [`exercises/WHERE/ex_where.sql`](exercises/WHERE/ex_where.sql) | SQLite database |
| Filtering and `CASE WHEN` review | [`exercises/WHERE/ex2_where.sql`](exercises/WHERE/ex2_where.sql) | SQLite database |

> The SQLBolt exercises use the `movies` table provided by the platform. This table is not included in the local `database.db` file.

### Repository structure

```text
sql-data-journey/
├── case_when/
│   ├── 01_case_when.sql
│   └── README.md
├── columns/
│   ├── 01_select_col.sql
│   └── README.md
├── count/
│   ├── 01_count.sql
│   ├── 02_count_distinct.sql
│   └── README.md
├── exercises/
│   ├── constraints/
│   │   └── ex1_constraints.sql
│   ├── DISTINCT/
│   │   └── ex1_distinct.sql
│   ├── SELECT/
│   │   └── ex1_select.sql
│   └── WHERE/
│       ├── ex_where.sql
│       └── ex2_where.sql
├── from/
│   ├── 01_from.sql
│   └── README.md
├── order_by/
│   ├── 01_order_by.sql
│   └── README.md
├── select/
│   ├── 01_select.sql
│   └── README.MD
├── where/
│   ├── 01_where.sql
│   └── README.md
├── clientes.csv
├── produtos.csv
├── transacoes.csv
├── transacao_produto.csv
├── database.db
└── README.md
```

### Database

The `database.db` file is an SQLite database used by the local examples. The repository also provides its data as CSV files:

- `clientes.csv`: customer information and points
- `produtos.csv`: product catalog and categories
- `transacoes.csv`: transaction and points history
- `transacao_produto.csv`: relationship between transactions and products

The CSV files use a semicolon (`;`) as their delimiter.

### How to use

1. Clone the repository:

   ```bash
   git clone https://github.com/beatrizdaddea/sql-data-journey.git
   cd sql-data-journey
   ```

2. Open `database.db` with an SQLite-compatible tool.

3. Choose an `.sql` file and run its queries.

4. Read the README in the corresponding folder to review the concept in Portuguese and English.

With the SQLite client installed, you can also run a file from the terminal:

```bash
sqlite3 database.db
.read order_by/01_order_by.sql
```

### Technologies and tools

- SQL
- SQLite
- CSV
- SQLBolt
- Code editor or database client

### References

- [SQL Course — Teo Me Why](https://youtube.com/playlist?list=PLvlkVRRKOYFRo651oD0JptVqfQGDvMi3j&si=g4iCOUzyMjr9SOB_)
- [SQLBolt — Introduction to SELECT queries](https://sqlbolt.com/lesson/select_queries_introduction)
- [SQLBolt — Queries with constraints](https://sqlbolt.com/lesson/select_queries_with_constraints)
- [SQLBolt — Filtering and sorting query results](https://sqlbolt.com/lesson/filtering_sorting_query_results)

> This is a personal study repository and is not officially affiliated with the course creator or SQLBolt.
