
--exemplo 01

DELIMITER //
CREATE FUNCTION soma_numeros(num1 INT, num2 INT)
RETURNS INT 
BEGIN
	DECLARE resultado INT;
	SET resultado = num1 + num2;
	RETURN resultado;
END //
DELIMITER;

SELECT soma_numeros(10, 20);   --retorna 30


--exercicio 01
-- Crie uma função que retorna o preço final de um produto com base no desconto aplicado.
-- Receber dois argumentos: preco e desconto. Retorna o preço final do produto após a aplicação do
-- desconto especificado.
DELIMITER //
CREATE FUNCTION preco_final(preco DECIMAL(8,2), desconto DECIMAL(8,2))
RETURNS DECIMAL(8,2)
BEGIN
	DECLARE resultado DECIMAL(8,2);
	SET resultado = preco - preco * desconto;
	RETURN resultado;
END//
DELIMITER ;

SELECT preco_final(100, 10);


-- exercicio 02
-- Crie uma função calcula_imposto que recebe um argumento salario e retorna um valor imposto
-- calculado com base na taxa de imposto correspondente ao salário.
-- Para salários menores que R$2.000,00 deve cobrar 10% de imposto
-- Para salários maiores ou iguais a R$2.000,00 deve cobrar 20% de imposto

DELIMITER //
CREATE FUNCTION calcula_imposto(salario DECIMAL (8,2))
RETURNS DECIMAL (8,2)
BEGIN
	DECLARE imposto DECIMAL (8,2);
	IF salario < 2000 THEN imposto = salario * 0,10;
	ELSE imposto = salario * 0,20;
	RETURN imposto;
END //
DELIMITER ;


-- exercicio 03
-- Crie uma função chamada media_notas que receba três notas como argumentos. Retorne
-- Aprovado se a média for maior ou igual a 6.0 e Reprovado se a média for menor que 6.0

DELIMITER //
CREATE FUNCTION media_notas(nota1 DECIMAL(4,2), nota2 DECIMAL(4,2), nota3 DECIMAL(4,2))
RETURNS DECIMAL(4,2)
BEGIN
	DECLARE media DECIMAL(4,2);
	SET media = (nota1 + nota2 + nota3) / 3;
	RETURN media;
END//
DELIMITER ;


SELECT media_notas(7.5, 8.2, 6.9); -- retorna 7.20


-- exercicio 04
-- Crie uma função que retorna o número de dias entre duas datas. Receber dois argumentos:
-- data_inicio e data_fim. Retornar o número de dias entre as duas datas especificadas.

DELIMITER //
CREATE FUNCTION calcula_dias_entre_datas(data_inicio DATE, data_fim DATE)
RETURNS INT
BEGIN
	DECLARE dias INT;
	SET dias = DATEDIFF(data_fim, data_inicio);
	RETURN dias;
END//
DELIMITER ;


-- exercicio 05
-- Crie uma função que retorna a idade com base na data de nascimento. Receber um argumento
-- data_nascimento e retornar a idade calculada com base na data atual.

DELIMITER //
CREATE FUNCTION calcula_idade(data_nascimento DATE)
RETURNS INT
BEGIN
	DECLARE idade INT;
	SET idade = TIMESTAMPDIFF(YEAR, data_nascimento, CURDATE());
	RETURN idade;
END //
DELIMITER ; 


-- exercicio 06
-- Crie uma função chamada calcula_imc que receba o peso (em kg) e a altura (em metros) de
-- uma pessoa como argumentos e retorne o índice de massa corporal (IMC) dessa pessoa. O
-- IMC é calculado dividindo o peso pela altura ao quadrado

DELIMITER //
CREATE FUNCTION calcula_imc(peso DECIMAL(5,2), altura DECIMAL(5,2))
RETURNS DECIMAL(5,2)
BEGIN
	DECLARE imc DECIMAL(5,2);
	SET imc = peso / (altura * altura);
	RETURN imc;
END //
DELIMITER ; 

SELECT calcula_imc(75, 1.75); –- retorna 24.49


-- exercicio 07
-- Crie uma função chamada "maior_valor" que receba três valores como argumentos e retorne o maior valor entre eles.
DELIMITER //
CREATE FUNCTION maior_valor(valor1 INT, valor2 INT, valor3 INT)
RETURNS INT
BEGIN
	DECLARE maior INT;
	IF valor1 >= valor2 AND valor1 >= valor3 THEN
		SET maior = valor1;
	ELSEIF valor2 >= valor1 AND valor2 >= valor3 THEN
		SET maior = valor2;
	ELSE
		SET maior = valor3;
	END IF;
	RETURN maior;
END // 
DELIMITER ; 


-- exercicio 08
-- Crie uma função chamada CalculaDesconto que recebe o preço de um produto e o desconto a ser aplicado e
-- retorna o preço com desconto. Em seguida, use essa função para calcular o preço com desconto de todos os
-- produtos que têm desconto (desconto_usados > 0) e liste o nome do produto e o preço original e com desconto.
DELIMITER //
CREATE FUNCTION calcula_desconto(preco DECIMAL(10,2), desconto_usados DECIMAL(10,2))
RETURNS DECIMAL (10,2)
BEGIN
	DECLARE preco_final DECIMAL(10,2);
	IF desconto_usados > 0 THEN
	SET preco_final = preco - desconto_usados;
	END IF;
	RETURN preco_final;
END //
DELIMITER ;  

SELECT nome AS produto, preco AS preco_original, calcula_desconto(preco, desconto_usados) AS preco_com_desconto
FROM Produto p
WHERE desconto_usados > 0;

-- exercicio 09 -- NÃO FOI
-- Crie uma função chamada ConverteData que recebe uma data no formato 'YYYY-MM-DD' como date e retorna a
-- data no formato 'DD/MM/YYYY' como date. Em seguida, use essa função para listar o nome do produto e a data
-- de lançamento formatada no formato 'DD/MM/YYYY' para todos os produtos.
DELIMITER //
CREATE FUNCTION converte_data(data DATE)
RETURNS DATE
BEGIN 
	DECLARE formatada;
	SET formatada = DATE_FORMAT(data, '%d/%m/%Y');
	RETURN formatada;
END //
DELIMITER ; 

SELECT nome, converte_data(data_lancamento) AS "Data lancamento"
FROM Produto p;


-- exercicio 10
-- Crie uma função chamada CalculaMediaEstoque que recebe o ID de um produto e retorna a média da quantidade
-- disponível desse produto em todas as lojas. Em seguida, liste o nome de todos os produtos e a média da
-- quantidade disponível para cada um.
DELIMITER //
CREATE FUNCTION CalculaMediaEstoque(id INT)
RETURNS DECIMAL(4,2)
BEGIN
	DECLARE media DECIMAL(4,2);
	
	SELECT AVG(quantidade_disponivel) 
    INTO media
	FROM Estoque e
	WHERE id_produto = id;
    
	RETURN media;
END //
DELIMITER ;  

SELECT nome, CalculaMediaEstoque(id) AS media_estoque
FROM Produto p;


-- exercicio 11
-- Crie uma função chamada ContaCaracteristicas que recebe o ID de um produto e retorna o número de
-- características associadas a esse produto. Em seguida, liste o nome de todos os produtos e o número de
-- características para cada um.

DELIMITER //
CREATE FUNCTION ContaCaracteristicas(id INT)
RETURNS INT
BEGIN
	DECLARE numero INT;
	
	SELECT COUNT(id_caracteristica) 
    INTO numero
	FROM Produto_Caracteristica
	WHERE id_produto = id;
	
	RETURN numero;
END //
DELIMITER ; 

SELECT nome, ContaCaracteristicas(id) AS total_caracteristicas
FROM Produto p;