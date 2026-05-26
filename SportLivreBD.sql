CREATE TABLE empresas (
  idemp INT PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  telefone VARCHAR(20),
  cnpj CHAR(18) UNIQUE NOT NULL,
  razao_social VARCHAR(100) NOT NULL
);

CREATE TABLE categorias (
  id_categoria INT PRIMARY KEY,
  tipo VARCHAR(50) NOT NULL,
  nome VARCHAR(50) NOT NULL
);

CREATE TABLE produtos (
  id_produto INT PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  preco DECIMAL(10,2) NOT NULL,
  id_empresa INT NOT NULL,
  id_categoria INT NOT NULL,
  FOREIGN KEY (id_empresa) REFERENCES empresas(idemp),
  FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
);

CREATE TABLE vendedor (
  id_vendedor INT PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  id_empresa INT NOT NULL,
  FOREIGN KEY (id_empresa) REFERENCES empresas(idemp)
);

CREATE TABLE usuario (
  id_usuario INT PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  rua VARCHAR(100),
  cidade VARCHAR(50),
  estado VARCHAR(50)
);

CREATE TABLE compras (
  id_compra INT PRIMARY KEY,
  total DECIMAL(10,2) NOT NULL,
  data_criacao DATE NOT NULL,
  id_usuario INT NOT NULL,
  FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario)
);

INSERT ALL
  INTO empresas (idemp, nome, telefone, cnpj, razao_social) VALUES (1, 'Nike', '0800-703-6453', '59.546.515/0001-34', 'Fisia Comércio de Produtos Esportivos S.A.')
  INTO empresas (idemp, nome, telefone, cnpj, razao_social) VALUES (2, 'Adidas', '0800-123-4567', '16.616.117/0001-60', 'Adidas do Brasil Ltda.')
  INTO empresas (idemp, nome, telefone, cnpj, razao_social) VALUES (3, 'Puma', '0800-789-1011', '62.974.330/0001-54', 'Puma Sports Ltda.')
SELECT * FROM dual;

INSERT ALL
  INTO categorias (id_categoria, tipo, nome) VALUES (1, 'Calçado', 'Tênis de corrida')
  INTO categorias (id_categoria, tipo, nome) VALUES (2, 'Vestuário', 'Camisetas esportivas')
  INTO categorias (id_categoria, tipo, nome) VALUES (3, 'Acessório', 'Mochilas')
SELECT * FROM dual;

INSERT ALL
  INTO produtos (id_produto, nome, preco, id_empresa, id_categoria) VALUES (1, 'Nike Air Zoom Pegasus', 599.99, 1, 1)
  INTO produtos (id_produto, nome, preco, id_empresa, id_categoria) VALUES (2, 'Adidas Ultraboost 22', 749.90, 2, 1)
  INTO produtos (id_produto, nome, preco, id_empresa, id_categoria) VALUES (3, 'Camiseta Puma DryCell', 129.99, 3, 2)
SELECT * FROM dual;

INSERT ALL
  INTO vendedor (id_vendedor, nome, id_empresa) VALUES (1, 'Carlos Eduardo', 1)
  INTO vendedor (id_vendedor, nome, id_empresa) VALUES (2, 'Fernanda Lima', 2)
  INTO vendedor (id_vendedor, nome, id_empresa) VALUES (3, 'João Silva', 3)
SELECT * FROM dual;

INSERT ALL
  INTO usuario (id_usuario, nome, rua, cidade, estado) VALUES (1, 'Lucas Almeida', 'Rua das Palmeiras, 65', 'São Paulo', 'SP')
  INTO usuario (id_usuario, nome, rua, cidade, estado) VALUES (2, 'Juliana Souza', 'Av. Central, 456', 'Rio de Janeiro', 'RJ')
  INTO usuario (id_usuario, nome, rua, cidade, estado) VALUES (3, 'Marcos Ribeiro', 'Travessa do Esporte, 789', 'Belo Horizonte', 'MG')
SELECT * FROM dual;

INSERT ALL
  INTO compras (id_compra, total, data_criacao, id_usuario) VALUES (1, 599.99, TO_DATE('2025-05-01', 'YYYY-MM-DD'), 1)
  INTO compras (id_compra, total, data_criacao, id_usuario) VALUES (2, 749.90, TO_DATE('2025-05-10', 'YYYY-MM-DD'), 2)
  INTO compras (id_compra, total, data_criacao, id_usuario) VALUES (3, 129.99, TO_DATE('2025-05-15', 'YYYY-MM-DD'), 3)
SELECT * FROM dual;
