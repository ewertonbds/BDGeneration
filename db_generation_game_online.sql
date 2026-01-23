-- =====================================================
-- ATIVIDADE 01 - GAME ONLINE
-- Generation Brasil
-- =====================================================

-- 1. Criar o banco de dados
CREATE DATABASE db_generation_game_online;
USE db_generation_game_online;

-- =====================================================
-- 2. Criar tabela tb_classes
-- (Chave Primária + pelo menos 2 atributos)
CREATE TABLE tb_classes (
    id_classe INT AUTO_INCREMENT PRIMARY KEY,
    nome_classe VARCHAR(50) NOT NULL,
    tipo_classe VARCHAR(50) NOT NULL,
    descricao VARCHAR(255)
);

-- =====================================================
-- 3. Criar tabela tb_personagens
-- (Chave Primária + 4 atributos + Foreign Key)
CREATE TABLE tb_personagens (
    id_personagem INT AUTO_INCREMENT PRIMARY KEY,
    nome_personagem VARCHAR(100) NOT NULL,
    nivel INT NOT NULL,
    ataque INT NOT NULL,
    defesa INT NOT NULL,
    id_classe INT NOT NULL,

    CONSTRAINT fk_classes
        FOREIGN KEY (id_classe)
        REFERENCES tb_classes(id_classe)
);

-- =====================================================
-- 4. Inserir 5 registros na tabela tb_classes
INSERT INTO tb_classes (nome_classe, tipo_classe, descricao) VALUES
('Guerreiro', 'Corpo a corpo', 'Alta defesa e ataque físico'),
('Mago', 'Magia', 'Ataques mágicos poderosos'),
('Arqueiro', 'Longo alcance', 'Ataques à distância'),
('Paladino', 'Suporte', 'Defesa e cura'),
('Assassino', 'Furtivo', 'Ataque rápido e crítico');

-- =====================================================
-- 5. Inserir 8 registros na tabela tb_personagens
INSERT INTO tb_personagens (nome_personagem, nivel, ataque, defesa, id_classe) VALUES
('Arthur', 12, 2500, 1800, 1),
('Merlin', 15, 3200, 1200, 2),
('Legolas', 18, 2800, 1500, 3),
('Lancelot', 10, 2300, 2000, 1),
('Robin', 14, 2600, 1400, 3),
('Ezio', 16, 3000, 1300, 5),
('Uther', 20, 2100, 2200, 4),
('Morgana', 17, 2900, 1600, 2);

-- =====================================================
-- 6. SELECT: personagens com ataque > 2000
SELECT * FROM tb_personagens
WHERE ataque > 2000;

-- =====================================================
-- 7. SELECT: personagens com defesa entre 1000 e 2000
SELECT * FROM tb_personagens
WHERE defesa BETWEEN 1000 AND 2000;

-- =====================================================
-- 8. SELECT: personagens com a letra 'C' no nome
SELECT * FROM tb_personagens
WHERE nome_personagem LIKE '%C%';

-- =====================================================
-- 9. SELECT com INNER JOIN (todas as classes)
SELECT p.nome_personagem, p.nivel, p.ataque, p.defesa, c.nome_classe
FROM tb_personagens p
INNER JOIN tb_classes c
ON p.id_classe = c.id_classe;

-- =====================================================
-- 10. SELECT com INNER JOIN filtrando classe específica
-- Exemplo: Arqueiro
SELECT p.nome_personagem, p.nivel, p.ataque, p.defesa, c.nome_classe
FROM tb_personagens p
INNER JOIN tb_classes c
ON p.id_classe = c.id_classe
WHERE c.nome_classe = 'Arqueiro';
