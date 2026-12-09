-- filme
ALTER TABLE filme ADD COLUMN pais_origem VARCHAR(50);
ALTER TABLE filme ALTER COLUMN titulo TYPE VARCHAR(200);
ALTER TABLE filme ADD CONSTRAINT chk_duracao CHECK (duracao_minutos > 0);

--sistema_de_cinema=# \d filme
--                               Tabela "public.filme"
--      Coluna          |          Tipo          | OrdenaþÒo | Pode ser nulo | PadrÒo
--------------------------+------------------------+-----------+---------------+--------
 --id_filme                 | integer                |           | not null      |
 --titulo                   | character varying(200) |           |               |
 --sinopse                  | text                   |           |               |
 --genero                   | character varying(80)  |           |               |
 --duracao_minutos          | integer                |           |               |
 --classificacao_indicativa | character varying(10)  |           |               |
 --data_lancamento          | date                   |           |               |
 --pais_origem              | character varying(50)  |           |               |
--═ndices:
--    "filme_pkey" PRIMARY KEY, btree (id_filme)
--Restriþ§es de verificaþÒo:
--    "chk_duracao" CHECK (duracao_minutos > 0)
--Referenciada por:
 --   TABLE "sessao" CONSTRAINT "sessao_id_filme_fkey" FOREIGN KEY (id_filme) REFERENCES filme(id_filme)

-- salas
ALTER TABLE salas ADD COLUMN possui_ar_condicionado BOOLEAN DEFAULT TRUE;
ALTER TABLE salas ALTER COLUMN nome TYPE VARCHAR(80);
ALTER TABLE salas ADD CONSTRAINT chk_status_sala CHECK (status_sala IN ('ativa', 'inativa', 'manutencao'));

--sistema_de_cinema=# \d salas
--                                  Tabela "public.salas"
--           Coluna         |          Tipo          | OrdenaþÒo | Pode ser nulo | PadrÒo
------------------------+------------------------+-----------+---------------+--------
--   id_sala                | integer                |           | not null      |
--   nome                   | character varying(80)  |           |               |
--   capacidade             | integer                |           |               |
--   tipo                   | character varying(30)  |           |               |
--   status_sala            | character varying(20)  |           |               |
--   localizacao            | character varying(100) |           |               |
--   possui_ar_condicionado | boolean                |           |               | true
--  ═ndices:
--      "salas_pkey" PRIMARY KEY, btree (id_sala)
--  Restriþ§es de verificaþÒo:
--      "chk_capacidade" CHECK (capacidade > 0)
--      "chk_status_sala" CHECK (status_sala::text = ANY (ARRAY['ativa'::character varying, 'inativa'::character varying, 'manutencao'::character varying]::text[]))
-- Referenciada por:
--      TABLE "sessao" CONSTRAINT "sessao_id_sala_fkey" FOREIGN KEY (id_sala) REFERENCES salas(id_sala)

-- sessao
ALTER TABLE sessao ADD COLUMN observacao VARCHAR(100);
ALTER TABLE sessao ALTER COLUMN tipo_exibicao TYPE VARCHAR(30);
ALTER TABLE sessao ADD CONSTRAINT chk_preco CHECK (preco >= 0);

--sistema_de_cinema=# \d sessao
--                            Tabela "public.sessao"
--     Coluna     |          Tipo          | OrdenaþÒo | Pode ser nulo | PadrÒo
----------------+------------------------+-----------+---------------+--------
-- id_sessao      | integer                |           | not null      |
-- id_filme       | integer                |           |               |
-- id_sala        | integer                |           |               |
-- data_sessao    | date                   |           |               |
-- horario_inicio | time without time zone |           |               |
-- idioma         | character varying(50)  |           |               |
-- tipo_exibicao  | character varying(30)  |           |               |
-- preco          | numeric(10,2)          |           |               |
-- observacao     | character varying(100) |           |               |
--═ndices:
--    "sessao_pkey" PRIMARY KEY, btree (id_sessao)
--Restriþ§es de verificaþÒo:
--    "chk_preco" CHECK (preco >= 0::numeric)
--Restriþ§es de chave estrangeira:
--   "sessao_id_filme_fkey" FOREIGN KEY (id_filme) REFERENCES filme(id_filme)
--    "sessao_id_sala_fkey" FOREIGN KEY (id_sala) REFERENCES salas(id_sala)
--Referenciada por:
--    TABLE "venda_item" CONSTRAINT "venda_item_id_sessao_fkey" FOREIGN KEY (id_sessao) REFERENCES sessao(id_sessao)

-- venda
ALTER TABLE venda ADD COLUMN nome_cliente VARCHAR(100);
ALTER TABLE venda ALTER COLUMN status_venda TYPE VARCHAR(30);
ALTER TABLE venda ADD CONSTRAINT chk_desconto CHECK (desconto >= 0);

--sistema_de_cinema=# \d venda
--                               Tabela "public.venda"
--     Coluna      |            Tipo             | OrdenaþÒo | Pode ser nulo | PadrÒo
-----------------+-----------------------------+-----------+---------------+--------
-- id_venda        | integer                     |           | not null      |
-- data_venda      | timestamp without time zone |           |               |
-- valor_total     | numeric(10,2)               |           |               |
-- forma_pagamento | character varying(50)       |           |               |
-- status_venda    | character varying(30)       |           |               |
-- desconto        | numeric(10,2)               |           |               |
-- nome_cliente    | character varying(100)      |           |               |
--═ndices:
--    "venda_pkey" PRIMARY KEY, btree (id_venda)
--Restriþ§es de verificaþÒo:
--    "chk_desconto" CHECK (desconto >= 0::numeric)
--Referenciada por:
--    TABLE "venda_item" CONSTRAINT "venda_item_id_venda_fkey" FOREIGN KEY (id_venda) REFERENCES venda(id_venda)

-- venda_item
ALTER TABLE venda_item ADD COLUMN codigo_promocional VARCHAR(30);
ALTER TABLE venda_item ALTER COLUMN descricao TYPE VARCHAR(150);
ALTER TABLE venda_item ADD CONSTRAINT chk_valor_unitario CHECK (valor_unitario >= 0);

--sistema_de_cinema=# \d venda_item
--                            Tabela "public.venda_item"
--       Coluna       |          Tipo          | OrdenaþÒo | Pode ser nulo | PadrÒo
--------------------+------------------------+-----------+---------------+--------
-- id_venda_item      | integer                |           | not null      |
-- id_venda           | integer                |           |               |
-- id_sessao          | integer                |           |               |
-- tipo_item          | character varying(20)  |           |               |
-- descricao          | character varying(150) |           |               |
-- quantidade         | integer                |           |               |
-- valor_unitario     | numeric(10,2)          |           |               |
-- valor_subtotal     | numeric(10,2)          |           |               |
-- codigo_promocional | character varying(30)  |           |               |
--═ndices:
--    "venda_item_pkey" PRIMARY KEY, btree (id_venda_item)
--Restriþ§es de verificaþÒo:
--    "chk_quantidade" CHECK (quantidade > 0)
--    "chk_valor_unitario" CHECK (valor_unitario >= 0::numeric)
--    "venda_item_tipo_check" CHECK (tipo_item::text = 'ingresso'::text AND id_sessao IS NOT NULL OR tipo_item::text = 'bomboniere'::text AND id_sessao IS NULL)
--Restriþ§es de chave estrangeira:
--    "venda_item_id_sessao_fkey" FOREIGN KEY (id_sessao) REFERENCES sessao(id_sessao)
--    "venda_item_id_venda_fkey" FOREIGN KEY (id_venda) REFERENCES venda(id_venda)
