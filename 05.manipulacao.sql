-- #region UPDATES

    -- UPDATE 1: aumentar em 10% o preco das sessoes 3D
SELECT id_sessao, tipo_exibicao, preco FROM sessao WHERE tipo_exibicao = '3D';
sistema_de_cinema=#     SELECT id_sessao, tipo_exibicao, preco FROM sessao WHERE tipo_exibicao = '3D';
--id_sessao | tipo_exibicao | preco
-----------+---------------+-------
--         2 | 3D            | 35.00

 UPDATE sessao SET preco = ROUND(preco * 1.10, 2)
 WHERE tipo_exibicao = '3D';

 SELECT id_sessao, tipo_exibicao, preco FROM sessao WHERE tipo_exibicao = '3D';
-- id_sessao | tipo_exibicao | preco
-----------+---------------+-------
--         2 | 3D            | 38.50

    -- UPDATE 2: colocar a Sala 3 em manutencao
  SELECT id_sala, nome, status_sala FROM salas WHERE nome = 'Sala 3';
--   id_sala |  nome  | status_sala
---------+--------+-------------
--       3 | Sala 3 | ativa

  UPDATE salas SET status_sala = 'manutencao'
  WHERE nome = 'Sala 3';

  SELECT id_sala, nome, status_sala FROM salas WHERE nome = 'Sala 3';
--  id_sala |  nome  | status_sala
---------+--------+-------------
--       3 | Sala 3 | manutencao

    -- UPDATE 3: corrigir o genero de Divertida Mente 2
  SELECT id_filme, titulo, genero FROM filme WHERE titulo = 'Divertida Mente 2';
--   id_filme |      titulo       |  genero
----------+-------------------+----------
--        1 | Divertida Mente 2 | Animacao

  UPDATE filme SET genero = 'Animacao e aventura'
  WHERE titulo = 'Divertida Mente 2';

  SELECT id_filme, titulo, genero FROM filme WHERE titulo = 'Divertida Mente 2';
--   id_filme |      titulo       |       genero
----------+-------------------+---------------------
--        1 | Divertida Mente 2 | Animacao e aventura

-- #endregion

-- #region DELETES

    -- DELETE 1: apagar a sessao da Sala 3, que entrou em manutencao
  SELECT id_sessao, id_filme, id_sala FROM sessao WHERE id_sala = 3;
--   id_sessao | id_filme | id_sala
-----------+----------+---------
--         3 |        3 |       3

  DELETE FROM sessao WHERE id_sala = 3;

  SELECT id_sessao, id_filme, id_sala FROM sessao WHERE id_sala = 3;
--   id_sessao | id_filme | id_sala
-----------+----------+---------

    -- DELETE 2: apagar a venda 3 e o item dela
  SELECT id_venda, valor_total, status_venda FROM venda WHERE id_venda = 3;
--   id_venda | valor_total | status_venda
----------+-------------+--------------
--        3 |       20.00 | concluida

  DELETE FROM venda_item WHERE id_venda = 3;
  DELETE FROM venda WHERE id_venda = 3;

  SELECT id_venda, valor_total, status_venda FROM venda WHERE id_venda = 3;
-- id_venda | valor_total | status_venda
----------+-------------+--------------

    -- DELETE 3: apagar o filme 3, que ficou sem sessao
  SELECT id_filme, titulo FROM filme WHERE id_filme = 3;
--  id_filme |         titulo
----------+-------------------------
--        3 | O Auto da Compadecida 2

  DELETE FROM filme WHERE id_filme = 3;

  SELECT id_filme, titulo FROM filme WHERE id_filme = 3;
-- id_filme | titulo
----------+--------

-- #endregion
