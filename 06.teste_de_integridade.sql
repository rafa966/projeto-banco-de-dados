-- TESTE 1: sessao de um filme que nao existe (chave estrangeira)
INSERT INTO sessao (id_sessao, id_filme, id_sala, data_sessao, horario_inicio, idioma, tipo_exibicao, preco)
VALUES (99, 999, 1, '2026-12-13', '14:00', 'dublado', '2D', 25.00);

--ERRO:  inserção ou atualização em tabela "sessao" viola restrição de chave estrangeira "sessao_id_filme_fkey"
--DETALHE:  Chave (id_filme)=(999) não está presente na tabela "filme".
  
-- Resultado esperado: ERRO de chave estrangeira,
-- porque nao existe filme com id_filme = 999.

-- TESTE 2: item de venda com quantidade zero (CHECK chk_quantidade)
INSERT INTO venda_item (id_venda_item, id_venda, id_sessao, tipo_item, descricao, quantidade, valor_unitario, valor_subtotal)
VALUES (99, 1, 1, 'ingresso', 'Ingresso inteira', 0, 25.00, 0.00);

--ERRO:  a nova linha da relação "venda_item" viola a restrição de verificação "chk_quantidade"
--DETALHE:  Registro que falhou contém (99, 1, 1, ingresso, Ingresso inteira, 0, 25.00, 0.00, null).

-- Resultado esperado: ERRO na constraint chk_quantidade,
-- porque quantidade tem que ser maior que zero.

-- TESTE 3: item de bomboniere ligado a uma sessao (CHECK venda_item_tipo_check)
INSERT INTO venda_item (id_venda_item, id_venda, id_sessao, tipo_item, descricao, quantidade, valor_unitario, valor_subtotal)
VALUES (98, 1, 1, 'bomboniere', 'Pipoca grande', 1, 20.00, 20.00);

--ERRO:  a nova linha da relação "venda_item" viola a restrição de verificação "venda_item_tipo_check"
--DETALHE:  Registro que falhou contém (98, 1, 1, bomboniere, Pipoca grande, 1, 20.00, 20.00, null).

-- Resultado esperado: ERRO na constraint venda_item_tipo_check,
-- porque bomboniere nao pode ter id_sessao preenchido.

-- Conferencia: nenhum dos testes pode ter gravado linha
SELECT id_sessao FROM sessao WHERE id_sessao = 99;
-- id_sessao
-----------
SELECT id_venda_item FROM venda_item WHERE id_venda_item IN (98, 99);
-- id_venda_item
---------------
-- Resultado esperado: 0 linha nos dois selects.
