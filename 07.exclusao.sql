-- #region LIMPEZA DO BANCO DE DADOS
DROP TABLE IF EXISTS venda_item;
DROP TABLE IF EXISTS sessao;
DROP TABLE IF EXISTS venda;
DROP TABLE IF EXISTS salas;
DROP TABLE IF EXISTS filme;

\c postgres
DROP DATABASE IF EXISTS sistema_de_cinema;
-- #endregion
