-- 1. Listar todos os dados de todas as pessoas cadastradas.
SELECT * FROM Pessoa;
  

-- 2. Listar nome, email e data de nascimento das pessoas cadastradas.
SELECT nome, email, data_de_nascimento FROM Pessoa;


-- 3. Listar nome, email e data de nascimento da 3a à 8a pessoa cadastrada.
SELECT nome, email, data_de_nascimento FROM Pessoa 
  OFFSET 3 LIMIT 6;


-- 4. Listar nome, email e idade das pessoas cadastradas.
SELECT nome, email, idade FROM Pessoa;


-- 5. Listar a quantidade de agendamentos.
SELECT count(*) AS quantidade FROM Agendamento;


-- 6. Listar a data/hora das consultas e os respectivos valores com desconto de 5%. Os valores devem ser precedidos com "R$". Por exemplo: R$ 150.00.
SELECT data_hora_consulta, concat('R$', valor_da_consulta*0,95) AS valor_desconto FROM Agendamento;


-- 7. Listar nome, cpf e email dos pacientes que não possuem plano de saúde.
SELECT nome, cpf, email FROM Pessoa INNER JOIN Paciente
  ON Pessoa.cpf = Paciente.cpf
WHERE Paciente.plano_de_saude = false;


-- 8. Listar os dados dos agendamentos registrados para o mesmo o mês da consulta.
SELECT * FROM Agendamento
WHERE EXTRACT(MONTH FROM data_hora_consulta) = EXTRACT(MONTH FROM data_hora_agendamento);


-- 9. Listar cpf, nome e email dos pacientes que não possuem telefone.
SELECT cpf, nome, email FROM Pessoa
WHERE telefone is NULL;

 
-- 10. Listar a data das consultas cujo o valor está entre R$ 50.00 e R$ 100.00.
SELECT concat('R$', data_hora_consulta) AS valor_in_range FROM Agendamento
WHERE valor IN (50, 100);


-- 11. Listar cpf, nome e email dos pacientes que moram em "Natal".
SELECT cpf, nome, email FROM Pessoa INNER JOIN Paciente
  ON Pessoa.cpf = Paciente.cpf
  AND Pessoa.endereco = "Natal";


-- 12. Listar cpf, nome, email e data de nascimento dos pacientes ordenados pela data de nascimento.
SELECT data_de_nascimento, cpf, nome, email FROM Pessoa INNER JOIN Paciente
  ON Pessoa.cpf = Paciente.cpf
ORDER BY Pessoa.data_de_nascimento;


-- 13. Listar a quantidade de pacientes que não possuem plano de saúde.
SELECT count(*) AS quantidade FROM Paciente WHERE plano_de_saude = false;


-- 14. Listar o maior e o menor valor das consultas agendadas para cada dia que contém consulta.
SELECT max(valor) AS maximo, min(valor) AS minimo FROM Agendamento GROUP BY data_hora_consulta;


-- 15. Listar a média dos valores das consultas agendadas para o mês de Dezembro.
SELECT avg(valor) AS media FROM Agendamento
WHERE EXTRACT(MONTH FROM data_hora_consulta) = "December";


-- 16. Listar nome e e-mail das pessoas que agendaram alguma consulta para o dia do seu aniversário.
SELECT nome, email FROM Pessoa INNER JOIN Agendamento
  ON EXTRACT(DAY FROM Pessoa.data_de_nascimento) = EXTRACT(DAY FROM Agendamento.data_hora_consulta)
  AND EXTRACT(MONTH FROM Pessoa.data_de_nascimento) = EXTRACT(MONTH FROM Agendamento.data_hora_consulta)


-- 17. Listar o nome, e-mail, cpf dos médicos e as suas respectivas especialidades.
SELECT Pessoa.nome, Pessoa.email, Medico.cpf, Especialidade.descricao FROM Medico INNER JOIN Pessoa
  ON Medico.cpf = Pessoa.cpf
INNER JOIN Especialidade
  ON Especialidade.identificador = Medico.cpf


-- 18. Listar a quantidade de consultas para cada médico.
SELECT Medico.cpf, count(*) AS quantidade_consultas FROM Agendamento INNER JOIN Medico
  ON Medico.cpf = Agendamento.medico_cpf
GROUP BY Medico.cpf
