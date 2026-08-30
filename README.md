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

- Fundamentos do comando `SELECT`;
- Seleção de todas as colunas de uma tabela;
- Seleção de colunas específicas;
- Exibição de valores literais;
- Consultas em uma base de dados SQLite.

### Estrutura do repositório

```text
SQL/
├── select/
│   ├── 01_select.sql       # Exercícios com SELECT
│   └── README.MD           # Anotações sobre SELECT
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
   cd SQL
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

- `SELECT` statement fundamentals;
- Selecting all columns from a table;
- Selecting specific columns;
- Displaying literal values;
- Querying a SQLite database.

### Repository structure

```text
SQL/
├── select/
│   ├── 01_select.sql       # SELECT exercises
│   └── README.MD           # Notes about SELECT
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
   cd SQL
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
