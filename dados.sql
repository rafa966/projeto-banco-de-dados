-- filme
INSERT INTO filme (id_filme, titulo, sinopse, genero, duracao_minutos, classificacao_indicativa, data_lancamento)
VALUES (1, 'Divertida Mente 2', 'Riley entra na adolescencia e surgem novas emocoes.', 'Animacao', 96, 'Livre', '2024-06-20');

INSERT INTO filme (id_filme, titulo, sinopse, genero, duracao_minutos, classificacao_indicativa, data_lancamento)
VALUES (2, 'Deadpool e Wolverine', 'Deadpool se junta ao Wolverine em uma missao.', 'Acao', 128, '18', '2024-07-25');

INSERT INTO filme (id_filme, titulo, sinopse, genero, duracao_minutos, classificacao_indicativa, data_lancamento)
VALUES (3, 'O Auto da Compadecida 2', 'Joao Grilo e Chicao se reencontram depois de anos.', 'Comedia', 114, '12', '2024-12-25');

--sistema_de_cinema=# SELECT * FROM filme;
-- id_filme |         titulo          |                       sinopse                       |  genero  | duracao_minutos | classificacao_indicativa | data_lancamento | pais_origem
----------+-------------------------+-----------------------------------------------------+----------+-----------------+--------------------------+-----------------+-------------
--        1 | Divertida Mente 2       | Riley entra na adolescencia e surgem novas emocoes. | Animacao |              96 | Livre                    | 2024-06-20      |
--        2 | Deadpool e Wolverine    | Deadpool se junta ao Wolverine em uma missao.       | Acao     |             128 | 18                       | 2024-07-25      |
--        3 | O Auto da Compadecida 2 | Joao Grilo e Chicao se reencontram depois de anos.  | Comedia  |             114 | 12                       | 2024-12-25      |

-- salas
INSERT INTO salas (id_sala, nome, capacidade, tipo, status_sala, localizacao)
VALUES (1, 'Sala 1', 120, '2D', 'ativa', 'Piso 2');

INSERT INTO salas (id_sala, nome, capacidade, tipo, status_sala, localizacao)
VALUES (2, 'Sala 2', 80, '3D', 'ativa', 'Piso 2');

INSERT INTO salas (id_sala, nome, capacidade, tipo, status_sala, localizacao)
VALUES (3, 'Sala 3', 150, '2D', 'ativa', 'Piso 3');

--sistema_de_cinema=# SELECT * FROM salas;
-- id_sala |  nome  | capacidade | tipo | status_sala | localizacao | possui_ar_condicionado
---------+--------+------------+------+-------------+-------------+------------------------
--       1 | Sala 1 |        120 | 2D   | ativa       | Piso 2      | t
--       2 | Sala 2 |         80 | 3D   | ativa       | Piso 2      | t
--       3 | Sala 3 |        150 | 2D   | ativa       | Piso 3      | t

-- sessao
INSERT INTO sessao (id_sessao, id_filme, id_sala, data_sessao, horario_inicio, idioma, tipo_exibicao, preco)
VALUES (1, 1, 1, '2026-12-12', '14:00', 'dublado', '2D', 25.00);

INSERT INTO sessao (id_sessao, id_filme, id_sala, data_sessao, horario_inicio, idioma, tipo_exibicao, preco)
VALUES (2, 2, 2, '2026-12-12', '19:30', 'legendado', '3D', 35.00);

INSERT INTO sessao (id_sessao, id_filme, id_sala, data_sessao, horario_inicio, idioma, tipo_exibicao, preco)
VALUES (3, 3, 3, '2026-12-12', '21:00', 'portugues', '2D', 30.00);

--sistema_de_cinema=# SELECT * FROM sessao;
-- id_sessao | id_filme | id_sala | data_sessao | horario_inicio |  idioma   | tipo_exibicao | preco | observacao
-----------+----------+---------+-------------+----------------+-----------+---------------+-------+------------
--         1 |        1 |       1 | 2026-12-12  | 14:00:00       | dublado   | 2D            | 25.00 |
--         2 |        2 |       2 | 2026-12-12  | 19:30:00       | legendado | 3D            | 35.00 |
--         3 |        3 |       3 | 2026-12-12  | 21:00:00       | portugues | 2D            | 30.00 |

-- venda
INSERT INTO venda (id_venda, data_venda, valor_total, forma_pagamento, status_venda, desconto)
VALUES (1, '2026-12-09 20:00:00', 50.00, 'pix', 'concluida', 0.00);

INSERT INTO venda (id_venda, data_venda, valor_total, forma_pagamento, status_venda, desconto)
VALUES (2, '2026-12-09 20:15:00', 30.00, 'cartao', 'concluida', 5.00);

INSERT INTO venda (id_venda, data_venda, valor_total, forma_pagamento, status_venda, desconto)
VALUES (3, '2026-12-09 20:30:00', 20.00, 'dinheiro', 'concluida', 0.00);

--sistema_de_cinema=# SELECT * FROM venda;
-- id_venda |     data_venda      | valor_total | forma_pagamento | status_venda | desconto | nome_cliente
----------+---------------------+-------------+-----------------+--------------+----------+--------------
--        1 | 2026-12-09 20:00:00 |       50.00 | pix             | concluida    |     0.00 |
--        2 | 2026-12-09 20:15:00 |       30.00 | cartao          | concluida    |     5.00 |
--        3 | 2026-12-09 20:30:00 |       20.00 | dinheiro        | concluida    |     0.00 |

-- venda_item
INSERT INTO venda_item (id_venda_item, id_venda, id_sessao, tipo_item, descricao, quantidade, valor_unitario, valor_subtotal)
VALUES (1, 1, 1, 'ingresso', 'Ingresso inteira', 2, 25.00, 50.00);

INSERT INTO venda_item (id_venda_item, id_venda, id_sessao, tipo_item, descricao, quantidade, valor_unitario, valor_subtotal)
VALUES (2, 2, 2, 'ingresso', 'Ingresso inteira', 1, 35.00, 35.00);

INSERT INTO venda_item (id_venda_item, id_venda, id_sessao, tipo_item, descricao, quantidade, valor_unitario, valor_subtotal)
VALUES (3, 3, NULL, 'bomboniere', 'Pipoca grande', 1, 20.00, 20.00);

--sistema_de_cinema=# SELECT * FROM venda_item;
-- id_venda_item | id_venda | id_sessao | tipo_item  |    descricao     | quantidade | valor_unitario | valor_subtotal | codigo_promocional
---------------+----------+-----------+------------+------------------+------------+----------------+----------------+--------------------
--             1 |        1 |         1 | ingresso   | Ingresso inteira |          2 |          25.00 |          50.00 |
--             2 |        2 |         2 | ingresso   | Ingresso inteira |          1 |          35.00 |          35.00 |
--             3 |        3 |           | bomboniere | Pipoca grande    |          1 |          20.00 |          20.00 |
