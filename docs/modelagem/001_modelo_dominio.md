# Identificação das Entidades do Domínio

## Objetivo

Identificar as principais entidades do domínio do Sistema do Consultório de Infectologia, servindo como base para a modelagem conceitual do sistema, para a construção do modelo relacional e para a implementação da aplicação.

---

## Critérios

Uma entidade do domínio deve:

- representar um conceito relevante do negócio;
- possuir identidade própria;
- possuir ciclo de vida;
- necessitar persistência.

---

# Entidades do Domínio

Após o levantamento dos requisitos e validação das regras de negócio, foram definidas as seguintes entidades para a primeira versão (MVP) do sistema.

| Entidade | Descrição |
|----------|-----------|
| Paciente | Pessoa atendida pela médica. |
| Resumo Clínico | Estado clínico atual conhecido do paciente. |
| Agenda | Controle dos horários disponíveis para atendimento. |
| Consulta | Atendimento realizado entre médica e paciente. |
| Evolução Clínica | Registro clínico produzido durante uma consulta. |
| Pendência | Atividades de acompanhamento originadas durante uma consulta. |
| Documento | Arquivos anexados ao prontuário do paciente. |
| Receita Digital | Vínculo entre a consulta e a prescrição emitida pelo Portal de Prescrição Digital do CFM. |
| Pagamento | Informações financeiras referentes ao atendimento. |
| Usuário | Pessoa autorizada a utilizar o sistema. |
| Perfil de Usuário | Define as permissões de acesso dos usuários. |
| Auditoria | Registro das ações realizadas no sistema. |

---

# Decisões Arquiteturais

## Filosofia do Módulo Clínico

O módulo clínico foi projetado seguindo o princípio de que **o sistema deve servir ao médico, nunca o médico ao sistema**.

Para preservar o fluxo de raciocínio durante a consulta, o sistema separa claramente:

- **Resumo Clínico**, que representa o estado clínico atual conhecido do paciente;
- **Evolução Clínica**, que registra exclusivamente o atendimento realizado naquela consulta.

Essa separação melhora a organização do prontuário, facilita futuras evoluções do sistema e mantém o contexto clínico sempre disponível durante o atendimento.

---

## Paciente

A entidade **Paciente** representa exclusivamente o cadastro administrativo da pessoa atendida.

As informações clínicas do paciente serão armazenadas em uma entidade própria (**Resumo Clínico**), mantendo a separação entre dados administrativos e dados clínicos.

O paciente não pertence a uma única médica.

O relacionamento entre paciente e médica ocorrerá através da entidade **Consulta**.

Não haverá exclusão física de pacientes, preservando todo o histórico do sistema.

---

## Resumo Clínico

O **Resumo Clínico** representa o estado clínico atual conhecido do paciente.

Seu objetivo é concentrar as informações que servem de contexto para qualquer atendimento, tais como:

- antecedentes clínicos;
- antecedentes cirúrgicos;
- antecedentes familiares;
- hábitos;
- alergias;
- medicamentos em uso.

Essas informações poderão ser atualizadas pelo médico sempre que necessário, refletindo a situação clínica mais recente do paciente.

Cada paciente possuirá um único Resumo Clínico.

---

## Agenda e Consulta

A **Agenda** representa os horários disponíveis para atendimento.

A **Consulta** representa o atendimento efetivamente realizado entre um paciente e uma médica.

Embora normalmente seja originada a partir de um agendamento, a Consulta possui ciclo de vida próprio e, por esse motivo, foi modelada como entidade independente.

Cada consulta possuirá:

### Identificação

- médica responsável;
- paciente;
- data e hora;
- status do atendimento.

### Dados antropométricos

- peso;
- altura;
- IMC (calculado).

Todos os campos são opcionais.

### Sinais vitais

- pressão arterial;
- temperatura;
- frequência cardíaca;
- frequência respiratória;
- saturação de O₂.

Todos os campos são opcionais.

A Consulta representa apenas o evento administrativo e o ciclo de vida do atendimento.

---

## Evolução Clínica

A **Evolução Clínica** registra exclusivamente o atendimento realizado durante uma consulta.

Cada consulta possuirá uma única Evolução Clínica.

A evolução será organizada em blocos independentes de texto livre, permitindo:

- salvamento automático;
- auditoria por campo;
- futura utilização por ferramentas de apoio, como Inteligência Artificial.

Os blocos inicialmente previstos são:

- queixa principal;
- história da moléstia atual;
- exame físico;
- informações complementares;
- hipótese diagnóstica;
- conduta;
- prescrição;
- observações.

Todos os blocos são opcionais e poderão ser preenchidos conforme o julgamento clínico da médica.

---

## Pendência

A entidade **Pendência** representa atividades ou acompanhamentos originados durante uma consulta.

Exemplos:

- solicitar exame;
- conferir resultado;
- retorno telefônico;
- acompanhamento clínico;
- qualquer outra atividade decorrente do atendimento.

Campos previstos:

- descrição;
- status;
- observações;
- data de criação;
- data de conclusão.

Uma consulta poderá possuir nenhuma ou várias pendências.

---

## Documento

Os anexos serão tratados de forma genérica através da entidade **Documento**.

Não haverá entidades específicas para exames, imagens ou outros arquivos nesta primeira versão do sistema.

Os documentos permanecerão vinculados à consulta correspondente.

---

## Receita Digital

A emissão das receitas ocorrerá através do Portal de Prescrição Digital do CFM.

O sistema não será responsável pela geração da receita.

Será armazenado apenas o vínculo entre a receita emitida e a consulta correspondente, permitindo sua rastreabilidade no prontuário.

---

## Pagamento

A entidade **Pagamento** armazenará as informações financeiras relacionadas aos atendimentos realizados.

A modelagem financeira será detalhada em etapa específica do projeto, permitindo evolução futura para diferentes cenários de cobrança e pagamento.

---

## Usuário e Perfil de Usuário

Os usuários representam as pessoas autorizadas a utilizar o sistema.

Cada usuário possuirá um Perfil de Usuário responsável por definir suas permissões de acesso.

Inicialmente serão utilizados os perfis:

- Médico;
- Administrativo;
- Técnico.

Não haverá exclusão física de usuários.

Os registros serão apenas inativados para preservação do histórico.

---

## Auditoria

Todas as operações críticas deverão ser registradas, incluindo:

- acesso ao prontuário;
- inclusão de registros;
- alterações;
- inativações;
- upload e remoção de documentos;
- demais ações relevantes para rastreabilidade.

As alterações realizadas na Evolução Clínica deverão permitir rastreamento do:

- usuário responsável;
- data;
- horário;
- campo alterado.

---

# Funcionalidades Previstas para Versões Futuras

As funcionalidades abaixo já foram identificadas durante a descoberta do domínio, porém permanecerão fora do MVP.

- Cadastro de CID com pesquisa.
- Controle de vacinas.
- Resumo clínico por IA.
- Integrações adicionais.
- Outras funcionalidades que surgirem durante a evolução do sistema.

Essas funcionalidades somente serão modeladas quando houver necessidade real.

---

# Evolução do Modelo

O modelo foi elaborado seguindo os princípios:

- KISS (Keep It Simple, Stupid);
- YAGNI (You Aren't Gonna Need It).

As decisões arquitetônicas priorizam:

- simplicidade;
- clareza;
- facilidade de manutenção;
- aderência ao domínio clínico.

Novas entidades somente serão adicionadas quando representarem conceitos próprios do domínio e houver necessidade comprovada durante a evolução do sistema.

O objetivo é manter um modelo enxuto, coeso e suficientemente flexível para crescer sem exigir grandes refatorações.