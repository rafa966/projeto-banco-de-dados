-- filme
ALTER TABLE filme ADD COLUMN pais_origem VARCHAR(50);
ALTER TABLE filme ALTER COLUMN titulo TYPE VARCHAR(200);
ALTER TABLE filme ADD CONSTRAINT chk_duracao CHECK (duracao_minutos > 0);

-- salas
ALTER TABLE salas ADD COLUMN possui_ar_condicionado BOOLEAN DEFAULT TRUE;
ALTER TABLE salas ALTER COLUMN nome TYPE VARCHAR(80);
ALTER TABLE salas ADD CONSTRAINT chk_status_sala CHECK (status_sala IN ('ativa', 'inativa', 'manutencao'));

-- sessao
ALTER TABLE sessao ADD COLUMN observacao VARCHAR(100);
ALTER TABLE sessao ALTER COLUMN tipo_exibicao TYPE VARCHAR(30);
ALTER TABLE sessao ADD CONSTRAINT chk_preco CHECK (preco >= 0);

-- venda
ALTER TABLE venda ADD COLUMN nome_cliente VARCHAR(100);
ALTER TABLE venda ALTER COLUMN status_venda TYPE VARCHAR(30);
ALTER TABLE venda ADD CONSTRAINT chk_desconto CHECK (desconto >= 0);

-- venda_item
ALTER TABLE venda_item ADD COLUMN codigo_promocional VARCHAR(30);
ALTER TABLE venda_item ALTER COLUMN descricao TYPE VARCHAR(150);
ALTER TABLE venda_item ADD CONSTRAINT chk_valor_unitario CHECK (valor_unitario >= 0);
