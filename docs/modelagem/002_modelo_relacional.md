# 002 — Modelo Relacional (MVP)

## Objetivo

Definir a estrutura de relacionamento entre as principais entidades do Sistema do Consultório antes da criação das tabelas no PostgreSQL.

Esta etapa transforma o modelo de domínio em uma visão preparada para implementação do banco de dados.

O modelo considera:

- preservação histórica dos dados clínicos;
- rastreabilidade das alterações;
- separação entre dados cadastrais e dados de atendimento;
- controle de acesso por perfil.

---

# Entidades principais

O MVP possui as seguintes entidades:

- Paciente
- Resumo Clínico
- Agenda
- Consulta
- Evolução Clínica
- Documento
- Receita
- Pagamento
- Usuário
- Perfil
- Auditoria

---

# Relacionamentos

## Paciente e Resumo Clínico

Relacionamento:

Paciente 1 ---- 1 Resumo Clínico

Regra:

- Cada paciente possui um único Resumo Clínico.
- O Resumo Clínico representa o estado clínico atual conhecido do paciente.
- Seu conteúdo poderá ser atualizado pelo médico sempre que necessário.
- O Resumo Clínico permanece disponível como contexto para todas as consultas do paciente.

---

## Paciente e Consulta

Relacionamento:

Paciente 1 ---- N Consulta

Regra:

- Uma consulta pertence obrigatoriamente a um paciente.
- Um paciente pode possuir várias consultas ao longo do tempo.
- O histórico das consultas deve ser preservado.

---

## Agenda e Consulta

Relacionamento:

Agenda 1 ---- 0..1 Consulta

Regra:

- O agendamento existe antes da consulta.
- Uma agenda pode existir sem gerar atendimento.
- A consulta possui ciclo de vida próprio.

Exemplos:

- cancelamento;
- falta do paciente;
- encaixe não realizado.

---

## Usuário e Consulta

Relacionamento:

Usuário 1 ---- N Consulta

Regra:

- Um usuário com perfil médico pode realizar várias consultas.
- A consulta registra o profissional responsável pelo atendimento.
- Não será criada uma entidade Médico no MVP.
- O médico será representado como um usuário com perfil MEDICO.

---

## Consulta e Evolução Clínica

Relacionamento:

Consulta 1 ---- 1 Evolução Clínica

Regra:

- Cada consulta possui uma única Evolução Clínica.
- A Evolução Clínica registra exclusivamente as informações produzidas durante aquele atendimento.
- Cada consulta gera uma nova evolução, preservando o histórico clínico do paciente.
- Futuramente poderá receber controle de versões e auditoria por campo.

---

## Consulta e Documento

Relacionamento:

Consulta 1 ---- N Documento

Regra:

Documentos são genéricos e podem representar:

- exames;
- imagens;
- PDFs;
- laudos.

---

## Consulta e Receita

Relacionamento:

Consulta 1 ---- N Receita

Regra:

- A receita será vinculada ao atendimento.
- A emissão será realizada pelo sistema de Prescrição Digital do CFM.
- O sistema manterá informações necessárias para rastreabilidade.

---

## Consulta e Pagamento

Relacionamento:

Consulta 1 ---- 0..1 Pagamento

Regra:

- No MVP será permitido uma consulta sem pagamento ou com pagamento.
- Futuramente poderá ser evoluído para cenários mais complexos.

Exemplos:

- retorno;
- cortesia;
- pagamento pendente.

---

## Perfil e Usuário

Relacionamento:

Perfil 1 ---- N Usuário

Regra:

Um perfil pode possuir vários usuários.

Exemplos:

- Médico;
- Recepcionista;
- Administrador;
- Técnico.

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

Exemplos:

- criação de paciente;
- alteração de evolução clínica;
- acesso a informações clínicas.

---

# DER (Diagrama Entidade Relacionamento)

```mermaid
erDiagram

    PERFIL ||--o{ USUARIO : possui

    USUARIO ||--o{ CONSULTA : realiza

    USUARIO ||--o{ AUDITORIA : registra

    PACIENTE ||--|| RESUMO_CLINICO : possui

    PACIENTE ||--o{ CONSULTA : possui

    AGENDA ||--o| CONSULTA : gera

    CONSULTA ||--|| EVOLUCAO_CLINICA : possui

    CONSULTA ||--o{ DOCUMENTO : possui

    CONSULTA ||--o{ RECEITA : possui

    CONSULTA ||--o| PAGAMENTO : possui
```