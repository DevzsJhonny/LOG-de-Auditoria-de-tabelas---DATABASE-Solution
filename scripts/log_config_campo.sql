CREATE TABLE schema.log_config_campo (
    lgcf_sq         NUMBER
        CONSTRAINT lgcf_sq_nn NOT NULL,
    lgcf_tabela     VARCHAR2(100 CHAR)
        CONSTRAINT lgcf_tabela_nn NOT NULL,
    lgcf_campo      VARCHAR2(100 CHAR)
        CONSTRAINT lgcf_campo_nn NOT NULL,
    lgcf_tela       VARCHAR2(100 CHAR)
        CONSTRAINT lgcf_tela_nn NOT NULL,
    lgcf_descricao  VARCHAR2(400 CHAR)
        CONSTRAINT lgcf_descricao_nn NOT NULL
);
/

CREATE INDEX schema.lgcf_pk_i ON schema.log_config_campo (lgcf_tabela ASC, lgcf_campo ASC);

ALTER TABLE schema.log_config_campo 
    ADD CONSTRAINT lgcf_pk PRIMARY KEY (lgcf_tabela, lgcf_campo);
/

