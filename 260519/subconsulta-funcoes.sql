-- Exercicios aula 19/05/26

--exemplo 01 - subconsulta
SELECT nome
FROM Produto
WHERE id IN (
	SELECT id_produto
	FROM Produto_Caracteristica 
	WHERE id_caracteristica = (
		SELECT id
		FROM Caracteristica
		WHERE nome = 'Sistema operacional'
		AND descricao = 'Android 12'
		)	
	);
--exemplo 02 - subconsulta
SELECT p.nome AS pNome
FROM Produto p
WHERE p.id IN (
	SELECT pc.id_produto
	FROM Produto_Caracteristica pc
	WHERE pc.id_caracteristica IN (
		SELECT c.id
		FROM Caracteristica c
		WHERE c.nome = 'Tela HD'
		)
	);
-- com inner join ao  inves de subconsulta
SELECT p.nome AS Produto, c.nome AS Caracteristca
FROM Produto p
INNER JOIN Caracteristica c
INNER JOIN Produto_Caracteristica pc
ON c.id = pc.id_caracteristica AND p.id = pc.id_produto
WHERE c.nome LIKE 'Tela HD';


--exemplo 03 - CASE
SELECT nome, tipo, preco,
	CASE 
		WHEN tipo = 'Usado' THEN preco * 0.10
		WHEN tipo = 'Promocao' THEN preco * 0.20
		WHEN tipo = 'Liquidacao' THEN preco * 0.30
		ELSE 0.00
	END AS novoDesconto 
FROM Produto;

--exemplo 04 - HAVING
SELECT l.cidade, SUM(p.preco *  e.quantidade_disponivel), COUNT(p.id)
FROM Produto p
INNER JOIN Estoque e
INNER JOIN Loja l
ON p.id = e.id_produto AND e.id_loja = l.id
GROUP BY l.cidade
HAVING COUNT(p.id) > 2;

SELECT l.cidade, SUM(p.preco *  e.quantidade_disponivel) AS total, COUNT(p.id)
FROM Produto p
INNER JOIN Estoque e
INNER JOIN Loja l
ON p.id = e.id_produto AND e.id_loja = l.id
GROUP BY l.cidade
HAVING(total) > 3000.00;

--EXERCICIOS 
--01 - Liste todos os produtos em ordem alfabética de nome.
SELECT * FROM Produto ORDER BY nome;

--02 - Liste todos os produtos em ordem decrescente de preço.
SELECT * FROM Produto ORDER BY preco DESC;

--03 - Liste a quantidade de produtos em cada categoria.
SELECT p.nome AS produto, p.categoria, SUM(e.quantidade_disponivel) AS disponivel
FROM Produto p 
INNER JOIN Estoque e
WHERE p.id = e.id_produto
GROUP BY categoria;

--04 - Liste a quantidade de produtos em cada loja, apenas para produtos com mais de 5 unidades em estoque.
SELECT p.nome, l.cidade, e.quantidade_disponivel AS estoque
FROM Produto p
INNER JOIN Estoque e
INNER JOIN Loja l
ON p.id = e.id_produto AND e.id_loja = l.id
GROUP BY l.cidade
HAVING e.quantidade_disponivel > 5;

--05 - Liste a quantidade total de produtos em estoque por categoria, em ordem decrescente de quantidade.

SELECT p.categoria, SUM(e.quantidade_disponivel) AS estoque
FROM Produto p
INNER JOIN Estoque e
ON p.id = e.id_produto
GROUP BY p.categoria

--06 - Liste as categorias de produtos com o seu respectivo preço médio, ordenado em ordem decrescente de preço médio.
SELECT categoria, AVG(preco) AS preco_medio 
FROM Produto p
GROUP BY categoria
ORDER BY preco_medio DESC


--07 - Liste o nome da loja e a quantidade média de produtos em estoque por loja, ordenados em ordem crescente de quantidade média.
SELECT l.cidade AS Loja, AVG(e.quantidade_disponivel) AS media_estoque
FROM Loja l 
INNER JOIN Estoque e
WHERE l.id = e.id_loja
GROUP BY l.cidade
ORDER BY media_estoque;

--08 - Liste as categorias de produtos junto com o número de produtos em cada categoria que têm um preço superior a 1000. Ordene os resultados em ordem decrescente pelo número de produtos em cada categoria.
SELECT p.categoria, SUM(e.quantidade_disponivel) AS estoque_total, SUM(p.preco * e.quantidade_disponivel) AS preco
FROM Produto p 
INNER JOIN Estoque e
ON p.id = e.id_produto
GROUP BY p.categoria
HAVING preco > 1000.00
ORDER BY preco DESC;

--09 - Liste as características (características) que estão associadas a pelo menos 3 produtos diferentes. Ordene as características em ordem alfabética.
SELECT c.nome AS caracteristica, SUM(id_produto) AS quantidade
FROM Caracteristica c
INNER JOIN Produto p
INNER JOIN Produto_Caracteristica pc
ON p.id = pc.id_produto AND c.id = pc.id_caracteristica
GROUP BY caracteristica
HAVING quantidade > 3
ORDER BY caracteristica;

-- PARTE 02 DOS Exercicios
--01 - Exiba o nome do produto, seu preço original e uma coluna chamada Faixa que classifique os produtos como: "Econômico" (preço < 50), "Intermediário" (entre 50 e 500) ou "Premium" (acima de 500).
SELECT nome, preco,
	CASE 
		WHEN preco < 50.00 THEN 'Econômico'
		WHEN preco < 500.00 THEN 'Intermediário'
		ELSE 'Premium'
	END AS Faixa
FROM Produto;

--02 - Liste o nome, o tipo e calcule o Preco_Final aplicando descontos dinâmicos: se for "Usado", use o percentual da coluna desconto_usados; se for "Promocao", aplique 15%; se for "Liquidacao", aplique 30%; nos demais casos, mantenha o preço original.
SELECT nome, tipo, 
	CASE
		WHEN tipo = 'Usado' THEN preco - desconto_usados
		WHEN tipo = 'Promocao' THEN preco - (preco * 0.15)
		WHEN tipo = 'Liquidacao' THEN preco - (preco * 0.30)
		ELSE preco
	END AS Preco_final
FROM Produto
ORDER BY nome;

--03 - Mostre o nome de cada produto e uma coluna Status_Estoque com a soma da quantidade disponível em todas as lojas. Classifique como: "Esgotado" (soma = 0), "Baixo" (entre 1 e 5) ou "Adequado" (acima de 5).

SELECT p.nome,
	CASE 
		WHEN SUM(e.quantidade_disponivel) = 0 THEN 'Esgotado'
		WHEN SUM(e.quantidade_disponivel) < 5 THEN 'Baixo'
		ELSE'Adequado'
	END AS status_estoque
FROM Produto p
INNER JOIN 	Estoque e
ON p.id = e.id_produto
GROUP BY p.nome;

--04 - Liste o nome e o preço dos produtos com valor acima da média de preço de todos os produtos cadastrados.
SELECT p.nome, p.preco
FROM Produto p 
WHERE preco > (
	SELECT AVG(preco)
	FROM Produto p
	);


--05 - Exiba o nome e a cidade das lojas que possuem em estoque o produto mais caro do catálogo.
SELECT l.cidade
FROM Loja l 
INNER JOIN Produto p
INNER JOIN Estoque e
ON l.id = e.id_loja AND p.id = e.id_produto
WHERE p.preco = (
	SELECT MAX(preco) 
	FROM Produto
	);

--06 - Liste os nomes dos produtos que possuem ao menos uma característica contendo a palavra "Tela" no nome, utilizando o operador IN com uma subconsulta.
SELECT nome
FROM Produto p 
WHERE p.id IN (
	SELECT pc.id_produto
	FROM Produto_Caracteristica pc
	WHERE pc.id_caracteristica IN (
		SELECT c.id
		FROM Caracteristica c
		WHERE c.nome = 'Tela'
		)
	);

--07 - Liste o nome dos produtos e a quantidade de características vinculadas a eles, filtrando apenas os produtos com mais de 2 características
SELECT p.nome AS produto, COUNT(c.id) AS quantidade_caracteristicas
FROM Produto p
INNER JOIN Produto_Caracteristica pc
INNER JOIN caracteristica c 
ON p.id = pc.id_produto AND c.id = pc.id_caracteristica
GROUP BY p.id, p.nome
HAVING COUNT(c.id) > 2;


--08 - Exiba o nome de cada loja e a soma total de itens em estoque, retornando apenas as lojas com estoque total superior a 30 unidades.
SELECT  l.nome AS loja, SUM(e.quantidade_disponivel) AS estoque_total
FROM Loja l
INNER JOIN Estoque e 
ON l.id = e.id_loja
GROUP BY l.id, l.nome
HAVING SUM(e.quantidade_disponivel) > 30;

--09 - Agrupe os produtos pelo campo tipo, exiba o tipo e o preço médio, e filtre apenas os grupos com preço médio superior a R$ 400,00.
SELECT tipo, AVG(preco) AS media
FROM produto 
GROUP BY tipo
HAVING media > 400;



