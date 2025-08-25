DROP DATABASE IF EXISTS PBD_senac_2_semestre_2025;
CREATE DATABASE PBD_senac_2_semestre_2025;
USE PBD_senac_2_semestre_2025;

DROP TABLE IF EXISTS produtos; 

# Criação de Tabela - Primeiro lado 1 da cardinalidade
# Só tenho chaves primárias
CREATE TABLE produtos
( 
  id_produto int not null PRIMARY KEY,
  descricao_produto varchar(300) not null,
  embalagem varchar(300) not null,
  preco decimal (20,2) not null default '0',
  sabor varchar(300) not null
);

INSERT INTO produtos
(id_produto, descricao_produto, embalagem, preco, sabor)
VALUES
(1, 'Frescor do Verão - Uva', 'Garrafa', '8.50', 'Uva'),
(2, 'Linha Refrescante - Laranja', 'PET', '10.00', 'Laranja'),
(3, 'Festival de Sabores - Maracuja', 'Garrafa', '9.50', 'Maracuja'),
(4, 'Frescor do Verão - Laranja', 'Lata', '5.00', 'Laranja'),
(5, 'Festival de Sabores - Maracuja', 'Lata', '6.00', 'Maracuja'),
(6, 'Linha Refrescante - Manga', 'PET', '9.00', 'Manga');

SELECT embalagem, COUNT(*) as contagem
  FROM produtos 
GROUP BY embalagem;

SELECT embalagem, AVG(preco) as média 
  FROM produtos 
GROUP BY embalagem;

SELECT embalagem, MAX(preco) as Maximo, MIN(preco) as Minimo 
  FROM produtos 
GROUP BY embalagem;

SELECT embalagem, SUM(preco) as Soma 
  FROM produtos 
GROUP BY embalagem;

SELECT  SUM(preco) as Soma 
  FROM produtos;

SELECT embalagem 
  FROM produtos  
GROUP BY embalagem;