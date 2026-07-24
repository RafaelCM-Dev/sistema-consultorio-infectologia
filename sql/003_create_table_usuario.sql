-- ============================================================
-- Tabela: usuario
-- Objetivo: Armazenar usuários que possuem acesso ao sistema.
-- Relacionamento: usuario pertence a um perfil_usuario.
-- ============================================================

CREATE TABLE usuario (
    id_usuario BIGSERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    senha_hash VARCHAR(255) NOT NULL,
    id_perfil_usuario BIGINT NOT NULL,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    atualizado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT fk_usuario_perfil
        FOREIGN KEY (id_perfil_usuario)
        REFERENCES perfil_usuario(id_perfil_usuario)
);