# Oracle Database + APEX: Solução de Auditoria de Tabelas 🛡️

[![Database](https://img.shields.io/badge/Database-Oracle-red.svg)](https://www.oracle.com/database/)
[![Oracle APEX](https://img.shields.io/badge/Platform-Oracle%20APEX-orange.svg)](https://apex.oracle.com/)

Repositório contendo a solução técnica para auditoria de dados em bancos de dados Oracle, com foco na preservação da identidade do usuário final em aplicações **Oracle APEX**.

## 📝 O Problema

O usuário final não tem nenhuma rastreabilidade das alterações de seus cadastros, e muitas vezes é importantíssimo para evitar impactos no negócio.

## 🚀 A Solução

Criação de controle pelo banco e visibilidade pelo Oracle APEX para os usuarios monitorarem.

## ✨ Funcionalidades

- **Rastreabilidade Total:** Captura o usuário real, data/hora e operação realizada.
- **Histórico de Valores:** Armazena o estado anterior (`OLD`) e o novo (`NEW`) em operações de Update.
- **Centralização:** Log estruturado em uma única tabela de auditoria para fácil consulta.
- **Modularidade:** Fácil de aplicar em qualquer tabela do seu schema.

## 📂 Estrutura do Repositório

- `scripts`: encontra-se código da tabela de log, package e view de auditoria.

## 🛠️ Como Implementar

### 1. Criar a Tabela de Auditoria
Execute o script de criação da tabela de log para centralizar os registros.

### 2. Criar o pacote de auditoria
Execute o script pkg_auditoria para centralizar a regra de negócio nela.

### 3. Criar Trigger na Tabela de Destino
Adapte o template da trigger para a tabela que deseja auditar. 
