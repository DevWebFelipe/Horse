-- Tabela: Categoria
CREATE TABLE categoria (
    id BIGSERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    ativo BOOLEAN NOT NULL DEFAULT TRUE
);

-- Tabela: Grupo
CREATE TABLE grupo (
    id BIGSERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    ativo BOOLEAN NOT NULL DEFAULT TRUE
);

-- Tabela: Marca
CREATE TABLE marca (
    id BIGSERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    ativo BOOLEAN NOT NULL DEFAULT TRUE
);

-- Tabela: Produto
CREATE TABLE produto (
    id BIGSERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    codigo_barra VARCHAR(50) UNIQUE NOT NULL,
    quantidade NUMERIC(10,2) NOT NULL DEFAULT 0,
    valor NUMERIC(10,2) NOT NULL,
    id_categoria BIGINT NOT NULL REFERENCES categoria(id),
    id_grupo BIGINT NOT NULL REFERENCES grupo(id),
    id_marca BIGINT NOT NULL REFERENCES marca(id),
    ativo BOOLEAN NOT NULL DEFAULT TRUE
);

-- Tabela: Usuario
CREATE TABLE usuario (
    id BIGSERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    senha VARCHAR(200) NOT NULL,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    administrador BOOLEAN NOT NULL DEFAULT FALSE
);

-- Criar domínio para situação do pedido
CREATE DOMAIN situacao_pedido AS VARCHAR(10)
    CHECK (VALUE IN ('Aberto', 'Fechado', 'Cancelado'));

-- Tabela: Pedido
CREATE TABLE pedido (
    id BIGSERIAL PRIMARY KEY,
    id_usuario BIGINT NOT NULL REFERENCES usuario(id),
    data_hora TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    total NUMERIC(10,2) NOT NULL DEFAULT 0,
    situacao situacao_pedido NOT NULL DEFAULT 'Aberto'
);

-- Tabela: Itens do pedido
CREATE TABLE item (
    id BIGSERIAL PRIMARY KEY,
    id_pedido BIGINT NOT NULL REFERENCES pedido(id) ON DELETE CASCADE,
    id_produto BIGINT NOT NULL REFERENCES produto(id),
    quantidade NUMERIC(10,2) NOT NULL,
    valor_unitario NUMERIC(10,2) NOT NULL,
    valor_total NUMERIC(10,2) NOT NULL
);

INSERT INTO categoria (nome, ativo) VALUES
('Eletrônicos', TRUE),
('Alimentos', TRUE),
('Vestuário', TRUE),
('Limpeza', FALSE);

INSERT INTO grupo (nome, ativo) VALUES
('Smartphones', TRUE),
('Notebooks', TRUE),
('Orgânicos', TRUE),
('Roupas Masculinas', TRUE),
('Roupas Femininas', TRUE);

INSERT INTO marca (nome, ativo) VALUES
('Apple', TRUE),
('Samsung', TRUE),
('Dell', TRUE),
('Mãe Terra', TRUE),
('Nike', TRUE),
('Adidas', TRUE);

INSERT INTO produto (nome, codigo_barra, quantidade, valor, id_categoria, id_grupo, id_marca, ativo) VALUES
('iPhone 13', '7891234560011', 10, 4999.90, 1, 1, 1, TRUE),
('Galaxy S22', '7891234560022', 15, 3899.00, 1, 1, 2, TRUE),
('Notebook Dell Inspiron', '7891234560033', 5, 3500.00, 1, 2, 3, TRUE),
('Granola Mãe Terra', '7891234560044', 30, 14.99, 2, 3, 4, TRUE),
('Tênis Nike Revolution', '7891234560055', 20, 199.90, 3, 4, 5, TRUE),
('Camiseta Adidas', '7891234560066', 25, 89.90, 3, 5, 6, TRUE);

INSERT INTO usuario (nome, email, senha, ativo, administrador) VALUES
('Vinicius Sanchez', 'viniciuss.sanchez@gmail.com', '$2b$12$ewQEyHw7otQlX4E6AO/oOu4f4409ddDIlF0bJHE1wzXgHtHV2zMta', TRUE, TRUE);

INSERT INTO pedido (id_usuario, data_hora, total, situacao) VALUES
(1, NOW(), 6899.80, 'Fechado'),
(1, NOW(), 104.89, 'Aberto');

INSERT INTO item (id_pedido, id_produto, quantidade, valor_unitario, valor_total) VALUES
(1, 1, 1, 4999.90, 4999.90),
(1, 2, 1, 1899.90, 1899.90),
(2, 4, 2, 14.99, 29.98),
(2, 6, 1, 89.90, 89.90);