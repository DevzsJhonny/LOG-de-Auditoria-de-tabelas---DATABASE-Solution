CREATE OR REPLACE PACKAGE BODY schema.pkg_auditoria AS

PROCEDURE prc_grava_log(
    p_tabela          IN VARCHAR2,
    p_registro        IN NUMBER,
    p_operacao        IN VARCHAR2,
    p_campo           IN VARCHAR2,
    p_valor_anterior  IN VARCHAR2,
    p_valor_novo      IN VARCHAR2,
    p_login           IN VARCHAR2
) IS
BEGIN

    INSERT INTO schema.log_auditoria (
        lgau_tabela,
        lgau_chave_registro,
        lgau_operacao,
        lgau_campo,
        lgau_valor_anterior,
        lgau_valor_novo,
        lgau_login,
        lgau_data
    )
    VALUES (
        p_tabela,
        p_registro,
        p_operacao,
        p_campo,
        p_valor_anterior,
        p_valor_novo,
        p_login,
        SYSDATE
    );

END prc_grava_log;

PROCEDURE prc_log_erro(
    p_origem   IN VARCHAR2,
    p_tabela   IN VARCHAR2,
    p_registro IN NUMBER,
    p_operacao IN VARCHAR2
) IS
    PRAGMA AUTONOMOUS_TRANSACTION;
    l_erro        VARCHAR2(4000);
    l_error_stack VARCHAR2(32767);
    l_backtrace   VARCHAR2(32767);
    l_call_stack  VARCHAR2(32767);
BEGIN
    l_erro        := SUBSTR(SQLERRM, 1, 4000);
    l_error_stack := DBMS_UTILITY.FORMAT_ERROR_STACK;
    l_backtrace   := DBMS_UTILITY.FORMAT_ERROR_BACKTRACE;
    l_call_stack  := DBMS_UTILITY.FORMAT_CALL_STACK;
-- caso queira monitorar erros no pkg, criem uma tabela como essa abaixo, ela registrará todos os erros
    INSERT INTO schema.log_erro (
        loge_data,
        loge_origem,
        loge_tabela,
        loge_registro,
        loge_operacao,
        loge_erro,
        loge_error_stack,
        loge_backtrace,
        loge_call_stack
    )
    VALUES (
        SYSDATE,
        p_origem,
        p_tabela,
        p_registro,
        p_operacao,
        l_erro,
        l_error_stack,
        l_backtrace,
        l_call_stack
    );

    COMMIT;

EXCEPTION
    WHEN OTHERS THEN
        NULL;
END prc_log_erro;

-- vou utilizar uma tabela de exemplo que tem FK com outras tabelas, e como ficaria a implementação nesse tipo
FUNCTION fnc_descricao_valor(
    p_tabela IN VARCHAR2,
    p_campo  IN VARCHAR2,
    p_valor  IN VARCHAR2
) RETURN VARCHAR2
IS
    l_descricao VARCHAR2(4000);
BEGIN
    IF p_valor IS NULL THEN
        RETURN NULL;
    END IF;

    --------------------------------------------------------------
    -- Pegar o valor real das FK's para apresentar ao usuario
    --------------------------------------------------------------
    IF p_tabela = 'TABELA_FATURAMENTO' THEN
    
    
    CASE p_campo

        WHEN 'FAT_PROD_SQ'  THEN -- FK com tabela PRODUTO

        BEGIN 

         SELECT p.prod_nome
          INTO l_descricao
          FROM cad_produto p
        WHERE p.prod_sq = TO_NUMBER(p_valor);
            RETURN l_descricao;

        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RETURN p_valor;
        END;

        WHEN 'FAT_TIPO_LANCAMENTO_SQ'  THEN 
-- FK com tabela TIPO LANCAMENTO

        BEGIN

         SELECT ta.tpla_desc
          INTO l_descricao
          FROM tipo_lancamento tl
        WHERE tl.tipo_lancamento_sq = TO_NUMBER(p_valor);
            RETURN l_descricao;

        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RETURN p_valor;
        END;

    ELSE
        RETURN p_valor;

    END CASE;
    END IF;

    --------------------------------------------------------------
    -- Não encontrou regra
    --------------------------------------------------------------

    RETURN p_valor;
END fnc_descricao_valor;

END schema.pkg_auditoria;
/