# Registro de Descoberta do Domínio 001

**Status:** Versão 1.0

**Data:** 07/07/2026

**Módulo:** [CONSULTÓRIO] 02 — Levantamento de Requisitos

---

## Contexto

Este documento corresponde ao primeiro processo de descoberta do domínio realizado durante o desenvolvimento do Sistema do Consultório de Infectologia.

Seu propósito é compreender o funcionamento real do consultório antes da definição de requisitos, regras de negócio ou decisões de implementação, reduzindo interpretações incorretas sobre o processo de atendimento.

---

## Objetivo

Este documento registra as descobertas obtidas durante a compreensão do domínio do consultório de infectologia.

As informações aqui documentadas servirão de base para a definição dos requisitos, regras de negócio, modelagem de dados e decisões de arquitetura do sistema.

---

## Escopo

Este registro contempla as descobertas relacionadas ao fluxo clínico inicial do consultório, abrangendo a primeira consulta, consultas de retorno, documentos clínicos e gestão de exames.

Aspectos administrativos, financeiros, agenda, recepção, controle de usuários e demais funcionalidades do sistema não fazem parte deste documento e serão tratados em registros específicos de descoberta do domínio.

---

## Fonte das Informações

As informações registradas neste documento foram obtidas por meio de levantamento realizado junto à médica infectologista, futura usuária do sistema e especialista no domínio clínico representado pelo software.

As descobertas documentadas refletem o fluxo atual de atendimento do consultório e constituem a principal referência para a definição das regras de negócio e dos requisitos do sistema.

---

# Descobertas do Domínio

## Fluxo da Primeira Consulta

O atendimento clínico inicia-se pela identificação da queixa principal do paciente, permitindo compreender o motivo que o levou ao consultório.

Na sequência, é realizada a história da doença atual, responsável por contextualizar o problema apresentado.

Somente após essa etapa são registrados os antecedentes pessoais, incluindo comorbidades, medicações em uso, alergias, hábitos de vida e histórico de exposições relevantes.

---

## Antecedentes Pessoais

Os antecedentes pessoais fornecem o contexto clínico necessário para apoiar a avaliação médica e orientar a tomada de decisão.

Esse conjunto de informações contempla, entre outros aspectos, comorbidades, alergias, medicações em uso, hábitos de vida e histórico de exposições relevantes.

Informações como viagens recentes, contato com pessoas doentes e uso prévio de antimicrobianos fazem parte do histórico de exposições do paciente.

---

## Consultas de Retorno

Cada atendimento gera um novo registro clínico vinculado ao paciente, preservando integralmente o histórico das consultas anteriores.

Cada consulta reúne todas as informações produzidas naquele atendimento, incluindo queixas, evolução clínica, exames, condutas, medicamentos prescritos e demais registros realizados durante a consulta.

As consultas anteriores permanecem disponíveis para consulta individual, permitindo acesso rápido ao histórico completo do paciente.

Cada atendimento constitui uma unidade independente de registro clínico, preservando a rastreabilidade da evolução do paciente ao longo do tempo.

---

## Documentos Clínicos

Durante o atendimento podem ser emitidos diferentes documentos assistenciais, conforme a necessidade clínica de cada paciente.

Foram identificados como documentos de uso frequente:

- Receita simples;
- Receituário de controle especial;
- Solicitação de exames;
- Relatório médico;
- Atestado médico;
- Atestado de comparecimento.

A emissão desses documentos faz parte do fluxo natural de atendimento e deverá ser considerada nas próximas etapas do projeto.

---

## Gestão de Exames

Os exames apresentados pelo paciente fazem parte do histórico clínico e devem permanecer disponíveis durante todo o acompanhamento.

Foi identificada a necessidade de organizar os exames cronologicamente, compondo o histórico do paciente, bem como vinculá-los às consultas em que foram utilizados como apoio à decisão clínica.

Também foi identificada a necessidade de anexar documentos digitais, como arquivos PDF e imagens, permitindo sua visualização de forma independente do prontuário, inclusive em janelas separadas ou monitores secundários durante a consulta.

**Observação:** A organização definitiva dos exames será validada junto à especialista do domínio antes da modelagem do banco de dados.

---

## Oportunidades Identificadas

O levantamento permitiu identificar oportunidades para otimizar o fluxo de atendimento e reduzir o tempo gasto com atividades operacionais durante a consulta.

As principais oportunidades observadas foram:

- Disponibilização de formulário de pré-consulta para preenchimento antecipado pelo paciente.
- Organização automática das informações previamente fornecidas pelo paciente antes da consulta.
- Geração futura de resumo clínico utilizando Inteligência Artificial para apoiar a revisão do histórico do paciente.
- Organização do histórico de exames com acesso rápido aos documentos anexados.
- Visualização independente de exames digitais durante o atendimento.

Essas oportunidades não fazem parte do escopo inicial do sistema (MVP), porém deverão ser consideradas durante sua evolução.

---

## Dúvidas para Validação

As questões abaixo deverão ser validadas junto à especialista antes de serem transformadas em requisitos do sistema.

1. O histórico de exposições pertence ao cadastro permanente do paciente ou deve ser registrado individualmente em cada consulta?

2. Durante uma consulta de retorno, existe alguma informação da consulta anterior que deve ser reaproveitada automaticamente pelo sistema?

3. Os exames devem estar obrigatoriamente vinculados a uma consulta específica ou também podem compor o histórico geral do paciente?

---

## Impactos Identificados no Projeto

As descobertas realizadas neste levantamento influenciam diretamente as próximas etapas do desenvolvimento.

Os principais impactos identificados são:

- A estrutura do prontuário deverá representar fielmente o fluxo clínico do consultório.
- O histórico completo de consultas deverá ser preservado.
- A modelagem deverá contemplar antecedentes pessoais, consultas, documentos e exames.
- A estrutura dos dados deverá permitir futuras funcionalidades, como formulários de pré-consulta e utilização de Inteligência Artificial.
- A modelagem deverá priorizar dados estruturados sempre que possível, permitindo futuras funcionalidades de busca, histórico e IA.
- As decisões de modelagem e implementação deverão ser fundamentadas nas descobertas do domínio e validadas junto à especialista sempre que envolverem regras clínicas.

---

## Próximos Passos

As descobertas registradas neste documento servirão como base para a elaboração dos requisitos funcionais, requisitos não funcionais, regras de negócio e modelagem inicial do sistema.

As dúvidas registradas deverão ser validadas junto à especialista antes da implementação das funcionalidades relacionadas.

---

## Histórico de Revisões

| Versão | Data | Alteração | Motivo |
|---------|------|-----------|--------|
|1.0|07/07/2026|Criação do documento.|Primeiro levantamento de descoberta do domínio do consultório.|