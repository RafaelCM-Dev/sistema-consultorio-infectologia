CREATE TABLE paciente (
    id SERIAL PRIMARY KEY,

    cpf VARCHAR(11) UNIQUE,

    nome_completo VARCHAR(100) NOT NULL,
    nome_social VARCHAR(100),

    data_nascimento DATE NOT NULL,

    telefone VARCHAR(20),
    email VARCHAR(100) UNIQUE,

    logradouro VARCHAR(100),
    numero VARCHAR(10),
    complemento VARCHAR(50),
    bairro VARCHAR(50),
    cidade VARCHAR(50),
    estado VARCHAR(2),

    ativo BOOLEAN DEFAULT TRUE,

    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    atualizado_em TIMESTAMP
);