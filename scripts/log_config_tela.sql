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