CREATE TABLE cliente (
  nome              VARCHAR(100),
  rg                VARCHAR(20) PRIMARY KEY,
  cpf               VARCHAR(20),
  contato           VARCHAR(20),
  estado_civil      VARCHAR(20),
  data_nascimento   DATE
);

INSERT INTO cliente (
  nome,
  rg,
  cpf,
  contato,
  estado_civil,
  data_nascimento
) VALUES
('Ana Beatriz Costa', '11223344', '98765432100', '11988887777', 'Solteira', '1995-03-21'),
('Pedro Henrique Lima', '22334455', '12345678900', '11997776655', 'Casado', '1988-11-12'),
('Fernanda Souza', '33445566', '98712365400', '21999998888', 'Divorciada', '1992-07-04'),
('Lucas Almeida', '44556677', '12378945600', '31988887777', 'Solteiro', '1990-01-30'),
('Mariana Oliveira', '55667788', '32165498700', '41977776666', 'Casada', '1985-09-18');

CREATE TABLE funcionario (
  nome              VARCHAR(100),
  data_nascimento   DATE,
  cpf               VARCHAR(20) PRIMARY KEY,
  rg                VARCHAR(20),
  contato           VARCHAR(20),
  estado_civil      VARCHAR(20),
  salario           INTEGER,
  carga_horaria     INTEGER,
  cargo             VARCHAR(50)
);

INSERT INTO funcionario (
  nome,
  data_nascimento,
  cpf,
  rg,
  contato,
  estado_civil,
  salario,
  carga_horaria,
  cargo
) VALUES
('João Silva', '1990-05-12', '12345678900', '99887766', '11988887777', 'Solteiro', 3500, 40, 'Analista de Sistemas'),
('Maria Oliveira', '1985-09-23', '98765432100', '11223344', '21977776666', 'Casada', 4800, 44, 'Gerente de Projetos'),
('Carlos Souza', '1993-02-14', '11122233344', '55667788', '31999998888', 'Divorciado', 2900, 36, 'Assistente Administrativo');

CREATE TABLE produto (
  id_produto    INTEGER PRIMARY KEY AUTO_INCREMENT,
  nome          TEXT,
  descricao     TEXT,
  validade      DATE,
  preco         DECIMAL(10,2),
  quantia       INTEGER,
  categoria     TEXT
);

INSERT INTO produto (nome, descricao, validade, preco, quantia, categoria) VALUES
('Caneta Azul', 'Caneta esferográfica azul', '2026-12-31', 2.50, 100, 'Papelaria'),
('Caderno 100 Folhas', 'Caderno brochura 100 folhas', '2025-12-31', 15.00, 50, 'Papelaria'),
('Mochila Escolar', 'Mochila resistente, 20L', '2030-12-31', 120.00, 20, 'Acessórios'),
('Garrafa de Água', 'Garrafa inox 500ml', '2028-06-30', 35.00, 80, 'Acessórios'),
('Lápis Preto', 'Lápis HB para escrita e desenho', '2027-12-31', 1.50, 200, 'Papelaria');

CREATE TABLE recibo (
  nota_fiscalN    INTEGER PRIMARY KEY,
  quantia         INTEGER,
  valor_total     DECIMAL(10,2),
  pagamento       DECIMAL(10,2),
  nota_fiscalT    TEXT,
  entrega         TEXT,
  produto         INTEGER,
  desconto        DECIMAL(10,2),
  rg_cliente      VARCHAR(20),  
  cpf_funcionario VARCHAR(20), 
  FOREIGN KEY (cpf_funcionario) REFERENCES funcionario(cpf),
  FOREIGN KEY (rg_cliente) REFERENCES cliente(rg),
  FOREIGN KEY (produto) REFERENCES produto(id_produto)
);

INSERT INTO recibo (
  nota_fiscalN, quantia, valor_total, pagamento, nota_fiscalT, entrega, produto, desconto, rg_cliente, cpf_funcionario
) VALUES
(1001, 10, 25.00, 25.00, 'NF-1001', 'Loja', 1, 0.00, '11223344', '12345678900'),
(1002, 2, 30.00, 30.00, 'NF-1002', 'Entrega', 4, 0.00, '22334455', '98765432100'),
(1003, 5, 75.00, 75.00, 'NF-1003', 'Loja', 2, 5.00, '33445566', '12345678900'),
(1004, 1, 120.00, 120.00, 'NF-1004', 'Entrega', 3, 0.00, '44556677', '11122233344'),
(1005, 20, 30.00, 30.00, 'NF-1005', 'Loja', 5, 2.50, '55667788', '98765432100');