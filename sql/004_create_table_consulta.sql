CREATE TABLE consulta (

    -- Identificação
    id_consulta BIGSERIAL PRIMARY KEY,

    -- Relacionamentos
    id_paciente BIGINT NOT NULL,
    id_usuario_medico BIGINT NOT NULL,

    -- Controle de horários
    data_hora_agendada TIMESTAMP NOT NULL,
    data_hora_inicio TIMESTAMP,
    data_hora_fim TIMESTAMP,

    -- Classificação
    tipo_consulta VARCHAR(30) NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'AGENDADA',

    -- Cancelamento
    motivo_cancelamento VARCHAR(30),

    -- Características
    encaixe BOOLEAN NOT NULL DEFAULT FALSE,

    -- Informações administrativas
    observacao_administrativa TEXT,

    -- Auditoria
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    atualizado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    -- Chaves estrangeiras
    CONSTRAINT fk_consulta_paciente
        FOREIGN KEY (id_paciente)
        REFERENCES paciente(id_paciente),
    
    CONSTRAINT fk_consulta_medico
        FOREIGN KEY (id_usuario_medico)
        REFERENCES usuario(id_usuario),

    -- Regras de validação
    CONSTRAINT chk_consulta_status
        CHECK (
            status IN (
                'AGENDADA',
                'ANDAMENTO',
                'FINALIZADA',
                'CANCELADA'
            )
        ),
    
    CONSTRAINT chk_consulta_tipo
        CHECK (
            tipo_consulta IN (
                'PRIMEIRA_CONSULTA',
                'RETORNO',
                'ACOMPANHAMENTO'
            )
        )
);