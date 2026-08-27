CREATE OR REPLACE PACKAGE schema.pkg_auditoria AS

-- procedure para gravar log de auditoria das tabelas    
PROCEDURE prc_grava_log(
        p_tabela          IN VARCHAR2,
        p_registro        IN NUMBER,
        p_operacao        IN VARCHAR2,
        p_campo           IN VARCHAR2,
        p_valor_anterior  IN VARCHAR2,
        p_valor_novo      IN VARCHAR2,
        p_login           IN VARCHAR2
    );
    -- procedure para gravar log de erros de qualquer objeto - package, trigger, procedure, function, etc para posterior analise
    PROCEDURE prc_log_erro(
        p_origem   IN VARCHAR2,
        p_tabela   IN VARCHAR2,
        p_registro IN NUMBER,
        p_operacao IN VARCHAR2
    );
    -- function para gravar o valor anterior e novo do campo visualizado no sistema, caso exista na tabela de configuração de campos do log
    FUNCTION fnc_descricao_valor(
        p_tabela IN VARCHAR2,
        p_campo  IN VARCHAR2,
        p_valor  IN VARCHAR2
    ) RETURN VARCHAR2;

END schema.pkg_auditoria;
/