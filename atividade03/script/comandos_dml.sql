
-- B1.1 Um comando INSERT para inserir 5 registros em cada uma das tabelas que compõem o modelo relacional.
INSERT INTO Usuario (id, nome, senha, email, telefone, data_nasc, matricula) VALUES
(1,  'Ana Souza',      'senha123', 'ana.souza@uni.edu.br',      '84999990001', '2003-04-12', '2024000001'),
(2,  'Bruno Lima',     'senha123', 'bruno.lima@uni.edu.br',     '84999990002', '2002-09-30', '2024000002'),
(3,  'Carla Dias',     'senha123', 'carla.dias@uni.edu.br',     NULL,          '2004-01-18', '2024000003'),
(4,  'Diego Alves',    'senha123', 'diego.alves@uni.edu.br',    '84999990004', '2003-11-05', '2024000004'),
(5,  'Elisa Rocha',    'senha123', 'elisa.rocha@uni.edu.br',    '84999990005', '2002-06-22', '2024000005'),
(6,  'Fabio Mendes',   'senha123', 'fabio.mendes@uni.edu.br',   '84999990006', '1980-03-14', '2010000001'),
(7,  'Giovana Pires',  'senha123', 'giovana.pires@uni.edu.br',  '84999990007', '1975-08-27', '2008000002'),
(8,  'Henrique Costa', 'senha123', 'henrique.costa@uni.edu.br', NULL,          '1985-12-02', '2012000003'),
(9,  'Isabela Nunes',  'senha123', 'isabela.nunes@uni.edu.br',  '84999990009', '1979-05-19', '2009000004'),
(10, 'Joao Ferreira',  'senha123', 'joao.ferreira@uni.edu.br',  '84999990010', '1983-10-08', '2011000005');

-- B1.2
INSERT INTO Aluno (id, data_ingresso, status, "user") VALUES
(1, '2024-02-01', 'A', 1),
(2, '2024-02-01', 'A', 2),
(3, '2023-08-01', 'A', 3),
(4, '2022-02-01', 'I', 4),
(5, '2024-08-01', 'A', 5);

-- B1.3
INSERT INTO Professor (id, titulacao, data_contratacao, "user") VALUES
(1, 'Doutor',       '2012-03-01', 6),
(2, 'Mestre',       '2015-08-15', 7),
(3, 'Doutor',       '2010-02-01', 8),
(4, 'Especialista', '2018-07-10', 9),
(5, 'Mestre',       '2020-01-20', 10);

-- B1.4
INSERT INTO Disciplina (id, nome, carga_horaria, requisito) VALUES
(1, 'Logica',     60,  NULL),
(2, 'Algoritmos', 80,  1),
(3, 'Calculo I',  90,  NULL),
(4, 'BD',         80,  2),
(5, 'Redes',      60,  NULL);

-- B1.5
INSERT INTO Oferta_Disciplina (id, sala, horario, id_professor, id_disciplina) VALUES
(1, 101,  800, 1, 1),
(2, 102, 1000, 2, 2),
(3, 201, 1400, 3, 3),
(4, 202, 1900, 4, 4),
(5, 301, 2100, 5, 5);

-- B1.6
INSERT INTO Aluno_Oferta (id, perc_presenca, nota, id_aluno, id_oferta) VALUES
(1, 95, 9,    1, 1),
(2, 80, 7,    2, 2),
(3, 70, 4,    3, 3),
(4, 88, NULL, 4, 4),
(5, 100, 10,  5, 5);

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
