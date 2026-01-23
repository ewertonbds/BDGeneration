-- =====================================================
-- ATIVIDADE - PIZZARIA
-- Generation Brasil
-- =====================================================

-- 1. Criar o banco de dados
CREATE DATABASE db_pizzaria_legal;
USE db_pizzaria_legal;

-- =====================================================
-- 2. Criar tabela tb_categorias
-- (Chave Primária + pelo menos 2 atributos)
CREATE TABLE tb_categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome_categoria VARCHAR(50) NOT NULL,
    descricao VARCHAR(255) NOT NULL
);

-- =====================================================
-- 3. Criar tabela tb_pizzas
-- (Chave Primária + 4 atributos + Foreign Key)
CREATE TABLE tb_pizzas (
    id_pizza INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    ingredientes VARCHAR(255) NOT NULL,
    tamanho VARCHAR(20) NOT NULL,
    valor DECIMAL(6,2) NOT NULL,
    id_categoria INT NOT NULL,

    CONSTRAINT fk_categorias
        FOREIGN KEY (id_categoria)
        REFERENCES tb_categorias(id_categoria)
);

-- =====================================================
-- 4. Inserir 5 registros na tabela tb_categorias
INSERT INTO tb_categorias (nome_categoria, descricao) VALUES
('Salgada', 'Pizzas tradicionais salgadas'),
('Doce', 'Pizzas com sabores doces'),
('Vegetariana', 'Sem carne'),
('Especial', 'Sabores especiais da casa'),
('Premium', 'Ingredientes selecionados');

-- =====================================================
-- 5. Inserir 8 registros na tabela tb_pizzas
INSERT INTO tb_pizzas (nome, ingredientes, tamanho, valor, id_categoria) VALUES
('Mussarela', 'Queijo mussarela e molho de tomate', 'Média', 39.90, 1),
('Calabresa', 'Calabresa e cebola', 'Grande', 45.90, 1),
('Marguerita', 'Mussarela, tomate e manjericão', 'Média', 42.00, 3),
('Chocolate', 'Chocolate ao leite', 'Pequena', 35.00, 2),
('Romeu e Julieta', 'Goiabada e queijo', 'Média', 48.00, 2),
('Frango com Catupiry', 'Frango desfiado e catupiry', 'Grande', 52.00, 4),
('Quatro Queijos', 'Mussarela, provolone, parmesão e gorgonzola', 'Grande', 55.00, 5),
('Morango com Chocolate', 'Morango e chocolate', 'Média', 60.00, 2);

-- =====================================================
-- 6. SELECT: pizzas com valor maior que R$ 45,00
SELECT * FROM tb_pizzas
WHERE valor > 45.00;

-- =====================================================
-- 7. SELECT: pizzas com valor entre R$ 50,00 e R$ 100,00
SELECT * FROM tb_pizzas
WHERE valor BETWEEN 50.00 AND 100.00;

-- =====================================================
-- 8. SELECT: pizzas com letra 'M' no nome
SELECT * FROM tb_pizzas
WHERE nome LIKE '%M%';

-- =====================================================
-- 9. SELECT com INNER JOIN (todas as categorias)
SELECT p.nome, p.valor, p.tamanho, c.nome_categoria
FROM tb_pizzas p
INNER JOIN tb_categorias c
ON p.id_categoria = c.id_categoria;

-- =====================================================
-- 10. SELECT com INNER JOIN filtrando categoria específica
-- Exemplo: Pizzas Doces
SELECT p.nome, p.valor, p.tamanho, c.nome_categoria
FROM tb_pizzas p
INNER JOIN tb_categorias c
ON p.id_categoria = c.id_categoria
WHERE c.nome_categoria = 'Doce';
