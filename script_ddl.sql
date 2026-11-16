-- Mini bolsa de Florianópolis
-- Projeto físico em SQLite, a partir do esquema relacional.
-- Dinheiro em centavos. Data e hora em texto ISO.

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS lancamento;
DROP TABLE IF EXISTS negocio;
DROP TABLE IF EXISTS ordem;
DROP TABLE IF EXISTS custodia;
DROP TABLE IF EXISTS ativo;
DROP TABLE IF EXISTS conta;
DROP TABLE IF EXISTS pregao;
DROP TABLE IF EXISTS companhia;
DROP TABLE IF EXISTS corretora;
DROP TABLE IF EXISTS investidor;

CREATE TABLE investidor (
    cpf TEXT PRIMARY KEY,
    nome TEXT NOT NULL,
    data_nascimento TEXT NOT NULL,
    contato TEXT NOT NULL,
    CHECK (length(cpf) = 11)
);

CREATE TABLE corretora (
    cnpj TEXT PRIMARY KEY,
    nome TEXT NOT NULL,
    codigo TEXT NOT NULL UNIQUE,
    CHECK (length(cnpj) = 14)
);

CREATE TABLE companhia (
    cnpj TEXT PRIMARY KEY,
    razao_social TEXT NOT NULL,
    CHECK (length(cnpj) = 14)
);

CREATE TABLE pregao (
    data TEXT PRIMARY KEY,
    hora_abertura TEXT NOT NULL,
    hora_fechamento TEXT NOT NULL,
    CHECK (hora_fechamento > hora_abertura)
);

CREATE TABLE conta (
    id_conta INTEGER PRIMARY KEY,
    cpf TEXT NOT NULL,
    cnpj_corretora TEXT NOT NULL,
    situacao TEXT NOT NULL DEFAULT 'ativa',
    CHECK (situacao IN ('ativa', 'bloqueada')),
    FOREIGN KEY (cpf) REFERENCES investidor (cpf)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    FOREIGN KEY (cnpj_corretora) REFERENCES corretora (cnpj)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- No máximo uma conta ativa do mesmo investidor na mesma corretora.
CREATE UNIQUE INDEX uma_conta_ativa
    ON conta (cpf, cnpj_corretora)
    WHERE situacao = 'ativa';

CREATE TABLE ativo (
    ticker TEXT PRIMARY KEY,
    cnpj_companhia TEXT NOT NULL,
    tick_minimo_centavos INTEGER NOT NULL,
    lote_padrao INTEGER NOT NULL,
    situacao TEXT NOT NULL DEFAULT 'negociavel',
    CHECK (tick_minimo_centavos > 0),
    CHECK (lote_padrao > 0),
    CHECK (situacao IN ('negociavel', 'suspenso')),
    FOREIGN KEY (cnpj_companhia) REFERENCES companhia (cnpj)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE custodia (
    id_conta INTEGER NOT NULL,
    ticker TEXT NOT NULL,
    quantidade INTEGER NOT NULL,
    PRIMARY KEY (id_conta, ticker),
    CHECK (quantidade >= 0),
    FOREIGN KEY (id_conta) REFERENCES conta (id_conta)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    FOREIGN KEY (ticker) REFERENCES ativo (ticker)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE ordem (
    id_ordem INTEGER PRIMARY KEY,
    id_conta INTEGER NOT NULL,
    ticker TEXT NOT NULL,
    data_pregao TEXT NOT NULL,
    lado TEXT NOT NULL,
    quantidade INTEGER NOT NULL,
    preco_limite_centavos INTEGER NOT NULL,
    situacao TEXT NOT NULL DEFAULT 'aberta',
    instante TEXT NOT NULL,
    CHECK (lado IN ('compra', 'venda')),
    CHECK (quantidade > 0),
    CHECK (preco_limite_centavos > 0),
    CHECK (situacao IN ('aberta', 'executada', 'cancelada')),
    FOREIGN KEY (id_conta) REFERENCES conta (id_conta)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    FOREIGN KEY (ticker) REFERENCES ativo (ticker)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    FOREIGN KEY (data_pregao) REFERENCES pregao (data)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE negocio (
    id_negocio INTEGER PRIMARY KEY,
    id_ordem_compra INTEGER NOT NULL UNIQUE,
    id_ordem_venda INTEGER NOT NULL UNIQUE,
    quantidade INTEGER NOT NULL,
    preco_centavos INTEGER NOT NULL,
    instante TEXT NOT NULL,
    CHECK (quantidade > 0),
    CHECK (preco_centavos > 0),
    CHECK (id_ordem_compra <> id_ordem_venda),
    FOREIGN KEY (id_ordem_compra) REFERENCES ordem (id_ordem)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    FOREIGN KEY (id_ordem_venda) REFERENCES ordem (id_ordem)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE lancamento (
    id_lancamento INTEGER PRIMARY KEY,
    id_conta INTEGER NOT NULL,
    id_negocio INTEGER,
    valor_centavos INTEGER NOT NULL,
    tipo TEXT NOT NULL,
    horario TEXT NOT NULL,
    CHECK (valor_centavos > 0),
    CHECK (tipo IN ('deposito', 'retirada', 'pagamento', 'recebimento')),
    FOREIGN KEY (id_conta) REFERENCES conta (id_conta)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    FOREIGN KEY (id_negocio) REFERENCES negocio (id_negocio)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);
