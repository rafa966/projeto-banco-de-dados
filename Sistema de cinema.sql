CREATE DATABASE sistema_de_cinema 

CREATE TABLE ingresso
(
    id_filme INT PRIMARY KEY NOT NULL, 
    titulo VARCHAR(150),
    sinopse TEXT,
    genero VARCHAR(50),
    duracao INT, 
    classificacao indicativa VARCHAR(10),
    data_lancamento DATE 
);

CREATE TABLE salas 
(
    id_sala INT PRIMARY KEY NOT NULL,
    nome VARCHAR(50),
    capacidade INT,
    tipo VARCHAR(30),
    condicao VARCHAR(20)
);

CREATE TABLE ingresso
(
    id_ingresso INT PRIMARY KEY NOT NULL,
    id_sessao INT FOREIGN KEY,
    numero_assento VARCHAR(10),
    tipo_ingresso VARCHAR(30),
    valor DECIMAL(10,2),
    condicao VARCHAR(20)
);

CREATE TABLE venda 
(
    id_venda INT PRIMARY KEY NOT NULL,
    data_venda DATETIME,
    valor_total DECIMAL(10,2),
    forma_pagamento VARCHAR(30),
    condicao VARCHAR(20)
);

CREATE TABLE venda_item 
(
    id_venda_item INT PRIMARY KEY NOT NULL,
    id_venda INT FOREIGN KEY,
    id_ingresso INT FOREIGN KEY,
    quantidade INT 
    valor_unitario DECIMAL(10,2),
    subtotal DECIMAL(10,2)
);

CREATE TABLE sessao
(
    id_sessao INT PRIMARY KEY NOT NULL,
    id_filme INT FOREIGN KEY,
    id_sala INT FOREIGN KEY,
    data_sessao DATE,
    horario_inicio TIME,
    idioma VARCHAR(20),
    exibicao VARCHAR(20)
);


