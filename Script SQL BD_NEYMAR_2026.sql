-- Criando o Projeto TSQL2024 --
CREATE DATABASE ProjetoSQL2026;

-- Utilizando a base de dados criada --
use ProjetoSQL2026;

-- Criando a tabela Clientes --
CREATE TABLE Clientes(
	Nome VARCHAR(100),
	Endereço VARCHAR(100),
	Telefone VARCHAR(25),
	Email VARCHAR(100));

/*
ALTER TABLE - serve para realizar alterações nas tabelas. Ela espera dois argumentos:
	--> ADD - Adicionar campos nas tabelas.
	--> DROP - Remover campos nas tabelas.

Sendo assim, podemos observar que falta colocar alguns atributos como a chave primária na tabela. Também vamos adicionar o campo DataNascimento.
*/

ALTER TABLE Clientes ADD DataNascimento DATETIME;

ALTER TABLE Clientes ADD Codigo INT AUTO_INCREMENT PRIMARY KEY ;


-- Inserindo dados na tabela Clientes utilizando o comando INSERT/INTO --
INSERT INTO Clientes(
	Nome,
	Endereço,
	Telefone,
	Email,
	DataNascimento)
VALUES
	('João da Silva', 'Rua das Pedras, 132, São José dos Campos, SP', '(12)93925-1520','joao@uol.com','19871022'),
	('Ivete Sangalo', 'Rua do Axé, 1123, Salvador, BA', '(52) 98765-1234', 'ivete@hotmail.com','19801022'),
	('Mario Alberto', 'Rua das Tainhas, 54, São José dos Campos, SP', '(12) 98765-4321', 'mario@gmail.com','19811113'),
	('Paulo Cunha', 'Rua das Esmeraldas, 165, São José dos Campos, SP','(12) 96547-1234','paulo@hotmail.com','19800101'),
	('Maria das Dores','Rua das Orquídeas, 75,  Taubaté, SP', '(12) 3698-7520','maria@gamail.com', '19770102'),
	('Paula Dutra', 'Rua das Bromélias, 11,  Caçapava, SP', '(12) 98777-6547', 'paula@uol.com', '19860807'),
	('Cristina dos Santos', 'Rua dos Aflitos, 35, Belo Horizonte, MG', '(35) 3721-8988', 'cristina@uai.com.br', '19880822'),
	('Júlia Monteiro', 'Rua Ceará, 122, Jacareí, SP', '(12) 3962-4788','julia@gmail.com','19850313'),
	('André Marques', 'Projaque, 275, Rio de Janeiro, RJ', '(21) 4568-1472','andredaglobo@g1.com','19791115'),
	('Camila Capello', 'Rua das Amoras, 854, São Paulo, SP', '(11) 98157-6571','capello@hotmail.com', '19900722'),
	('Saulo Medeiros', 'Rua dos Guimarães, 24, Manaus, AM', '(52) 3698-2587', 'saulo@hotmail.com', '19950312');

-----------------------------------------------------------------------------
/*
Trabalhando com o comando SELECT

O comando SELECT retorna as consultas registradas dentro do Banco de Dados. Como exemplo, vamos consultar TODOS os registros da tabela Clientes utilizando o (*) para retornar todos os campos da tabela Clientes.
*/

SELECT * FROM Clientes;
-----------------------------------------------------------------------------
/*
Função CURDATE

A função CURDATE() para o Workbench, é usada para obter a data atual do sistema.
Você pode utilizar esse comando dentro de um contexto de consulta.
Exemplo:
*/
SELECT
	Codigo,
	Nome,
	CURDATE() AS "Data Atual"
FROM
	Clientes;

-- Podemos adicionar ou subtrair valores diretamente da função, usando operadores aritméticos. Exemplo:
SELECT
	Codigo,
	Nome,
	Email,
	CURDATE() - 5 AS "Data Atual - 5 Dias",
	CURDATE() AS "Data Atual",
	CURDATE() + 5 AS "Data Atual + 5 Dias"
FROM
	Clientes;
-----------------------------------------------------------------------------
/*
FILTRO DE REGISTRO COM O COMANDO WHERE

Podemos filtrar os registros que desejamos visualizar com base em determinados critérios que atendem à necessidade de negócio utilizando o comando WHERE. Com ele é possível determinar o que desejamos visualizar, comparando os campos com determinadas condições estabelecidas, usando operadores de comparação.
Exemplo:
*/

SELECT
	Codigo,
	Nome,
	Endereço,
	Telefone,
	Email,
	DataNascimento
FROM
	Clientes
WHERE
	Codigo >=6;
-----------------------------------------------------------------------------
/* 
OPERADOR AND 

Podemos utilizar o operador AND para limitar ou buscar pesquisas entre um registro e outro.

Exemplo:
Para podermos realizar uma seleção de clientes que possui Codigo maior que 2 e a DataNascimento maior do que 10/11/1987 devemos utilizar:

*/
SELECT
	Codigo,
	Nome,
	Endereço,
	Telefone,
	Email,
	DataNascimento
FROM
	Clientes
WHERE
	Codigo > 2 AND DataNascimento > '1987-11-10';
-----------------------------------------------------------------------------
/* 
OPERADOR OR 

Assim como o AND, o operador OR serve para retornar uma lista de registros que satisfaz uma ou outra condição.

*/
SELECT
	Codigo,
	Nome,
	Endereço,
	Telefone,
	Email,
	DataNascimento
FROM
	Clientes
WHERE
	Codigo > 7 OR DataNascimento > '1989-07-08';
-----------------------------------------------------------------------------
/*
Operador BETWEEN

Podemos fazer comparações de faixas de dados com o comando BETWEEN utilizando um valor inicial e um valor final de comparações. Para visualizar os registros com o campo de código maior ou igual a 4 e com a DataNascimento entre 1975 e 1985, vamos utilizar:
*/
SELECT * FROM Clientes
	WHERE
Codigo >= 4 AND DataNascimento BETWEEN '1975-01-01' AND '1985-01-01';

-----------------------------------------------------------------------------
/*
Operador LIKE
Você pode utilizar o operador LIKE em seus códigos para realizar pesquisas aproximadas em campos de caracteres.
Exemplo:
Para consultar todos os registros da tabela com o primeiro caractere do campo NOME igual a "M" utilizamos:
*/
SELECT
	Codigo, Nome, Endereço, Telefone, Email, DataNascimento
FROM Clientes
WHERE Nome LIKE 'M%';

/*
O caractere "%" permite realizar a consulta aproximada. Podemos utilizar o % para pesquisar o começo mas também o final de uma string.
*/
SELECT * FROM Clientes WHERE Nome LIKE '%o';
-----------------------------------------------------------------------------
/*
Comando LIMIT
O comando LIMIT (para o Workbench) permite limitar o número de registros que serão mostrados pela instrução SELECT, a qual recebe como argumento único o número de registros a serem mostrados pela query (instrução).
*/
SELECT
	Codigo,
	Nome,
	Telefone,
	DataNascimento
FROM
	Clientes
LIMIT 5;

-----------------------------------------------------------------------------
/*
Ordenação de registros com o ORDER BY

Para dispor os registros em uma determinada ordem, utilizamos o comando ORDER BY.
Ele espera apenas uma indicação das colunas em que você deseja ordernar a seleção desejada.
Exemplo:
Para colocar os registros da tabela Clientes por ordem alfabética do campo nome, utilizamos:
*/
SELECT
	Codigo,
	Nome,
	Endereço,
	Telefone,
	Email,
	DataNascimento
FROM
	Clientes ORDER BY Nome;
-----------------------------------------------------------------------------
/*
Atualização dos registros com o comando UPDATE
O comando UPDATE permite atualizar resgistros em tabelas do banco de dados, alterando o valor de uma ou mais colunas.
*/
UPDATE
	Clientes
SET
	Nome = 'Karina Bach',
	Endereço = 'Avenida Brasil, 251, Rio de Janeiro, RJ',
	Telefone = '(21) 2333-9876',
	DataNascimento = '2000-07-24'
WHERE
	Codigo = 4;

-- Para verificar as alterações foram modificadas --
SELECT * FROM Clientes;
-----------------------------------------------------------------------------
/*
Função IFNULL
Esta função é utilizada para tratar campos com valores "nulos", seja em consultas ou em trechos de código SQL.
Vamos adicionar o campo CEP na tabela Clientes para verificar o seu funcionamento.
*/

ALTER TABLE Clientes ADD CEP VARCHAR(9);

/*
Ao executar o comando SELECT * FROM Clientes, podemos verificar que a coluna CEP está com o identificador "NULL" em todos os registros da tabela, pois não realizaremos nenhum UPDATE na coluna recém-criada. Para fins de relatório e de apresentação de dados mais formais, é possível trocar o indicador "NULL" por outro mais adequado.
*/
SELECT
	Codigo, 
	Nome,
	Endereço,
	Email,
	DataNascimento,
	IFNULL (CEP,'SEM CEP') as CEP
FROM Clientes;
-----------------------------------------------------------------------------

UPDATE Clientes SET CEP = '12290-099' WHERE Codigo = 6;

-----------------------------------------------------------------------------
/*
Exclusão de registros com o comando DELETE
Para excluir um registro que foi inserido em uma tabela do SQL SERVER, devemos utilizar o comando DELETE, que assim como o comando INSERT e UPDATE, pode se utilizar a cláusula WHERE para filtrar os dados a serem excluídos.
*/

DELETE 
	FROM 
		Clientes 
	WHERE Codigo = 6;

-----------------------------------------------------------------------------
/*
Comando TRUNCATE TABLE
Para realizar a EXCLUSÃO de TODOS, eu disse TODOS os registros de uma tabela, utilizamos o comando TRUNCATE TABLE.
*/

TRUNCATE TABLE Clientes;

-----------------------------------------------------------------------------
-----------------------------------------------------------------------------
/*
LISTA DE EXERCÍCIOS 1 - Estudo de Caso da Biblioteca
LISTA DE EXERCÍCIOS 2 - Estudo de Caso da Universidade
LISTA DE EXERCÍCIOS 3 - Estudo de Caso da Clínica
*/
------------------------------------------------------------------------------------
------------------------------------------------------------------------------------
/*
Função COUNT

A função COUNT pode ser usada para contar o número de registros estabelecidos em 
uma condição GROUP BY.
Exemplo:
*/

SELECT COUNT(Email) 
FROM Clientes;

------------------------------------------------------------------------------------
-- Criando a tabela Produtos --
CREATE TABLE Produtos (
	Codigo INT auto_increment Primary KEY,
	Descricao VARCHAR(150),
	ValorVenda NUMERIC(9,2),
	Ativo BIT DEFAULT(1));

/*
Para atender ao requisito de valor padrão no campo "Ativo", foi utilizada a instrução DEFAULT, 
em que foi informado o valor 1.
*/
-- Criando a tabela Vendas --
CREATE TABLE Vendas (
	Codigo INT auto_increment Primary KEY,
	Cliente INT REFERENCES Clientes (Codigo),
	Produto INT,
	DataVenda DATETIME,
	Quantidade INT,
	ValorVenda NUMERIC(18,2));

/*
Vamos criar a chave estrangeira e fazer o relacionamento da tabela VENDAS com a tabela PRODUTOS.
*/

ALTER TABLE Vendas ADD CONSTRAINT fkProdutos
FOREIGN KEY (Produto) REFERENCES Produtos (Codigo);

/*
A instrução REFERENCES recebe como argumento a tabela e o campo em que a respectiva chave primária
 foi definida. Desta forma, todos os calores atribuidos aquela coluna devem ter uma correspondência
 em outra tabela. 
*/

------------------------------------------------------------------------------------
------------------------------------------------------------------------------------
INSERT INTO Produtos (
	Descricao,
	ValorVenda,
	Ativo)
VALUES
	('3DS MAX 2020-MODELAGEM, RENDER, EFEITOS', 161.95, 1),
	('MICROCONTROLADOR ARDUÍNO, ELÉTRICA, EFEITOS', 181.50, 1),
	('ACIONAMENTOS ELÉTRICOS',94.00, 1),
	('ADMINISTRAÇÃO DE DEPARTAMENTO PESSOAL', 85.00, 1),
	('ADMINISTRAÇÃO DE SISTEMAS DE INFORMAÇÃO', 107.00, 1),
	('ADOBE FLASH PROFESSIONAL CS5 CRIANDO E ANIMANDO', 83.00, 1),
	('ADOBE ILUSTRATOR CS6 - DESCOBRINDO E CONQUISTANDO', 131.00, 1),
	('ADOBE PHOTOSHOP CS5 - IMAGENS PROFISSIONAIS E TÉCNICAS PARA FINALIZAÇÃO', 96.50, 1),
	('PROGRAMAÇÃO EM PYTHON PARA INICIANTES', 120.00, 1),
	('PHP COM HTML5 E CSS3', 152.00, 1),
	('VIRTUALIZAÇÃO DO SISTEMA OPERACIONAL LINUX', 97.50, 1);

------------------------------------------------------------------------------------
------------------------------------------------------------------------------------

INSERT INTO Vendas (
	Cliente,
	Produto,
	DataVenda,
	Quantidade,
	ValorVEnda)
VALUES
	(1, 2, '2024-04-22', 2, 84.00),
	(5, 9, '20220312', 7, 177.50),
	(1, 2, '20191221', 1, 84.00),
	(2,6,'20121221',1,110.00),
	(10,1,'20121221',1,150.00),
	(4,4,'20121221',1,107.00),
	(5,3,'20121221',1, 75.00),
	(3,7,'20181110',1, 62.00),
	(2,5,'20181110',1, 73.00),
	(3,10,'20181110',1,87.00),
	(2,2,'20181110',1,94.00),
	(4,5,'20181110',1,81.00),
	(6,11,'20220123',1, 132.85);

------------------------------------------------------------------------------------
------------------------------------------------------------------------------------
/*
TEORIA DOS CONJUNTOS E OS JOINS DE BANCO DE DADOS
O JOIN é uma cláusula da linguagem SQL que permite criar consultas combinando resultados de uma ou duas 
tabelas por meio de valores comuns entre uma ou várias colunas de cada tabela. 
Quando de fala em uma tabela, a referência é feita a casos específicos chamadas de JOIN de uma tabela com 
ela mesmo.

--------------------------------------------------------------------------
COMANDO INNER JOIN

O INNER JOIN consulta os registros de duas tabelas, verificando todos os registros de cada uma e selecionando 
os que têm valores em comum, com base no critério estabelecido no JOIN.
Neste banco de dados, criamos três tabelas, sendo Clientes, Produtos e Vendas. 
Estabelecemos dois relacionamentos entre Clientes e Vendas, e entre as tabelas Produtos e Vendas, 
desta forma não é possível inserir Vendas com Clientes que não existem, mas é possível que existam Clientes 
que não realizam Vendas. 
Para listar o Nome de cada Cliente e a DataVenda também de cada cliente, podemos usar o comando INNER JOIN.
Exemplo:
*/

SELECT
	Nome,
	DataVenda
FROM
	Clientes C
INNER JOIN Vendas V ON (C.Codigo = V.Cliente);

/*
O INNER JOIN é considerado o tipo de JOIN padro. Podemos executar o mesmo comando anterior com outra 
sintaxe eliminando o INNER JOIN e obteremos o mesmo resultado.
*/

SELECT
	Nome,
	DataVenda
FROM
	Clientes C
JOIN Vendas V ON (C.Codigo = V.Cliente);

/* 
Com o INNER JOIN estamos trazendo a interação dos registros da tabela Clientes (ou conjunto A) e da 
tabela Vendas (conjunto B).
*/
--------------------------------------------------------------------------------
/*
COMANDO LEFT JOIN

O comando LEFT JOIN, entre duas tabelas hipotéticas A e B, vai trazer todos os registros da tabela 
A independente do critério estabelecido no JOIN. Ou seja, se a tabela A contém 100 registros e nenhum deles 
tem um correspondente na outra, baseado no critério de comparação, ainda assim vai trazer 100 registros, 
porém onde a correspondência existir, os dados correspondentes serão resgatados.
*/

SELECT
	Nome,
	DataVenda
FROM
	Clientes C
LEFT JOIN Vendas V ON (C.Codigo = V.Cliente);
-------------------------------------------------------------------------------
/*
COMANDO RIGHT JOIN

O comando RIGHT JOIN produz um resultado semelhante ao LEFT JOIN, porém com a inversão da comparação.
Exemplo: Em nosso banco de dados criamos uma tabela chamada PRODUTOS que se relaciona com a tabela VENDAS. 
Podemos listar a descrição de todos os produtos e a data da venda de cada um deles junto com os produtos
que não realizaram vendas através de uma query.
*/

SELECT
	Descricao,
	DataVenda
FROM
	Vendas V
RIGHT JOIN Produtos P ON (P.Codigo = V.Produto);
-------------------------------------------------------------------------------
/*
COMANDO CASE

O comando case avalia uma lista de condições verificadas em um ou mais campos e retorna apenas um (1) 
de vários (n) resultados possíveis.
SINTAXE:

SELECT
	CASE
		WHEN <EXPRESSÃO LÓGICA 1>
			THEN <RESULTADO DA EXPRESSÃO 1>
		WHEN <EXPRESSÃO LÓGICA 2>
			THEN <RESULTADO DA EXPRESSÃO 2>
	ELSE
		<RESULTADO FORA DAS CONDICÕES LISTADAS>
	END
FROM
	<TABELA>
*/

SELECT
    Codigo,
    Descricao,
    CASE
        WHEN ValorVenda BETWEEN 0 AND 100 THEN 'Bronze'
        WHEN ValorVenda BETWEEN 101 AND 200 THEN 'Prata'
        WHEN ValorVenda BETWEEN 201 AND 300 THEN 'Ouro'
        WHEN ValorVenda > 300 THEN 'Platina'
        ELSE 'Não Classificado!'
    END AS 'Tipo do Produto'
FROM Produtos;

-----------------------------------------------------------------------------
/*
FUNÇÕES DE AGREGAÇÃO

As funções de agregação realizam cálculos com um conjunto de valores determinados pela 
condição estabelecida em cláusulas GROUP BY, retornando um valor único para aquele 
conjunto. Para que você possa entender melhor a utilizarão das funções de agregação, 
vamos utilizar diversos exemplos.

-- USO DO COUNT --
A função COUNT pode ser usada para contar o número de registros estabelecidos em uma 
condição GROUP BY.
Exemplo:
Para contar o número de compras realizadas por cada cliente em um determinado dia, 
podemos usar o seguinte script:
*/
SELECT
	Nome, 
	DataVenda,
	COUNT(*) as TotalVendas
FROM Clientes C
INNER JOIN Vendas V ON (V.Cliente = C.Codigo)
GROUP BY
	Nome, DataVenda;
-------------------------------------------------------------------------------
/*
Soma dos valores com SUM

A função SUM soma valores numéricos em um conjunto de valores estabelecidos pelo GROUP BY.
A tabela VENDAS tem um campo determinado "ValorVenda", que armazena o valor pelo qual o 
produto foi vendido. Podemos executar o seguinte scrip para conhecer o valor vendido 
para cada cliente.
*/
SELECT
	Nome,
	DataVenda,
	SUM(ValorVenda) AS TotalVendas
FROM
	Clientes C
INNER JOIN Vendas V ON (V.Cliente = C.Codigo)
GROUP BY Nome, DataVenda;

	-- OUTRA FORMA --

SELECT
	Nome,
	P.Descricao,
	V.ValorVenda as TotalVendas,
	P.ValorVenda as ValorVendaProduto,
	(V.ValorVenda - P.ValorVenda) as Descricao
FROM
	Clientes C
INNER JOIN Vendas V ON (V.Cliente = C.Codigo)
INNER JOIN Produtos P ON (V.Produto = P.Codigo)
ORDER BY Nome;

/*
A query anterior retorna uma listagem de cada um dos clientes e os produtos comprados 
por eles, assim como o valor venda, o valor de venda cadastrado na tabela produtos 
(coluna "ValorVendaProduto") e o c�lculo do desconto ofertado ao cliente, que � a 
diferen�a entre o valor da venda e o valor de venda cadastrado na tabela produtos.

Para calcularmos o total de vendas e o total de desconto para cada cliente, podemos 
executar:
*/
SELECT
	Nome,
	SUM(V.ValorVenda) as TotalVendas,
	SUM(quantidade * P.ValorVenda) as ValorVendaProduto,
	SUM(quantidade * V.ValorVenda) - SUM(quantidade * P.ValorVenda) as Desconto
FROM
	Clientes C
INNER JOIN Vendas V ON (V.Cliente = C.Codigo)
INNER JOIN Produtos P ON (V.Produto = P.Codigo)
GROUP BY Nome
ORDER BY Nome;
------------------------------------------------------------------------------
/*
Comando AVG
O comando AVG tira a média aritmética do ValorVenda da tabela Vendas utilizamos:
*/
SELECT
	AVG (ValorVenda) AS MediaValorVenda
FROM
	Vendas;
--------------------------------------------------------------------------------
/*
Outra função de agregação é a instrução MIN e MAX, onde:
	-> MIN - Valor MÍNIMO de um conjunto de valores.
	-> MAX - Valor MÁXIMO de um conjunto de valores.
*/

-- Utilização do MIN --
SELECT
	Nome,
	MIN(ValorVenda) AS MenorVenda
FROM
	Clientes C
INNER JOIN Vendas V ON (C.Codigo = V.Codigo)
GROUP BY C.Nome;

-- Utilização do MAX --
SELECT
	Nome,
	MAX(ValorVenda) AS MaiorVenda
FROM
	Clientes C
INNER JOIN Vendas V ON (C.Codigo = V.Codigo)
GROUP BY C.Nome;
----------------------------------------------------------------------------
/*
CRIAÇÃO DAS VIEWS

Uma VIEW é uma tabela criada "virtualmente", através de uma query, que define seu conteúdo e metadados.
A VIEW tem uma série de propósitos, como por exemplo, fazer com que todos os desenvolvedores utilize a mesma regra de negócio ao acessar um SET de dados ou, por questões de segurança, limitar o acesso aos objetos propriamente ditos para determinados usuários, delegando a eles acesso apenas as VIEWS.

A sintaxe para a criação da VIEW é bastante simples. Basta utilizar o comando CREATE VIEW informando como o argumento o nome VIEW a ser criada, o prefixo AS e a query definirá a consulta a ser realizada.

Exemplo: Para criar uma VIEW listando apenas os clientes ativos, podemos utilizar:
*/

CREATE VIEW vwClientesAtivos
	AS
		SELECT
			Codigo,
			Descricao,
			ValorVenda,
			Ativo
FROM
	Produtos
WHERE
	Ativo = 1;

-- Para acessar a VIEW criada, utilizamos:

SELECT * FROM vwClientesAtivos;
------------------------------------------------------------------------------------

/*
CRIAÇÃO DAS TRIGGERS

Trigger, do inglês, significa gatilho. No contexto de banco de dados, triggers são procedimentos armazenados, disparados por eventos de atualização, exclusão ou inserção em tabelas do SGBD.

Para entender melhor como aplicar trigger em nosso exemplo, vamos acompanhar o exemplo:

Criar uma tabela denominada ProdutoHistorico, que deve armazenar todas as alterações realizadas na tabela Produtos.

Primeiramente vamos criar a tabela ProdutoHistorico, que deve ter a mesma estrutura da tabela Produtos, com um campo adicional denominado DataAlteracao que vai armazenar a data da operação e um campo TipoAlteracao que vai armazenar um string. Na atualização é preciso diferenciar os valores como estavam antes do UPDATE e como ficaram depois do UPDATE.
Vamos observar:

*/
-- 1. Criação da tabela de histórico
CREATE TABLE ProdutoHistorico (
    Codigo INT NOT NULL,
    Descricao VARCHAR(150) NULL,
    ValorVenda DECIMAL(18,2) NULL,
    Ativo TINYINT(1) NULL,
    DataAlteracao DATETIME NULL,
    TipoAlteracao VARCHAR(100) NULL
);

-- INICIANDO A TRIGGER

DELIMITER //

CREATE TRIGGER UpdateProdutos 
AFTER UPDATE ON Produtos
FOR EACH ROW
BEGIN
    -- Insere o registro antigo (OLD)
    INSERT INTO ProdutoHistorico(Codigo, Descricao, ValorVenda, Ativo, DataAlteracao, TipoAlteracao)
    VALUES (OLD.Codigo, OLD.Descricao, OLD.ValorVenda, OLD.Ativo, NOW(), 'UPDATE OLD');

    -- Insere o registro novo (NEW)
    INSERT INTO ProdutoHistorico(Codigo, Descricao, ValorVenda, Ativo, DataAlteracao, TipoAlteracao)
    VALUES (NEW.Codigo, NEW.Descricao, NEW.ValorVenda, NEW.Ativo, NOW(), 'UPDATE NEW');
END //

DELIMITER ;

/*
PARA O WORKBENCH DEVEMOS CRIAR:

DELIMITER $$
	CREATE TRIGGER UpdateProdutos
	BEFORE UPDATE ON Produtos
	FOR EACH ROW
	BEGIN
		
		INSERT INTO ProdutoHistorico(Codigo, Descricao, ValorVenda, Ativo, DataAlteracao, TipoAlteracao)
		VALUES (OLD.Codigo, OLD.Descricao, OLD.ValorVenda, OLD.Ativo, CURDATE(),'Udate OLD');

		INSERT ProdutoHistorico(Codigo, Descricao, ValorVenda, Ativo, DataAlteracao, TipoAlteracao)
		VALUES (NEW.Codigo, NEW.Descricao, NEW.ValorVenda, NEW.Ativo, CURDATE(),'Udate NEW');
	END$$
DELIMITER ;
*/

/*
Agora, vamos testar o funcionamento dessa TRIGGER. 
Vamos executar o UPDATE apresentado a seguir:
*/

UPDATE Produtos
	SET Descricao = 'TECNOLOGIA EM PYTHON 4º EDIÇÃO'
	WHERE Codigo = 3

UPDATE Produtos
	SET ValorVenda = 54.95
	WHERE Codigo = 5

-- Agora, vamos executar essa consulta na tabela ProdutoHistorico:

SELECT * FROM ProdutoHistorico


/*
O trigger UpdateProdutos funciona como um mecanismo de auditoria automatizado. O objetivo dele é guardar um histórico completo de qualquer alteração feita na tabela Produtos.

Toda vez que um comando UPDATE é executado na tabela Produtos, o banco de dados dispara esse trigger automaticamente e grava dois registros na tabela ProdutoHistorico: como o produto era antes e como ele ficou depois.


Como ele funciona linha por linha
1. Cabeçalho e Momento do Disparo

CREATE TRIGGER UpdateProdutos 
AFTER UPDATE ON Produtos
FOR EACH ROW
AFTER UPDATE ON Produtos: Define que o trigger será executado imediatamente após a alteração acontecer na tabela Produtos.

FOR EACH ROW: Garante que, se o seu UPDATE modificar 10 produtos de uma vez, o trigger rodará 10 vezes (uma para cada linha afetada).

2. Captura do Estado Antigo (OLD)

INSERT INTO ProdutoHistorico(Codigo, Descricao, ValorVenda, Ativo, DataAlteracao, TipoAlteracao)
VALUES (OLD.Codigo, OLD.Descricao, OLD.ValorVenda, OLD.Ativo, NOW(), 'UPDATE OLD');
O MySQL cria temporariamente a palavra-chave OLD, que contém os dados da linha antes de ser alterada.

Essa instrução pega os valores antigos do produto, adiciona a data/hora exata da mudança com NOW() e grava uma linha identificada com 'UPDATE OLD'.

3. Captura do Estado Novo (NEW)

INSERT INTO ProdutoHistorico(Codigo, Descricao, ValorVenda, Ativo, DataAlteracao, TipoAlteracao)
VALUES (NEW.Codigo, NEW.Descricao, NEW.ValorVenda, NEW.Ativo, NOW(), 'UPDATE NEW');
O MySQL cria também a palavra-chave NEW, que contém os novos valores gravados na tabela.

Essa instrução salva esses dados novos com a mesma data/hora e a etiqueta 'UPDATE NEW'.

*/

/*
Algumas opções de eventos que pode ser aplicado na TRIGGERS:
	--> BEFORE INSERT (Antes de Inserir)
	--> AFTER INSERT (Depois de Inserir)
	--> BEFORE UPDATE (Antes de Atualizar)
	--> AFTER UPDATE (Depois de Atualizar)
	--> BEFORE DELETE (Antes de Apagar)
	--> AFTER DELETE (Depois de Apagar)


Com base no banco de dados ProjetoSQL2026 que construímos ao longo do ano (Clientes, Produtos e Vendas), aqui estão 3 exemplos 
práticos e fundamentais de triggers usando as outras combinações de eventos (BEFORE/AFTER com INSERT e DELETE).

Exemplo 1: BEFORE INSERT — Validação e Formatação de Dados
Objetivo: Garantir a qualidade dos dados antes de salvar na tabela Clientes.

Converte o E-mail para minúsculas.

Garante que o cliente tenha pelo menos 18 anos antes de permitir o cadastro. Se for menor de idade, o MySQL cancela o INSERT e lança um erro.

*/

DELIMITER $$

CREATE TRIGGER trg_Clientes_BeforeInsert
BEFORE INSERT ON Clientes
FOR EACH ROW
BEGIN
    -- 1. Padroniza o e-mail para letras minúsculas
    SET NEW.Email = LOWER(NEW.Email);

    -- 2. Valida se o cliente tem pelo menos 18 anos
    IF TIMESTAMPDIFF(YEAR, NEW.DataNascimento, CURDATE()) < 18 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: O cliente deve ter pelo menos 18 anos de idade.';
    END IF;
END$$

DELIMITER ;


-- Como testar:

-- Deve funcionar normalmente e salvar o e-mail minúsculo:
INSERT INTO Clientes (Nome, Endereço, Telefone, Email, DataNascimento)
VALUES ('Lucas Silva', 'Rua A, 10', '(12) 99999-1111', 'LUCAS@GMAIL.COM', '2000-01-01');

-- Deve dar ERRO e cancelar o cadastro (menor de idade):
INSERT INTO Clientes (Nome, Endereço, Telefone, Email, DataNascimento)
VALUES ('Gabriel Menor', 'Rua B, 20', '(12) 99999-2222', 'gabriel@gmail.com', '2012-05-10');


/*
Exemplo 2: AFTER DELETE — Tabela de Lixeira / Backup de Exclusões
Objetivo: Guardar uma cópia dos clientes deletados antes que desapareçam do banco.
*/

-- 1. Tabela para armazenar os clientes excluídos
CREATE TABLE ClientesExcluidos (
    Codigo INT,
    Nome VARCHAR(100),
    Email VARCHAR(100),
    DataExclusao DATETIME
);

-- 2. Trigger acionado logo após um DELETE
DELIMITER $$

CREATE TRIGGER trg_Clientes_AfterDelete
AFTER DELETE ON Clientes
FOR EACH ROW
BEGIN
    -- Usa OLD para capturar os dados do cliente que foi deletado
    INSERT INTO ClientesExcluidos (Codigo, Nome, Email, DataExclusao)
    VALUES (OLD.Codigo, OLD.Nome, OLD.Email, NOW());
END$$

DELIMITER ;

-- Como testar:
-- Deletando um cliente:
DELETE FROM Clientes WHERE Codigo = 1;

-- Verificando se ele foi gravado na lixeira:
SELECT * FROM ClientesExcluidos;


/*
Exemplo 3: AFTER INSERT — Atualização Automática de Preço em Vendas
Objetivo: Ao registrar uma venda na tabela Vendas, se o campo ValorVenda for inserido como NULL ou 0, o trigger busca o preço cadastrado na tabela Produtos e preenche o valor correto automaticamente.

*/

DELIMITER $$

CREATE TRIGGER trg_Vendas_AfterInsert_PrecoPadrao
BEFORE INSERT ON Vendas
FOR EACH ROW
BEGIN
    -- Se o valor da venda não for informado, busca o preço atual na tabela Produtos
    IF NEW.ValorVenda IS NULL OR NEW.ValorVenda = 0 THEN
        SET NEW.ValorVenda = (
            SELECT ValorVenda 
            FROM Produtos 
            WHERE Codigo = NEW.Produto
        );
    END IF;
END$$

DELIMITER ;
-- Como testar:

SQL
-- Insere uma venda omitindo o valor (usando NULL)
INSERT INTO Vendas (Cliente, Produto, DataVenda, Quantidade, ValorVenda)
VALUES (2, 3, NOW(), 1, NULL);

-- O MySQL preencherá automaticamente o valor cadastrado no Produto 3:
SELECT * FROM Vendas ORDER BY Codigo DESC LIMIT 1;