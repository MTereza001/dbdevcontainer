 -- C1. Um comando SELECT para listar todos os campos de todos os registros de uma tabela.
  SELECT * FROM Disciplina;
-- C2. Um comando SELECT para listar alguns campos dos registros que satisfazem uma condição simples.
SELECT nome, carga_horaria
FROM Disciplina
WHERE carga_horaria >= 60;
-- C3. Um comando SELECT para listar alguns campos dos registros que satisfazer uma condição composta.
SELECT id_aluno, id_oferta, nota, perc_presenca
FROM Aluno_Oferta
WHERE nota >= 7
  AND perc_presenca >= 75;
-- C4. Um comando SELECT usando GROUP BY com os campos dos registros que satisfazem uma condição.
SELECT id_oferta,
       COUNT(*)  AS total_alunos,
       AVG(nota) AS media_nota
FROM Aluno_Oferta
WHERE perc_presenca >= 75
GROUP BY id_oferta;
-- C5. Um comando SELECT contendo como condição outro SELECT (SELECTs aninhados).
SELECT nome, email
FROM Usuario
WHERE id IN (
    SELECT "user"
    FROM Aluno
    WHERE status = 'Ativo'
);
