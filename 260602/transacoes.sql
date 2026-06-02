-- TRANSAÇÕES
-- ele faz tudo ou nada

-- exemplo 01
-- 1. Inicia a transação
START TRANSACTION;
-- 2. Retira 3 unidades da Loja 1
UPDATE Estoque SET quantidade_disponivel = quantidade_disponivel - 3
WHERE id_produto = 1 AND id_loja = 1;
-- 3. Adiciona 3 unidades na Loja 2
UPDATE Estoque SET quantidade_disponivel = quantidade_disponivel + 3
WHERE id_produto = 1 AND id_loja = 2;
-- 4. Verifica se alguma loja ficou com estoque negativo
SELECT SUM(quantidade_disponivel < 0) AS tem_negativo FROM Estoque
WHERE id_produto = 1 AND id_loja IN (1, 2);
COMMIT; -- Suponha que a consulta retorne 0 → tudo OK (Confirma a movimentação)
-- ROLLBACK; -- Desfaz as duas atualizações - Se houvesse erro ou estoque negativo:)


-- exemplo 02
START TRANSACTION;
-- 1. Insere o produto
INSERT INTO Produto VALUES ('Tablet Educacional X', 'Tablet para fins educacionais.', 450.00,
'Novo', 'Eletronico', CURDATE(), 0);
SET @novo_id = LAST_INSERT_ID(); -- Captura o ID gerado
-- 2. Associa características
INSERT INTO Produto_Caracteristica VALUES (@novo_id, 1, 'Android Edu');
INSERT INTO Produto_Caracteristica VALUES (@novo_id, 5, 'Bateria 10h');
-- Simula validação de negócio
IF @novo_id IS NULL OR @novo_id = 0 THEN ROLLBACK;
ELSE
 COMMIT;
END IF;

-- exercicio 01
-- Cadastro de Loja + Estoque Inicial: Crie uma transação que insira uma nova loja na tabela Loja e,
-- imediatamente, registre 2 itens de estoque inicial para essa loja. Se qualquer INSERT falhar, reverta tudo.

-- 1. Inicia a transação
START TRANSACTION;
-- 2. cria o erro
SET erro = 0;
-- 3. Adicona a loja
INSERT INTO Loja (nome, telefone, rua, numero, bairro, cep, complemento, cidade) VALUES
('Amazon(as)', '666-666', 'Rua 6', 666, 'Bairro 66', '66666-666', 'Complemento 6', 'Jaragua do Sul');
SET @id_loja = LAST_INSERT_ID();
-- 4. Inserindo primeiro produto
INSERT INTO Estoque (id_produto, id_loja, quantidade_disponivel) VALUES
(13, @id_loja, 2);
-- 5. Verificando se teve linha afetada
IF ROW_COUNT () = 0 THEN
	SET @erro = 1;
END IF;
-- 6. Inserindo segundo produto
INSERT INTO Estoque (id_produto, id_loja, quantidade_disponivel) VALUES
(9, @id_loja, 5);
-- 7. Verificando se teve linha afetada
IF ROW_COUNT () = 0 THEN
	SET @erro = 1;
END IF;
-- 8. Verificando se deu erro
IF @ERRO = 1;
	ROLLBACK;
	SELECT 'transação revertida';
ELSE
	COMMIT;
	SELECT 'Transação confirmada';
END IF;


-- exercicio 02
-- Reajuste de Preços em Lote: Crie uma transação que aumente em 10% o preço de todos os produtos da
-- categoria 'Eletronico'. Antes de confirmar, verifique se algum produto ficou com preco > 5000.00. Se sim,
-- execute ROLLBACK. Caso contrário, COMMIT.

SET SQL_SAFE_UPDATES= 0;
START TRANSACTION;
UPDATE Produto
SET preco = preco + preco * 0.10
WHERE categoria LIKE 'Eletronico%';

SELECT COUNT(*)
FROM Produto
WHERE preco > 5000 AND categoria LIKE 'Eletronico%';

COMMIT;

-- exercicio 03
-- exercicio 04
-- exercicio 05
