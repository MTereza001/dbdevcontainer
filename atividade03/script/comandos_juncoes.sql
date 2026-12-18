-- D1. Um comando SELECT para exibir alguns dados dos registros de DUAS tabelas usando algum operador de junção qualificada (ex. INNER JOIN).
SELECT u.nome, p.titulacao, p.data_contratacao
FROM Professor p
INNER JOIN Usuario u ON u.id = p."user";

-- D2. Um comando SELECT para exibir alguns dados dos registros de TRÊS tabelas usando os operadores de junção qualificada (ex. INNER JOIN).
SELECT u.nome  AS aluno,
       ao.nota,
       ao.perc_presenca
FROM Aluno_Oferta ao
INNER JOIN Aluno   a ON a.id = ao.id_aluno
INNER JOIN Usuario u ON u.id = a."user";

-- D3. Um comando SELECT para exibir alguns dados dos registros das tabelas usando algum operadores de junção externa (ex. OUTER LEFT ou OUTER RIGHT JOIN).
SELECT d.nome, od.sala, od.horario
FROM Disciplina d
LEFT OUTER JOIN Oferta_Disciplina od ON od.id_disciplina = d.id;

-- D4. Um comando SELECT para exibir alguns dados dos registros de tabelas usando o operador de junção qualificada FULL OUTER JOIN.
SELECT p.id        AS id_professor,
       p.titulacao,
       od.id       AS id_oferta,
       od.sala,
       od.horario
FROM Professor p
FULL OUTER JOIN Oferta_Disciplina od ON od.id_professor = p.id;
