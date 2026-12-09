
    -- #region LIMPEZA DO BANCO DE DADOS
        DROP TABLE IF EXISTS sessao_jogo;
        DROP TABLE IF EXISTS biblioteca;

        DROP TABLE IF EXISTS pagamento;
        DROP TABLE IF EXISTS item_compra;
        DROP TABLE IF EXISTS compra;

        DROP TABLE IF EXISTS jogo_genero;
        DROP TABLE IF EXISTS genero;
        DROP TABLE IF EXISTS jogo;

        DROP TABLE IF EXISTS usuario;
        DROP TABLE IF EXISTS desenvolvedor;

        \c postgres
        DROP DATABASE IF EXISTS projeto_final_bd01;
    -- #endregion

    -- #=========================================================#
