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
| Histórico Clínico | Informações clínicas permanentes do paciente. |
| Agenda | Controle dos horários disponíveis para atendimento. |
| Consulta | Atendimento realizado entre médico e paciente. |
| Pendência | Atividades de acompanhamento originadas durante uma consulta. |
| Documento | Arquivos anexados ao prontuário do paciente. |
| Receita Digital | Vínculo entre a consulta e a prescrição emitida pelo Portal de Prescrição Digital do CFM. |
| Pagamento | Informações financeiras referentes ao atendimento. |
| Usuário | Pessoa autorizada a utilizar o sistema. |
| Perfil de Usuário | Define as permissões de acesso dos usuários. |
| Auditoria | Registro das ações realizadas no sistema. |

---

# Decisões Arquiteturais

## Paciente

A entidade **Paciente** representa exclusivamente o cadastro administrativo da pessoa atendida.

Informações clínicas permanentes serão armazenadas em uma entidade própria (**Histórico Clínico**), mantendo a separação entre dados administrativos e dados clínicos.

O paciente não pertence a um único médico.

O relacionamento entre paciente e médico ocorrerá através da entidade **Consulta**.

Não haverá exclusão física de pacientes, preservando o histórico do sistema.

---

## Histórico Clínico

O **Histórico Clínico** armazenará informações clínicas permanentes do paciente.

Campos previstos:

- antecedentes clínicos;
- antecedentes cirúrgicos;
- antecedentes familiares;
- hábitos;
- alergias.

Optou-se por uma entidade própria para manter a separação entre cadastro administrativo e informações clínicas, facilitar futuras regras de acesso e manter a organização do domínio.

Cada paciente possuirá um único Histórico Clínico.

---

## Agenda e Consulta

A **Agenda** representa os horários disponíveis para atendimento.

A **Consulta** representa o atendimento efetivamente realizado entre um paciente e um médico.

Embora normalmente seja originada a partir de um agendamento, a Consulta possui ciclo de vida próprio e, por esse motivo, foi modelada como entidade independente.

Cada consulta possuirá:

### Identificação

- médico responsável;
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

### Evolução clínica

A evolução clínica permanecerá armazenada diretamente na entidade **Consulta**.

Serão previstos os seguintes blocos:

- queixa principal;
- história da doença atual;
- exame físico;
- hipóteses diagnósticas;
- conduta;
- prescrição;
- solicitação de exames;
- orientações;
- observações;
- retorno sugerido.

Optou-se por não criar uma entidade específica para Evolução Médica, mantendo o modelo simples, aderente aos princípios KISS e YAGNI e adequado à realidade de um consultório médico.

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

A emissão das receitas ocorrerá através do **Portal de Prescrição Digital do CFM**.

O sistema não será responsável pela geração da receita.

Será armazenado apenas o vínculo entre a receita emitida e a consulta correspondente, permitindo sua rastreabilidade no prontuário.

---

## Pagamento

A entidade **Pagamento** armazenará as informações financeiras relacionadas aos atendimentos realizados.

Os detalhes da modelagem financeira serão definidos em etapa específica do projeto.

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

A modelagem da Auditoria será realizada em etapa futura.

---

# Funcionalidades Previstas para Versões Futuras

As funcionalidades abaixo já foram identificadas durante a descoberta do domínio, porém permanecerão fora do MVP.

- Cadastro de CID com pesquisa.
- Medicamentos em uso.
- Controle de vacinas.
- Resumo clínico por IA.
- Integrações adicionais.
- Evolução do prontuário.
- Outras funcionalidades que surgirem durante a evolução do sistema.

Essas funcionalidades somente serão modeladas quando houver necessidade real.

---

# Evolução do Modelo

O modelo foi elaborado seguindo os princípios:

- KISS (Keep It Simple, Stupid);
- YAGNI (You Aren't Gonna Need It).

As decisões arquitetônicas priorizam simplicidade, clareza e facilidade de manutenção.

Novas entidades somente serão adicionadas quando representarem conceitos próprios do domínio e houver necessidade comprovada durante a evolução do sistema.

O objetivo é manter um modelo enxuto, coeso e suficientemente flexível para crescer sem exigir grandes refatorações.