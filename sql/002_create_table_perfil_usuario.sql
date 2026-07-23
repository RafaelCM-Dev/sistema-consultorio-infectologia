CREATE TABLE perfil_usuario (
    id_perfil_usuario BIGSERIAL PRIMARY KEY,
    codigo VARCHAR(30) NOT NULL UNIQUE,
    descricao VARCHAR(100) NOT NULL
);

INSERT INTO perfil_usuario (
    codigo, descricao
)
VALUES
    ('MEDICO', 'Médico'),
    ('ADMINISTRATIVO', 'Administrativo'),
    ('TECNICO', 'Técnico');