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

CREATE TABLE schema.log_config_tela (
    lgtl_sq             NUMBER
        CONSTRAINT lgtl_sq_nn NOT NULL,
    lgtl_tabela         VARCHAR2(100 CHAR)
        CONSTRAINT lgtl_tabela_nn NOT NULL,
    lgtl_nome           VARCHAR2(200 CHAR)
        CONSTRAINT lgtl_nome_nn NOT NULL,
    lgtl_login_inclusao VARCHAR2(120 CHAR),
    lgtl_dt_hr_inclusao DATE DEFAULT SYSDATE,
    CONSTRAINT pk_log_config_tela PRIMARY KEY (lgtl_sq),
    CONSTRAINT uk_log_config_tela UNIQUE (lgtl_tabela)
);
/