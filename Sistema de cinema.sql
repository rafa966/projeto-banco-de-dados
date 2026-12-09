-- sistema_de_cinema (PostgreSQL / psql)
-- Modelo com 5 tabelas: filme, salas, sessao, venda e venda_item.
-- Inclui as alteracoes ja feitas nas tabelas originais.
-- A venda_item guarda tanto os ingressos (ligados a uma sessao)
-- quanto os itens de bomboniere (sem sessao, identificados pela descricao).

CREATE DATABASE sistema_de_cinema;
\c sistema_de_cinema

CREATE TABLE filme (
    id_filme INT PRIMARY KEY,
    titulo VARCHAR(150),
    sinopse TEXT,
    genero VARCHAR(80),
    duracao_minutos INT,
    classificacao_indicativa VARCHAR(10),
    data_lancamento DATE
);

CREATE TABLE salas (
    id_sala INT PRIMARY KEY,
    nome VARCHAR(50),
    capacidade INT,
    tipo VARCHAR(30),
    status_sala VARCHAR(20),
    localizacao VARCHAR(100),
    CONSTRAINT chk_capacidade CHECK (capacidade > 0)
);

CREATE TABLE sessao (
    id_sessao INT PRIMARY KEY,
    id_filme INT REFERENCES filme(id_filme),
    id_sala INT REFERENCES salas(id_sala),
    data_sessao DATE,
    horario_inicio TIME,
    idioma VARCHAR(50),
    tipo_exibicao VARCHAR(20),
    preco DECIMAL(10,2)
);

CREATE TABLE venda (
    id_venda INT PRIMARY KEY,
    data_venda TIMESTAMP,
    valor_total DECIMAL(10,2),
    forma_pagamento VARCHAR(50),
    status_venda VARCHAR(20),
    desconto DECIMAL(10,2)
);

CREATE TABLE venda_item (
    id_venda_item INT PRIMARY KEY,
    id_venda INT REFERENCES venda(id_venda),
    id_sessao INT REFERENCES sessao(id_sessao),
    tipo_item VARCHAR(20),
    descricao VARCHAR(100),
    quantidade INT,
    valor_unitario DECIMAL(10,2),
    valor_subtotal DECIMAL(10,2),
    CONSTRAINT chk_quantidade CHECK (quantidade > 0),
    CONSTRAINT venda_item_tipo_check CHECK (
        (tipo_item = 'ingresso'   AND id_sessao IS NOT NULL) OR
        (tipo_item = 'bomboniere' AND id_sessao IS NULL)
    )
);
