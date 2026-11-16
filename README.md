# Mini bolsa de Florianópolis

Banco de dados de um pregão à vista de ações, em reais, em um único mercado. O banco guarda investidor, corretora, conta, companhia, ativo, pregão, ordem, negócio, custódia e lançamento.

**Aluno:** Henrique
**Disciplina:** CIN 8003 – Bancos de Dados e Aplicações

## Arquivos

| Arquivo | O que é |
|---|---|
| `01-descricao-do-dominio.pdf` | Parte 1: descrição do domínio |
| `02-levantamento-de-requisitos.pdf` | Parte 2, tarefa 1: levantamento e análise de requisitos |
| `03-modelo-conceitual.pdf` | Parte 2, tarefa 2: modelo conceitual |
| `mer-mini-bolsa.png` e `mer-mini-bolsa.svg` | Diagrama MER (notação de Chen) |
| `04-esquema-relacional.pdf` | Parte 2, tarefa 3: esquema relacional |
| `script_ddl.sql` | Parte 2, tarefa 4: criação das tabelas |
| `script_dml.sql` | Parte 2, tarefa 4: inserts de todas as tabelas |
| `mini_bolsa.db` | Banco em SQLite já carregado com os dados |
| `consultas/consulta1.sql` até `consulta10.sql` | Parte 3: as dez consultas |
| `apresentacao.pdf` | Roteiro da apresentação |
| `links.txt` | Links externos usados no projeto |

## Como abrir o banco

```bash
sqlite3 mini_bolsa.db
```

Para criar o banco de novo:

```bash
sqlite3 mini_bolsa.db < script_ddl.sql
sqlite3 mini_bolsa.db < script_dml.sql
```

## Observações

- O dinheiro está em centavos. R$ 10,00 é 1000.
- O ticker termina em 3 na ação ordinária e em 4 na preferencial.
