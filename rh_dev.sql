CREATE TABLE colaboradores (
    id_col INT AUTO_INCREMENT PRIMARY KEY,  -- Identificador único que se incrementa
    nome VARCHAR(100) NOT NULL,                -- Nome obrigatório, até 100 caracteres
    salario int(255) NOT NULL,                 -- Salario, numero inteiro
    data_cadastro DATE,                        -- Data de cadastro
    ativo BOOLEAN DEFAULT TRUE                 -- Status, padrão TRUE
);

ALTER TABLE colaboradores
MODIFY salario DECIMAL(10,2) NOT NULL;

INSERT INTO colaboradores (nome, salario, data_cadastro, ativo)
VALUES
('Debora', 3000.00, '2024-03-10', TRUE),
('Raylander', 5100.90, '2024-03-12', TRUE),
('Isaias', 3900.25, '2024-03-15', TRUE),
('Ewerton', 3500.50, '2024-10-31', TRUE),
('Larissa', 4125.50, '2024-01-31', TRUE);

SELECT *
FROM colaboradores
WHERE salario > 2000;

SELECT *
FROM colaboradores
WHERE salario < 2000;

UPDATE colaboradores
SET salario = 1500.50
WHERE id_col = 4;



