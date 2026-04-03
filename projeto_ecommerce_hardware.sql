-- =====================================================================
-- PROJETO: E-COMMERCE HARDWARE (Portfólio de Análise de Dados)
-- OBJETIVO: Estruturação de banco de dados relacional e criação de Views
-- =====================================================================

-- 1. PREPARAÇÃO DO AMBIENTE
CREATE DATABASE IF NOT EXISTS ecommerce_hardware;
USE ecommerce_hardware;

-- Limpeza de segurança (Permite rodar este script do zero sem erros)
-- A ordem importa: apagamos primeiro quem depende dos outros (View e Vendas)
DROP VIEW IF EXISTS relatorio_vendas_gerente;
DROP TABLE IF EXISTS vendas;
DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS vendedores;
DROP TABLE IF EXISTS produtos;

-- =====================================================================
-- 2. CRIANDO AS TABELAS DE CADASTRO (DIMENSÕES)
-- =====================================================================

-- Tabela de Produtos
CREATE TABLE produtos (
    id_produto INT PRIMARY KEY,
    nome_produto VARCHAR(100),
    categoria VARCHAR(50),
    preco_custo DECIMAL(10, 2)
);

INSERT INTO produtos (id_produto, nome_produto, categoria, preco_custo)
VALUES 
(101, 'Mouse Sem Fio', 'Acessório', 45.50),
(102, 'Mesa de Escritório', 'Móvel', 350.00),
(103, 'Manutenção PC', 'Serviços', 80.00),
(104, 'Teclado Mecânico', 'Acessório', 120.90);

-- Tabela de Clientes
CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY,
    nome_cliente VARCHAR(100),
    cidade VARCHAR(50),
    estado VARCHAR(2),
    segmento VARCHAR(50)
);

INSERT INTO clientes (id_cliente, nome_cliente, cidade, estado, segmento)
VALUES 
(1, 'Tech Solutions', 'São Paulo', 'SP', 'Corporativo'),
(2, 'Carlos Silva', 'Teresina', 'PI', 'Varejo'),
(3, 'Maria Oliveira', 'Rio de Janeiro', 'RJ', 'Varejo'),
(4, 'Info Store', 'Curitiba', 'PR', 'Corporativo');

-- Tabela de Vendedores
CREATE TABLE vendedores (
    id_vendedor INT PRIMARY KEY,
    nome_vendedor VARCHAR(50),
    regiao VARCHAR(50)
);

INSERT INTO vendedores (id_vendedor, nome_vendedor, regiao)
VALUES 
(1, 'Ana', 'Sul'),
(2, 'Bruno', 'Nordeste'),
(7, 'Vendedor 7', 'Sudeste');

-- =====================================================================
-- 3. CRIANDO A TABELA DE EVENTOS (FATO)
-- =====================================================================

-- Tabela de Vendas
CREATE TABLE vendas (
    id_venda VARCHAR(10) PRIMARY KEY,
    data_venda DATE,
    id_cliente INT,
    id_produto INT,
    id_vendedor INT,
    quantidade INT,
    preco_unitario DECIMAL(10,2)
);

INSERT INTO vendas (id_venda, data_venda, id_cliente, id_produto, id_vendedor, quantidade, preco_unitario)
VALUES 
('V001', '2026-01-05', 1, 103, 7, 5, 150.00),
('V002', '2026-01-12', 2, 101, 2, 2, 85.00),
('V003', '2026-01-15', 3, 102, 1, 1, 600.00),
('V004', '2026-01-20', 4, 104, 7, 10, 250.00),
('V005', '2026-01-22', 2, 103, 2, 1, 150.00),
('V006', '2026-01-25', 1, 101, 7, 20, 85.00),
('V007', '2026-01-28', 3, 104, 1, 1, 250.00);

-- =====================================================================
-- 4. CRIANDO AS VIEWS (RELATÓRIOS CONSOLIDADOS)
-- =====================================================================

CREATE OR REPLACE VIEW relatorio_vendas_gerente AS
SELECT  
    v.id_venda, 
    p.nome_produto, 
    vd.nome_vendedor, 
    v.quantidade,
    (v.quantidade * v.preco_unitario) AS faturamento_total
FROM vendas v  
INNER JOIN produtos p ON v.id_produto = p.id_produto 
LEFT JOIN vendedores vd ON v.id_vendedor = vd.id_vendedor;

-- =====================================================================
-- 5. VALIDAÇÃO FINAL
-- =====================================================================
SELECT * FROM relatorio_vendas_gerente;