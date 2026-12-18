-- A1
CREATE TABLE Usuario (

);

-- A2
CREATE TABLE Aluno (

);

-- A3
CREATE TABLE Professor (

);

-- A4
CREATE TABLE Disciplina (

);

-- A5
CREATE TABLE Oferta_Disciplina (

);

-- A6
CREATE TABLE Aluno_Oferta (

);


-- B1.1 Um comando INSERT para inserir 5 registros em cada uma das tabelas que compõem o modelo relacional.
INSERT INTO Usuario
VALUES (), (), (), (), ();

-- B1.2
INSERT INTO Aluno
VALUES (), (), (), (), ();

-- B1.3
INSERT INTO Professor
VALUES (), (), (), (), ();

-- B1.4
INSERT INTO Disciplina 
VALUES (), (), (), (), ();

-- B1.5
INSERT INTO Oferta_Disciplina
VALUES (), (), (), (), ();

-- B1.6
INSERT INTO Aluno_Oferta
VALUES (), (), (), (), ();

-- B2. Um comando UPDATE para atualizar um campo de todos os registros de uma tabela.
UPDATE FROM Usuario VALUES senha = "123123"

-- B3. Um comando UPDATE para atualizar um campo dos registros que satisfazem uma condição simples.
UPDATE FROM Aluno VALUES nome = "Alfredo Silva" 
WHERE nome = "Pedro Henrique";

-- B4. Um comando UPDATE para atualizar um campo dos registros que satisfazer uma condição composta.
UPDATE Aluno
SET status = 'Inativo'
WHERE data_ingresso < '2020-01-01'
  AND status = 'Ativo';
-- - B5. Um comando UPDATE para atualizar dois campos dos registros que satisfazem uma condição.
UPDATE Oferta_Disciplina
SET sala = 'Sala 204',
    horario = '19:00'
WHERE id_professor = 3;
-- B6. Um comando UPDATE para atualizar um campo usando o antigo valor desse campo.
UPDATE Disciplina
SET carga_horaria = carga_horaria + 10
WHERE carga_horaria < 60;
-- B7. Um comando UPDATE para atualizar um campo usando uma função.
UPDATE Usuario
SET nome = UPPER(nome)
WHERE id = 1;
-- B8. Um comando DELETE para remover todos os registros de uma tabela.
DELETE FROM Aluno_Oferta;
-- B9. Um comando DELETE para remover os registros que satisfazem uma condição simples.
DELETE FROM Aluno_Oferta
WHERE nota < 3;
-- B10. Um comando DELETE para remover os registros que satisfazer uma condição composta.
DELETE FROM Aluno_Oferta
WHERE nota < 5
  AND perc_presenca < 75;
-- B11. Um comando DELETE para remover um campo usando uma função.
 DELETE FROM Usuario
WHERE LENGTH(senha) < 6;
