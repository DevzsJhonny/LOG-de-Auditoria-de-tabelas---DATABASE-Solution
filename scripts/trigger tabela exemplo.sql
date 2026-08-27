CREATE OR REPLACE TRIGGER schema.trg_log_tabela_exemplo
AFTER INSERT OR UPDATE OR DELETE
ON schema.tabela_exemplo
FOR EACH ROW
BEGIN

    --------------------------------------------------------------
    -- INSERT
    --------------------------------------------------------------
    IF INSERTING THEN

        schema.pkg_auditoria.prc_grava_log(
            p_tabela         => 'TABELA_EXEMPLO',
            p_registro       => :NEW.id,
            p_operacao       => 'INSERT',
            p_campo          => NULL,
            p_valor_anterior => NULL,
            p_valor_novo     => 'Registro inserido',
            p_login          => :NEW.login_inclusao
        );

    END IF;

    --------------------------------------------------------------
    -- UPDATE
    --------------------------------------------------------------
    IF UPDATING THEN

        IF ((:OLD.campo_1 IS NULL AND :NEW.campo_1 IS NOT NULL)
            OR (:OLD.campo_1 IS NOT NULL AND :NEW.campo_1 IS NULL)
            OR (:OLD.campo_1 <> :NEW.campo_1))
        THEN
            schema.pkg_auditoria.prc_grava_log(
                p_tabela         => 'TABELA_EXEMPLO',
                p_registro       => :NEW.id,
                p_operacao       => 'UPDATE',
                p_campo          => 'CAMPO_1',
                p_valor_anterior => :OLD.campo_1,
                p_valor_novo     => :NEW.campo_1,
                p_login          => NVL(:NEW.login_alteracao, USER)
            );
        END IF;

    END IF;

    --------------------------------------------------------------
    -- DELETE
    --------------------------------------------------------------
    IF DELETING THEN

        schema.pkg_auditoria.prc_grava_log(
            p_tabela         => 'TABELA_EXEMPLO',
            p_registro       => :OLD.id,
            p_operacao       => 'DELETE',
            p_campo          => NULL,
            p_valor_anterior => 'Registro excluído',
            p_valor_novo     => NULL,
            p_login          => NVL(:OLD.login_alteracao, :OLD.login_inclusao)
        );

    END IF;

EXCEPTION
    WHEN OTHERS THEN

        schema.pkg_auditoria.prc_log_erro(
            p_origem   => 'TRG_LOG_TABELA_EXEMPLO',
            p_tabela   => 'TABELA_EXEMPLO',
            p_registro => CASE
                            WHEN INSERTING OR UPDATING THEN :NEW.id
                            ELSE :OLD.id
                          END,
            p_operacao => CASE
                            WHEN INSERTING THEN 'INSERT'
                            WHEN UPDATING THEN 'UPDATE'
                            ELSE 'DELETE'
                          END
        );

        NULL;

END;
/