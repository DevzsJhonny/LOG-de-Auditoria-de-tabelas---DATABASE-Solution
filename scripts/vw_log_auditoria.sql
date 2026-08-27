CREATE OR REPLACE VIEW NEGOCIO.VW_LOG_AUDITORIA AS
SELECT DISTINCT
    LGAU_SQ,
    LGAU_TABELA,
    LGAU_CHAVE_REGISTRO,
    LGAU_OPERACAO,
    LGAU_CAMPO AS campo_tabela,
    LGCF.LGCF_DESCRICAO AS campo_sistema,
    NVL(LGTL.LGTL_NOME, LGCF.LGCF_TELA) AS tela_sistema,
    PKG_AUDITORIA.FNC_DESCRICAO_VALOR(
        LGAU.lgau_tabela,
        LGAU.lgau_campo,
        LGAU.lgau_valor_anterior
    ) valor_anterior,
    PKG_AUDITORIA.FNC_DESCRICAO_VALOR(
        LGAU.lgau_tabela,
        LGAU.lgau_campo,
        LGAU.lgau_valor_novo
    ) valor_novo,
    LGAU_LOGIN,
    LGAU_DATA,

    CASE

        WHEN LGAU_OPERACAO = 'INSERT' THEN
        LGAU_LOGIN
        || ' incluiu um novo registro na tela '
        || LGTL_NOME
        || ' - registro (ID='
        || LGAU_CHAVE_REGISTRO
        || ') em '
        || TO_CHAR(LGAU_DATA,'DD/MM/YYYY')
        || ' às '
        || TO_CHAR(LGAU_DATA,'HH24:MI:SS')

        WHEN LGAU_OPERACAO = 'UPDATE' THEN
            LGAU_LOGIN
            || ' alterou o campo '
            || NVL(lgcf.lgcf_descricao, lgau.lgau_campo)
            || ' na tela '
            || LGCF_TELA
            || ' no registro (ID='
            || LGAU_CHAVE_REGISTRO
            || ') em '
            || TO_CHAR(LGAU_DATA,'DD/MM/YYYY')
            || ' às '
            || TO_CHAR(LGAU_DATA,'HH24:MI:SS')

        WHEN LGAU_OPERACAO = 'DELETE' THEN
        LGAU_LOGIN
        || ' excluiu um registro da tela '
        || LGTL_NOME
        || ' - registro (ID='
        || LGAU_CHAVE_REGISTRO
        || ') em '
        || TO_CHAR(LGAU_DATA,'DD/MM/YYYY')
        || ' às '
        || TO_CHAR(LGAU_DATA,'HH24:MI:SS')

        ELSE NULL
    END AS EVENTO

FROM LOG_AUDITORIA lgau
LEFT JOIN log_config_campo lgcf
      ON lgcf.lgcf_tabela  = lgau.lgau_tabela
      AND lgcf.lgcf_campo  = lgau.lgau_campo
LEFT JOIN log_config_tela lgtl
      ON lgtl.lgtl_tabela  = lgau.lgau_tabela;

/