# 003 — Modelo Relacional do Módulo Clínico

## Objetivo

Definir a modelagem relacional do módulo clínico do Sistema do Consultório de Infectologia.

Este documento detalha exclusivamente as entidades responsáveis pelo armazenamento das informações clínicas do paciente, complementando o Modelo Relacional Geral do sistema.

O objetivo é representar corretamente o domínio clínico, preservando o fluxo de trabalho do médico, a organização do prontuário e a possibilidade de evolução futura do sistema.

---

# Filosofia do Módulo Clínico

O módulo clínico foi desenvolvido seguindo um princípio fundamental:

> **O sistema deve servir ao médico, nunca o médico ao sistema.**

Todas as decisões de modelagem e interface foram tomadas buscando preservar o raciocínio clínico durante a consulta.

Para isso, foram adotados os seguintes princípios:

- separação entre contexto clínico e registro da consulta;
- contexto clínico sempre disponível durante o atendimento;
- escrita livre;
- organização por blocos;
- salvamento automático;
- auditoria das alterações;
- simplicidade (KISS);
- evolução incremental (YAGNI).

---

# Entidades do Módulo Clínico

O módulo clínico é composto pelas seguintes entidades:

- Resumo Clínico
- Evolução Clínica

---

# Resumo Clínico

## Responsabilidade

Representar o estado clínico atual conhecido do paciente.

O Resumo Clínico pertence ao paciente e não a uma consulta específica.

Seu conteúdo poderá ser atualizado sempre que necessário pelo médico.

---

## Informações armazenadas

O Resumo Clínico armazenará informações utilizadas como contexto para qualquer atendimento.

Inicialmente serão previstos os seguintes grupos:

- antecedentes clínicos;
- antecedentes cirúrgicos;
- antecedentes familiares;
- hábitos;
- alergias;
- medicamentos em uso.

Cada grupo poderá possuir múltiplos registros independentes.

Exemplo:

Alergias

- Dipirona
- Penicilina
- Metronidazol

A interface apresentará essas informações em formato de cartões editáveis, permitindo inclusão, edição e exclusão de cada registro individualmente.

---

# Evolução Clínica

## Responsabilidade

Registrar exclusivamente as informações produzidas durante uma consulta.

Cada consulta gera uma nova Evolução Clínica.

Nenhuma informação será copiada automaticamente da consulta anterior.

Cada evolução representa um registro independente do prontuário.

---

## Estrutura

A Evolução Clínica será organizada em blocos independentes.

Blocos inicialmente previstos:

- Queixa Principal;
- História da Moléstia Atual;
- Exame Físico;
- Informações Complementares;
- Hipótese Diagnóstica;
- Conduta;
- Prescrição;
- Observações.

Todos os blocos são opcionais.

O médico poderá registrar apenas as informações que considerar pertinentes ao atendimento.

---

# Relacionamentos

## Paciente e Resumo Clínico

Paciente 1 ---- 1 Resumo Clínico

Cada paciente possui um único Resumo Clínico.

---

## Paciente e Consulta

Paciente 1 ---- N Consulta

Cada paciente poderá possuir diversas consultas ao longo da vida.

---

## Consulta e Evolução Clínica

Consulta 1 ---- 1 Evolução Clínica

Cada consulta gera uma única Evolução Clínica.

---

# DER do Módulo Clínico

```mermaid
erDiagram

    PACIENTE ||--|| RESUMO_CLINICO : possui

    PACIENTE ||--o{ CONSULTA : possui

    CONSULTA ||--|| EVOLUCAO_CLINICA : gera
```

---

# Decisões Arquiteturais

## Separação entre Resumo Clínico e Evolução Clínica

O Resumo Clínico representa o contexto permanente utilizado em todas as consultas.

A Evolução Clínica representa exclusivamente o registro produzido durante um atendimento específico.

Essa separação melhora a organização do prontuário, reduz redundâncias e preserva o histórico clínico.

---

## Escrita Livre

Todos os blocos utilizarão texto livre.

Não existirão formulários extensos ou campos obrigatórios além daqueles necessários para identificação da consulta.

---

## Organização por Blocos

Cada bloco será tratado como uma unidade independente.

Essa abordagem permitirá:

- salvamento automático;
- menor risco de perda de dados;
- auditoria por bloco;
- futuras funcionalidades de Inteligência Artificial;
- maior facilidade de leitura do prontuário.

---

## Salvamento Automático

Durante o atendimento, cada bloco será salvo automaticamente conforme o médico realiza alterações.

A finalização da consulta consolidará a Evolução Clínica como registro definitivo do atendimento.

---

## Auditoria

Alterações posteriores na Evolução Clínica deverão registrar:

- usuário responsável;
- data;
- horário;
- campo alterado.

Essa rastreabilidade preserva a integridade clínica e jurídica do prontuário.

---

# Fora do Escopo do MVP

Nesta primeira versão não serão implementados:

- CID estruturado;
- CIAP;
- SNOMED CT;
- escalas clínicas;
- modelos de evolução;
- templates;
- apoio por Inteligência Artificial.

A arquitetura foi preparada para suportar essas evoluções futuramente, sem aumentar a complexidade do MVP.

---

# Considerações Finais

A modelagem do módulo clínico foi desenvolvida priorizando simplicidade, organização e aderência ao domínio da infectologia.

O modelo encontra-se preparado para evoluções futuras, como resumos automáticos, comparação entre consultas, busca por conteúdo clínico e apoio por Inteligência Artificial, mantendo o princípio KISS adotado em todo o projeto.