# 002 — Modelo Relacional (MVP)

## Objetivo

Definir a estrutura de relacionamento entre as principais entidades do Sistema do Consultório antes da criação das tabelas no PostgreSQL.

Esta etapa transforma o modelo de domínio em uma visão preparada para implementação do banco de dados.

---

# Entidades principais

O MVP possui as seguintes entidades:

- Paciente
- Agenda
- Consulta
- Evolução Médica
- Documento
- Receita
- Pagamento
- Usuário
- Perfil
- Auditoria

---

# Relacionamentos

## Paciente e Consulta

Um paciente pode possuir várias consultas.

Relacionamento:

Paciente 1 ---- N Consulta

Regra:

- Uma consulta pertence obrigatoriamente a um paciente.
- Um paciente pode ter várias consultas ao longo do tempo.

---

## Agenda e Consulta

Um horário da agenda pode ou não gerar uma consulta.

Relacionamento:

Agenda 1 ---- 0..1 Consulta

Regra:

- O agendamento existe antes da consulta.
- A consulta possui ciclo de vida próprio.

---

## Consulta e Evolução Médica

Relacionamento:

Agenda 1 ---- 0..1 Consulta


Regra:

- O agendamento existe antes da consulta.
- A consulta possui ciclo de vida próprio.

---

## Consulta e Evolução Médica

Relacionamento:

Consulta 1 ---- 1 Evolução Médica


Regra:

- Cada consulta possui sua evolução médica.
- Futuramente poderá receber controle de versões.

---

## Consulta e Documento

Relacionamento:

Consulta 1 ---- N Documento


Regra:

Documentos são genéricos e podem representar:

- exames;
- imagens;
- PDFs;
- anexos.

---

## Consulta e Receita

Relacionamento:

Consulta 1 ---- N Receita


Regra:

- A receita será vinculada ao atendimento.
- A emissão será realizada pelo sistema de Prescrição Digital do CFM.

---

## Consulta e Pagamento

Relacionamento:


Regra:

- No MVP será mantido um pagamento por consulta.
- Caso surja necessidade futura, poderá ser evoluído.

---

## Perfil e Usuário

Relacionamento:

Perfil 1 ---- N Usuário


Regra:

Exemplos:

- Médico;
- Recepcionista;
- Administrador.

---

## Usuário e Auditoria

Relacionamento:

Usuário 1 ---- N Auditoria


Regra:

A auditoria registra:

- usuário responsável;
- ação realizada;
- entidade afetada;
- data e hora.

---

# DER (Diagrama Entidade Relacionamento)

```mermaid
erDiagram

    PERFIL ||--o{ USUARIO : possui

    USUARIO ||--o{ AUDITORIA : realiza

    PACIENTE ||--o{ CONSULTA : possui

    AGENDA ||--o| CONSULTA : gera

    CONSULTA ||--|| EVOLUCAO_MEDICA : possui

    CONSULTA ||--o{ DOCUMENTO : possui

    CONSULTA ||--o{ RECEITA : possui

    CONSULTA ||--|| PAGAMENTO : possui

    