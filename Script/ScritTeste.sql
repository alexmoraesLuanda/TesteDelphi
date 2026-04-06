
 -- Criação do Banco de Dados Teste CitelSoftware
CREATE DATABASE PEDIDOS;
USE PEDIDOS;

-- 1. Tabela CLIENTES
CREATE TABLE CLIENTES (
    codigo INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    cidade VARCHAR(50),
    uf CHAR(2),
    PRIMARY KEY (codigo),
    INDEX idx_cliente_nome (nome)
);

/*

Dados de Clientes

insert into CLIENTES(codigo,nome,cidade,uf) values(1,'José da Silva Xavier','Pelotas','RS');
insert into CLIENTES(codigo,nome,cidade,uf) values(2,'Amadeu Gomes da Costa','São José dos Campos','SP');
insert into CLIENTES(codigo,nome,cidade,uf) values(3,'Laércio Donato','Rio Grande','RS');
insert into CLIENTES(codigo,nome,cidade,uf) values(4,'Silvia Maria Donati','Pedro Osório','RS');
insert into CLIENTES(codigo,nome,cidade,uf) values(5,'José Eduardo Dolabela','Camaquã','RS');
insert into CLIENTES(codigo,nome,cidade,uf) values(6,'Maria da Silva','Canaguçu','RS');
insert into CLIENTES(codigo,nome,cidade,uf) values(7,'Sérgio Comide','Santa Vitória do Palmar','RS');
insert into CLIENTES(codigo,nome,cidade,uf) values(8,'Vili da Silva Mendes','Pelotas','RS');
insert into CLIENTES(codigo,nome,cidade,uf) values(9,'Carlos Lima', 'Rio de Janeiro', 'RJ');
insert into CLIENTES(codigo,nome,cidade,uf) values(10,'Ana Paula', 'Belo Horizonte', 'MG');
insert into CLIENTES(codigo,nome,cidade,uf) values(11,'Pedro Santos', 'Salvador', 'BA');
insert into CLIENTES(codigo,nome,cidade,uf) values(12,'Lucas Alves', 'Fortaleza', 'CE');
insert into CLIENTES(codigo,nome,cidade,uf) values(13,'Ricardo Gomes', 'Recife', 'PE');
insert into CLIENTES(codigo,nome,cidade,uf) values(14,'Juliana Rocha', 'Porto Alegre', 'RS');
insert into CLIENTES(codigo,nome,cidade,uf) values(15,'Bruno Martins', 'Goiânia', 'GO');
insert into CLIENTES(codigo,nome,cidade,uf) values(16,'Patricia Melo', 'Manaus', 'AM');
insert into CLIENTES(codigo,nome,cidade,uf) values(17,'Rafael Dias', 'Belém', 'PA');
insert into CLIENTES(codigo,nome,cidade,uf) values(18,'Camila Freitas', 'Florianópolis', 'SC');
insert into CLIENTES(codigo,nome,cidade,uf) values(19,'André Teixeira', 'Vitória', 'ES');
insert into CLIENTES(codigo,nome,cidade,uf) values(20,'Marcos Vinicius', 'Natal', 'RN');

*/

-- 2. Tabela PRODUTOS
CREATE TABLE PRODUTOS (
    autoincrem INT AUTO_INCREMENT NOT NULL,
    codigo INT NOT NULL,
    descricao VARCHAR(100),
    preco_venda DECIMAL(10, 2),
    PRIMARY KEY (autoincrem),
    UNIQUE INDEX idx_produto_codigo (codigo) 
);

/*

Dados de Produtos

insert into PRODUTOS(codigo,descricao,preco_venda) values(10,'Queijo Parmezão',10.00);
insert into PRODUTOS(codigo,descricao,preco_venda) values(11,'Pão de Sal',3.00);
insert into PRODUTOS(codigo,descricao,preco_venda) values(12,'Feijão Preto',5.00);
insert into PRODUTOS(codigo,descricao,preco_venda) values(13,'Mortadela de Mesa',8.00);
insert into PRODUTOS(codigo,descricao,preco_venda) values(14,'Lata de Mel',11.00);
insert into PRODUTOS(codigo,descricao,preco_venda) values(15,'Massa Caseira',6.50);
insert into PRODUTOS(codigo,descricao,preco_venda) values(16,'Açucar Mascavo',5.00);
insert into PRODUTOS(codigo,descricao,preco_venda) values(17,'Manteiga Com Sal',12.00);
insert into PRODUTOS(codigo,descricao,preco_venda) values(18,'Massa de Tomate em lata',4.00);
insert into PRODUTOS(codigo,descricao,preco_venda) values(19,'Tomate Paulista',2.00);
insert into PRODUTOS(codigo,descricao,preco_venda) values(20,'Creme de Leite',1.50);
insert into PRODUTOS(codigo,descricao,preco_venda) values(21,'Caixa de Fósforo',10.00);
insert into PRODUTOS(codigo,descricao,preco_venda) values(22,'Óleo de Soja',11.00);
insert into PRODUTOS(codigo,descricao,preco_venda) values(23,'Coca Cola Litro',8.00);
insert into PRODUTOS(codigo,descricao,preco_venda) values(24,'Suco de Laranja',10.00);
insert into PRODUTOS(codigo,descricao,preco_venda) values(25,'Peito de Perú',8.00);
insert into PRODUTOS(codigo,descricao,preco_venda) values(26,'Sabão em Pó',10.00);
insert into PRODUTOS(codigo,descricao,preco_venda) values(27,'Limpa Vidros',5.00);
insert into PRODUTOS(codigo,descricao,preco_venda) values(28,'Vassoura ',18.00);
insert into PRODUTOS(codigo,descricao,preco_venda) values(29,'Maça Verde ',1.00);
*/

-- 3. Tabela DADOS_GERAIS_PEDIDO

CREATE TABLE DADOS_GERAIS_PEDIDO (
    numeropedido INT NOT NULL,
    data_emissao DATE NOT NULL,
    codigo_cliente INT,
    valor_total DECIMAL(10, 2),
    PRIMARY KEY (numeropedido),
    CONSTRAINT fk_pedido_cliente FOREIGN KEY (codigo_cliente) REFERENCES CLIENTES(codigo),
    INDEX idx_pedido_cliente (codigo_cliente)
);
  
-- 4. Tabela PEDIDOS_PRODUTOS
CREATE TABLE PEDIDOS_PRODUTOS (
    autoincrem INT AUTO_INCREMENT NOT NULL,
    numeropedido INT,
    codigo_produto INT,
    quantidade INT,
    vr_unitario DECIMAL(10, 2),
    PRIMARY KEY (autoincrem),
    CONSTRAINT fk_item_pedido FOREIGN KEY (numeropedido) REFERENCES DADOS_GERAIS_PEDIDO(numeropedido),
    CONSTRAINT fk_item_produto FOREIGN KEY (codigo_produto) REFERENCES PRODUTOS(codigo),
    INDEX idx_item_pedido (numeropedido),
    INDEX idx_item_produto (codigo_produto)
);
