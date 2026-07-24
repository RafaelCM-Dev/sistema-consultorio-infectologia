# Requisitos do Sistema

## 1. Objetivo

Este documento descreve os requisitos do Sistema do Consultório de Infectologia, com base nas necessidades identificadas durante a descoberta do domínio.

## 2. Perfis de usuário

O sistema possuirá inicialmente os seguintes perfis:

* **Recepcionista:** responsável pela agenda e pelos dados administrativos dos pacientes.
* **Médico:** responsável pelos atendimentos e pelas informações clínicas.
* **Administrador técnico:** responsável pela manutenção do sistema, sem acesso irrestrito aos dados clínicos reais.

## 3. Requisitos funcionais

### 3.1 Pacientes

#### RF001 — Cadastrar paciente

O sistema deve permitir o cadastro de pacientes com seus dados básicos de identificação e contato.

#### RF002 — Consultar pacientes

O sistema deve permitir a busca e a visualização dos pacientes cadastrados.

#### RF003 — Editar cadastro do paciente

O sistema deve permitir a atualização dos dados básicos de identificação e contato do paciente.

#### RF004 — Inativar paciente

O sistema deve permitir a inativação de pacientes, preservando os dados e o histórico existente.

## 4. Requisitos não funcionais

Os requisitos não funcionais serão documentados conforme forem identificados e validados durante o desenvolvimento do projeto.

## 5. Regras de negócio

As regras de negócio serão documentadas à medida que forem identificadas e validadas com a especialista do domínio.

## 6. Rastreabilidade

Os requisitos deste documento têm origem no arquivo:

`docs/descoberta-dominio/001_registro_descoberta_dominio.md`

## 7. Status da Implementação do Banco de Dados

### Entidades implementadas

- `paciente`
- `perfil_usuario`

### Dados estruturais

A entidade `perfil_usuario` possui carga inicial (seed data) executada automaticamente pelo script de criação da tabela.

Os seguintes perfis são inseridos durante a instalação do banco:

- MEDICO
- ADMINISTRATIVO
- TECNICO

Esses registros são considerados dados estruturais do sistema e são necessários para o funcionamento do controle de acesso e das permissões dos usuários.

## Status da Implementação do Banco de Dados

Entidades implementadas:
- paciente
- perfil_usuario
- usuario

Relacionamentos implementados:
- usuario pertence a um perfil_usuario.

Dados estruturais:
- Seed data do perfil_usuario documentada.