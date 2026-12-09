-- CONSULTA 1: filmes em cartaz, com sala, horario e preco
SELECT f.titulo, sa.nome AS sala, se.data_sessao, se.horario_inicio, se.preco
FROM sessao se
JOIN filme f ON f.id_filme = se.id_filme
JOIN salas sa ON sa.id_sala = se.id_sala
ORDER BY se.data_sessao, se.horario_inicio;

--sistema_de_cinema=# -- CONSULTA 1: filmes em cartaz, com sala, horario e preco
--sistema_de_cinema=# SELECT f.titulo, sa.nome AS sala, se.data_sessao, se.horario_inicio, se.preco
--sistema_de_cinema-# FROM sessao se
--sistema_de_cinema-# JOIN filme f ON f.id_filme = se.id_filme
--sistema_de_cinema-# JOIN salas sa ON sa.id_sala = se.id_sala
--sistema_de_cinema-# ORDER BY se.data_sessao, se.horario_inicio;
--         titulo          |  sala  | data_sessao | horario_inicio | preco
-------------------------+--------+-------------+----------------+-------
-- Divertida Mente 2       | Sala 1 | 2026-12-12  | 14:00:00       | 25.00
-- Deadpool e Wolverine    | Sala 2 | 2026-12-12  | 19:30:00       | 35.00
-- O Auto da Compadecida 2 | Sala 3 | 2026-12-12  | 21:00:00       | 30.00

-- CONSULTA 2: itens de cada venda
SELECT v.id_venda, vi.tipo_item, vi.descricao, vi.quantidade, vi.valor_subtotal
FROM venda v
JOIN venda_item vi ON vi.id_venda = v.id_venda
ORDER BY v.id_venda;

--sistema_de_cinema=# -- CONSULTA 2: itens de cada venda
--sistema_de_cinema=# SELECT v.id_venda, vi.tipo_item, vi.descricao, vi.quantidade, vi.valor_subtotal
--sistema_de_cinema-# FROM venda v
--sistema_de_cinema-# JOIN venda_item vi ON vi.id_venda = v.id_venda
--sistema_de_cinema-# ORDER BY v.id_venda;
-- id_venda | tipo_item  |    descricao     | quantidade | valor_subtotal
----------+------------+------------------+------------+----------------
--        1 | ingresso   | Ingresso inteira |          2 |          50.00
--        2 | ingresso   | Ingresso inteira |          1 |          35.00
--        3 | bomboniere | Pipoca grande    |          1 |          20.00

-- CONSULTA 3: total vendido por forma de pagamento
SELECT forma_pagamento, SUM(valor_total) AS total_vendido
FROM venda
GROUP BY forma_pagamento
ORDER BY total_vendido DESC;

--sistema_de_cinema=# -- CONSULTA 3: total vendido por forma de pagamento
--sistema_de_cinema=# SELECT forma_pagamento, SUM(valor_total) AS total_vendido
--sistema_de_cinema-# FROM venda
--sistema_de_cinema-# GROUP BY forma_pagamento
--sistema_de_cinema-# ORDER BY total_vendido DESC;
-- forma_pagamento | total_vendido
-----------------+---------------
-- pix             |         50.00
-- cartao          |         30.00
-- dinheiro        |         20.00

-- CONSULTA 4: quantidade de ingressos vendidos por filme
SELECT f.titulo, SUM(vi.quantidade) AS ingressos_vendidos
FROM venda_item vi
JOIN sessao se ON se.id_sessao = vi.id_sessao
JOIN filme f ON f.id_filme = se.id_filme
WHERE vi.tipo_item = 'ingresso'
GROUP BY f.titulo
ORDER BY ingressos_vendidos DESC;

--sistema_de_cinema=# -- CONSULTA 4: quantidade de ingressos vendidos por filme
--sistema_de_cinema=# SELECT f.titulo, SUM(vi.quantidade) AS ingressos_vendidos
--sistema_de_cinema-# FROM venda_item vi
--sistema_de_cinema-# JOIN sessao se ON se.id_sessao = vi.id_sessao
--sistema_de_cinema-# JOIN filme f ON f.id_filme = se.id_filme
--sistema_de_cinema-# WHERE vi.tipo_item = 'ingresso'
--sistema_de_cinema-# GROUP BY f.titulo
--sistema_de_cinema-# ORDER BY ingressos_vendidos DESC;
--        titulo        | ingressos_vendidos
----------------------+--------------------
-- Divertida Mente 2    |                  2
-- Deadpool e Wolverine |                  1
