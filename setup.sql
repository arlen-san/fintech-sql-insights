-- ==========================================
-- DDL: Criação da Estrutura (Schema)
-- ==========================================

CREATE TABLE Usuarios (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) UNIQUE NOT NULL,
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'Ativo'
);

CREATE TABLE Contas (
    id SERIAL PRIMARY KEY,
    usuario_id INT NOT NULL,
    saldo DECIMAL(15, 2) DEFAULT 0.00,
    limite_credito DECIMAL(15, 2) DEFAULT 0.00,
    FOREIGN KEY (usuario_id) REFERENCES Usuarios(id)
);

CREATE TABLE Transacoes (
    id SERIAL PRIMARY KEY,
    conta_origem_id INT NOT NULL,
    conta_destino_id INT NOT NULL,
    valor DECIMAL(15, 2) NOT NULL,
    data_hora TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'Aprovada',
    FOREIGN KEY (conta_origem_id) REFERENCES Contas(id),
    FOREIGN KEY (conta_destino_id) REFERENCES Contas(id)
);

-- ==========================================
-- DML: População de Dados para Testes
-- ==========================================

INSERT INTO Usuarios (nome, cpf, status) VALUES
('João Silva', '111.111.111-11', 'Ativo'),
('Maria Oliveira', '222.222.222-22', 'Ativo'),
('Carlos Santos', '333.333.333-33', 'Bloqueado'),
('Ana Costa', '444.444.444-44', 'Ativo'),
('Pedro Alves', '555.555.555-55', 'Bloqueado');

INSERT INTO Contas (usuario_id, saldo, limite_credito) VALUES
(1, 5000.00, 1000.00), (2, 12500.50, 5000.00), (3, 150.00, 0.00), (4, 3400.00, 2000.00), (5, -500.00, 500.00);

INSERT INTO Transacoes (conta_origem_id, conta_destino_id, valor, status) VALUES
(1, 2, 350.00, 'Aprovada'), (2, 4, 1500.00, 'Aprovada'), (3, 1, 500.00, 'Negada'), (4, 1, 200.00, 'Aprovada'),
(5, 2, 100.00, 'Estornada'), (1, 4, 2500.00, 'Aprovada'), (2, 3, 50.00, 'Negada'), (4, 5, 300.00, 'Aprovada');