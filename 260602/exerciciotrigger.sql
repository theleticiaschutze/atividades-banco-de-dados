-- TRIGGER

-- modelo de trigger
DELIMITER //
CREATE TRIGGER nome_da_trigger
{BEFORE | AFTER} {INSERT | UPDATE | DELETE}
ON nome_da_tabela
FOR EACH ROW
BEGIN
 -- Lógica da trigger
END//
DELIMITER ; -- Delimiter antes e depois é para mostrar onde começa e termina pois se tiver ";" no meio não corta

-- exercicio 01
-- Validação de Estoque Negativo: Crie uma trigger BEFORE UPDATE na tabela Estoque que impeça
-- a atualização se quantidade_disponivel for menor que 0. Lance uma exceção clara com SIGNAL.

DELIMITER //
CREATE TRIGGER valida_estoque
BEFORE UPDATE ON Estoque
FOR EACH ROW
BEGIN
	IF NEW.quantidade_disponivel < 0 THEN 
	SIGNAL SQLSTATE '45000'
	SET MESSAGE_TEXT = "A quantidade diponível em estoque não pode ser negativa";
	END IF;
END//
DELIMITER ;

-- tentando vender um produto que está cm 0 em estoque dá a mensagem de erro
UPDATE Estoque 
SET quantidade_disponivel = -1
WHERE id = 8;



-- exercicio 02
-- Preenchimento Automático de Data: Crie uma trigger BEFORE INSERT na tabela Produto que,
-- caso data_lancamento seja NULL na inserção, preencha automaticamente com a data atual do
-- sistema (CURDATE()).
DELIMITER //
CREATE TRIGGER tgr_data_lancamento
BEFORE INSERT ON Produto
FOR EACH ROW
BEGIN
	IF NEW.data_lancamento IS NULL THEN
	SET NEW.data_lancamento = CURDATE();
	END IF;
END //
DELIMITER ;

-- testando
INSERT INTO Produto (nome, descricao, preco, tipo, categoria) VALUES 
( "Smartphone zeeeeen", "Um smartphone para quem quer estar conectado mas desconectar", 800.00, "Novo", "Eletronico");

-- exercicio 03
-- Alerta de Estoque Baixo: Crie uma tabela alertas_estoque e uma trigger AFTER UPDATE na tabela
-- Estoque que registre um alerta sempre que a quantidade disponível cair abaixo de 5 unidades,
-- mas apenas se antes estava em 5 ou mais

-- tabela
CREATE TABLE alertas_estoque (
	id INT AUTO_INCREMENT PRIMARY KEY,
	id_produto INT NOT NULL,
	id_loja INT NOT NULL,
	quantidade_disponivel INT NOT NULL,
	data TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


DELIMITER //
CREATE TRIGGER alerta_estoque
AFTER UPDATE ON Estoque
FOR EACH ROW
BEGIN
	IF NEW.quantidade_disponivel < 5 && OLD.quantidade_disponivel >= 5 THEN 
		INSERT INTO alertas_estoque (id_produto, id_loja, quantidade_disponivel)
		VALUES (OLD.id_produto, OLD.id_loja, NEW.quantidade_disponivel);
	END IF;
END //
DELIMITER ;

-- testando
UPDATE Estoque 
SET quantidade_disponivel = 4
WHERE id = 3;



-- exercicio 04
-- Bloqueio de Tipo Incompatível: Crie uma trigger BEFORE INSERT ou UPDATE na tabela Produto
-- que impeça a inserção/atualização se tipo for 'Novo' e desconto_usados for maior que 0. Lance
-- erro via SIGNAL.

DELIMITER //
CREATE TRIGGER tipo_incompativel
BEFORE INSERT ON Produto
FOR EACH ROW
BEGIN
	IF NEW.tipo = 'Novo' && NEW.desconto_usados > 0 THEN 
	SIGNAL SQLSTATE '45000'
	SET MESSAGE_TEXT = "Erro ao colocar produto novo e com desconto de usado!";
    END IF;
END //
DELIMITER ;

-- teste
INSERT INTO Produto (nome, descricao, preco, tipo, categoria, desconto_usados) VALUES 
( "Almofada zeeeeen", "Uma almofada fofinha para aconchegar nos estudos", 66.66, "Novo", "Acessorios", 5.00);



-- exercicio 05
-- Log de Características Associadas: Crie uma tabela log_caracteristicas e uma trigger AFTER
-- INSERT na tabela Produto_Caracteristica que registre o id_produto, id_caracteristica, valor e a
-- data/hora da associação.

-- tabela
CREATE TABLE log_caracteristicas (
	id INT AUTO_INCREMENT PRIMARY KEY,
	id_produto INT NOT NULL,
	id_caracteristica INT NOT NULL,
	valor INT NOT NULL,
	data TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


DELIMITER //
CREATE TRIGGER log_caracteristicas
AFTER INSERT ON Produto_caracteristica
FOR EACH ROW
BEGIN
	INSERT INTO log_caracteristicas (id_produto, id_caracteristica, valor)
	VALUES (OLD.id_produto, OLD.id_caracteristica, NEW.valor);
END //
DELIMITER ;

-- testando
INSERT INTO Produto_caracteristica (id_produto, id_caracteristica, valor) VALUES 
( 13, 1, "sistema baseado na linguagem lua"),
( 13, 2, "Tela tipo e-ink, não prejudica olhos");