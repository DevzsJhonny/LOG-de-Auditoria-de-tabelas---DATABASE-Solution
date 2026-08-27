CREATE TABLE schema.log_auditoria (
    lgau_sq             NUMBER GENERATED ALWAYS AS IDENTITY
        CONSTRAINT lgau_sq_nn NOT NULL,
    lgau_tabela         VARCHAR2(100 CHAR)
        CONSTRAINT lgau_tabela_nn NOT NULL,
    lgau_chave_registro NUMBER
        CONSTRAINT lgau_chave_registro_nn NOT NULL,
    lgau_operacao       VARCHAR2(10 CHAR)
        CONSTRAINT lgau_operacao_nn NOT NULL,
    lgau_campo          VARCHAR2(100 CHAR),
    lgau_valor_anterior VARCHAR2(4000 CHAR),
    lgau_valor_novo     VARCHAR2(4000 CHAR),
    lgau_login          VARCHAR2(120 CHAR),
    lgau_data           DATE DEFAULT SYSDATE
);
/

CREATE INDEX schema.lgau_tabela_i ON schema.log_auditoria (lgau_tabela ASC);
CREATE INDEX schema.lgau_chave_i  ON schema.log_auditoria (lgau_chave_registro ASC);
CREATE INDEX schema.lgau_data_i    ON schema.log_auditoria (lgau_data ASC);

ALTER TABLE schema.log_auditoria
    ADD CONSTRAINT lgau_pk PRIMARY KEY (lgau_sq);
/