--Atividade AULA 05/05/26

--EXERCICIOS 01 (SELECT na mesma tabela)
--nesse primeiro modelo assim o sistema só encontra se for colocado exatamente Eletronico
--01 - Selecione o nome e a descrição de todos os produtos na categoria "Eletrônico"
SELECT nome, descricao FROM Produto WHERE categoria = "Eletronico";

--nesse funciona melhor pois mesmo que a pessoa digite eletro, ou eletroni
SELECT nome, descricao FROM Produto WHERE categoria LIKE "Eletronico";

--02 - Selecione o nome e o tipo dos produtos com um preço superior a R$1000
SELECT nome, tipo FROM Produto WHERE preco > 1000,00;

--03 - Selecione o nome, a categoria e a data de lançamento dos produtos lançados em 2023
SELECT nome, categoria, data_lancamento FROM Produto WHERE data_lancamento LIKE "2023%"; 

--04 - Selecione o nome e a descrição de todos os produtos que têm a palavra "Smartphone" em seu nome
SELECT nome, descricao FROM Produto WHERE nome LIKE "%Smartphone%"; 

--05 - Selecione o nome e a categoria de todos os produtos que pertençam à categoria de "Eletrônico" ou "Telefonia"
SELECT nome, categoria FROM Produto WHERE categoria LIKE "Eletronico" OR categoria LIKE "Telefonia";

--06 - Selecione o nome e a descrição de todos os produtos que tenham a descrição que contenha a palavra "profissional"
SELECT nome, descricao FROM Produto WHERE descricao LIKE "%profissional%"; 

--07 -  Selecione o nome e a descrição de produtos que começam com a letra "C"
SELECT nome, descricao FROM Produto WHERE nome LIKE "c%";

--08 -  Selecione o nome e a categoria de produtos que terminam com a palavra "Premium"
SELECT nome, categoria FROM Produto WHERE nome LIKE "%Premium";

--09 - Selecione o nome e a descrição de produtos cujas descrições contenham a palavra "alta" e tenham mais de 900 no preço
SELECT nome, descricao FROM Produto WHERE descricao LIKE "%alta%" AND preco > 900;

--10 -Selecione o nome e a descrição de produtos que contenham a palavra "smartphone" ou "notebook" em seus nomes
SELECT nome, descricao FROM Produto WHERE nome LIKE "%smartphone%" OR nome LIKE "%notebook%";

--EXERCICIOS 02 (Juntando mais de uma tabela)
--01 - Selecione o nome do produto e a descrição do produto para todos os produtos que estão em estoque na ‘Amazon(as)’ de São Paulo

SELECT p.nome, p.descricao 
FROM Produto AS p 
INNER JOIN Estoque AS e 
INNER JOIN Loja as l 
ON p.id = e.id_produto
AND l.id = e.id_loja
WHERE l.cidade LIKE "Sao Paulo";

--02 - Selecione o nome do produto e a descrição da característica para todos os produtos que têm características associadas a eles
SELECT p.nome, c.descricao
FROM Produto AS p
INNER JOIN Produto_Caracteristica AS pc
INNER JOIN Caracteristica AS c
ON p.id = pc.id_produto
AND c.id = pc.id_caracteristica;

--03 - Selecione o nome da loja, a cidade e o número de produtos em estoque para as lojas
SELECT l.nome, l.cidade, e.quantidade_disponivel
FROM loja AS l
INNER JOIN estoque AS e
ON l.id = e.id_loja;

--04 -  Selecione o nome do produto e sua descrição para produtos com mais de 10 unidades em estoque em qualquer loja
SELECT p.nome, p.descricao
FROM Produto AS p 
INNER JOIN Estoque AS e 
ON p.id = e.id_produto
WHERE quantidade_disponivel > 10;

--05 - Selecione o nome do produto, a quantidade disponível em estoque e a cidade da loja para produtos em estoque em ‘Salvador’
SELECT p.nome, e.quantidade_disponivel, l.cidade
FROM Produto AS p 
INNER JOIN Estoque AS e
INNER JOIN Loja AS l
ON p.id = e.id_produto
WHERE l.cidade LIKE "Salvador";

--06 - Selecione o nome do produto e a descrição para produtos com a característica ‘Tela HD’
SELECT p.nome, p.descricao 
FROM Produto AS p
INNER JOIN Caracteristica AS c 
INNER JOIN Produto_caracteristica AS pc 
ON p.id = pc.id_produto
AND c.id = pc.id_caracteristica
WHERE c.nome LIKE "Tela HD";

--07 - Selecione o nome do produto, o tipo e o preço para produtos com preço superior a R$ 1000 que estão em estoque

SELECT p.nome, p.tipo, p.preco
FROM Produto AS p 
INNER JOIN Estoque AS e
ON p.id = e.id_produto
WHERE e.quantidade_disponivel > 0 AND p.preco > 1000;

