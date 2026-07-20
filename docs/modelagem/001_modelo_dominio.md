# Identificação das Entidades do Domínio

## Objetivo

Identificar as principais entidades do domínio do Sistema do Consultório de Infectologia, servindo como base para a modelagem do banco de dados e para a implementação da aplicação.

---

## Critérios

Uma entidade do domínio deve:

- representar um conceito relevante do negócio;
- possuir identidade própria;
- possuir ciclo de vida;
- necessitar persistência.

---

# Entidades do domínio

Após o levantamento dos requisitos e validação das regras de negócio, foram definidas as seguintes entidades para a primeira versão (MVP) do sistema.

| Entidade | Descrição |
|----------|-----------|
| Paciente | Pessoa atendida pela médica. |
| Agenda | Controle dos horários disponíveis para atendimento. |
| Consulta | Atendimento realizado para um paciente. |
| Evolução Médica | Registro clínico produzido durante uma consulta. |
| Documento | Arquivos anexados ao prontuário do paciente. |
| Receita | Registro da prescrição médica emitida através do Portal de Prescrição Digital do CFM. |
| Pagamento | Informações financeiras referentes ao atendimento. |
| Usuário | Pessoa autorizada a utilizar o sistema. |
| Perfil | Define as permissões de acesso dos usuários. |
| Auditoria | Registro das ações realizadas no sistema. |

---

# Decisões Arquiteturais

## Agenda e Consulta

A Agenda representa os horários disponíveis para atendimento.

A Consulta representa o atendimento realizado e deriva de um agendamento, porém possui ciclo de vida próprio.

Por esse motivo, ambas foram modeladas como entidades distintas.

---

## Evolução Médica

Cada consulta possuirá uma única evolução médica visível ao usuário.

Alterações posteriores poderão gerar novas versões para fins de auditoria, mantendo apenas a versão mais recente como padrão para visualização.

---

## Documento

Os anexos serão tratados de forma genérica através da entidade Documento.

Não haverá entidades específicas para exames, imagens ou outros arquivos nesta primeira versão do sistema.

---

## Receita

A emissão da receita ocorrerá através do Portal de Prescrição Digital do CFM.

O sistema armazenará apenas o vínculo da receita ao prontuário da consulta.

---

## Auditoria

Todas as operações críticas deverão ser registradas, incluindo:

- acesso ao prontuário;
- inclusão de registros;
- alterações;
- exclusões lógicas;
- upload e remoção de documentos;
- demais ações relevantes para rastreabilidade.

---

## Evolução do Modelo

O modelo foi elaborado seguindo os princípios KISS e YAGNI.

Novas entidades somente serão adicionadas quando surgirem necessidades reais durante a evolução do sistema.

O objetivo é manter o domínio simples, coeso e de fácil manutenção.