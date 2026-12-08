-- 1. Adicionar coluna de valor
ALTER TABLE ingresso
ADD COLUMN valor DECIMAL(10,2);

-- 2. Aumentar o tamanho do campo genero
ALTER TABLE ingresso
ALTER COLUMN genero TYPE VARCHAR(80);

-- 3. Renomear a coluna duracao
ALTER TABLE ingresso
RENAME COLUMN duracao TO duracao_minutos;

-- 1. Adicionar coluna de localização
ALTER TABLE salas
ADD COLUMN localizacao VARCHAR(100);

-- 2. Adicionar restrição para impedir capacidade menor ou igual a zero
ALTER TABLE salas
ADD CONSTRAINT chk_capacidade
CHECK (capacidade > 0);

-- 3. Renomear a coluna condicao
ALTER TABLE salas
RENAME COLUMN condicao TO status_sala;

-- 1. Adicionar coluna de desconto
ALTER TABLE venda
ADD COLUMN desconto DECIMAL(10,2);

-- 2. Aumentar o tamanho do campo forma_pagamento
ALTER TABLE venda
ALTER COLUMN forma_pagamento TYPE VARCHAR(50);

-- 3. Renomear a coluna condicao
ALTER TABLE venda
RENAME COLUMN condicao TO status_venda;

-- 1. Adicionar coluna de desconto
ALTER TABLE venda_item
ADD COLUMN desconto DECIMAL(10,2);

-- 2. Adicionar restrição para validar a quantidade de ingressos
ALTER TABLE venda_item
ADD CONSTRAINT chk_quantidade
CHECK (quantidade > 0);

-- 3. Renomear a coluna subtotal
ALTER TABLE venda_item
RENAME COLUMN subtotal TO valor_subtotal;

-- 1. Adicionar coluna de preço da sessão
ALTER TABLE sessao
ADD COLUMN preco DECIMAL(10,2);

-- 2. Aumentar o tamanho do campo idioma
ALTER TABLE sessao
ALTER COLUMN idioma TYPE VARCHAR(50);

-- 3. Renomear a coluna exibicao
ALTER TABLE sessao
RENAME COLUMN exibicao TO tipo_exibicao;

-- Renomear a tabela 'ingresso' para 'filme'
ALTER TABLE ingresso RENAME TO filme;
