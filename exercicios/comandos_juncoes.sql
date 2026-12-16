-- 1. Listar o nome, e-mail e crm dos médicos.
SELECT p.nome, p.e-mail, m.crm FROM Medico AS m
INNER JOIN Pessoa AS p
  ON m.cpf = p.cpf;


-- 2. Listar o nome, e-mail e senha dos pacientes.
SELECT nome, e-mail, senha FROM Pessoa AS pes
INNER JOIN Paciente AS pac
  ON pac.cpf = pes.cpf;


-- 3. Listar os CRM dos médicos e as descrições das suas respectivas especialidades.
SELECT m.crm, e.descricao FROM Medico AS m
INNER JOIN Medico_Especialidade AS me
  ON m.cpf = me.cpf_medico
INNER JOIN Especialidade AS e
  ON me.id_especialidade = e.identificador;


-- 4. Listar o crm de todos os médicos cardiologistas.
SELECT m.crm FROM Medico AS m
INNER JOIN Medico_Especialidade AS me
  ON m.crm = me.crm
INNER JOIN Especialidade AS esp
  ON me.id_especialidade = esp.identificador
WHERE esp.nome = 'Cardiologista';


-- 5. Listar o nome, CPF, crm e senha dos pacientes que também são médicos.
SELECT pe.nome, pe.cpf, m.crm, pa.senha
FROM Pessoa AS pe
INNER JOIN Paciente AS pa
    ON pe.cpf = pa.cpf
INNER JOIN Medico AS m
    ON pe.cpf = m.cpf;


-- 6. Listar o nome dos médicos e as respectivas quantidades de consultas agendadas.
SELECT p.nome, COUNT(ag.cpf_medico) AS quantidade_consultas FROM Medico AS m
INNER JOIN Pessoa AS p
    ON m.cpf = p.cpf
LEFT JOIN Agendamento AS ag
    ON m.cpf = ag.cpf_medico
GROUP BY m.cpf, p.nome;


-- 7. Listar as especialidades e a quantidade de médicos cadastrados nessa especialidade.
SELECT esp.descricao, COUNT(me.cpf_medico) AS quantidade_medicos
FROM Especialidade AS esp
LEFT JOIN Medico_Especialidade AS me
    ON me.id_especialidade = esp.id
GROUP BY esp.id, esp.descricao;


-- 8. Listar os dados dos agendamentos, exibindo: (a) o nome e e-mail do paciente, (b) data/hora e valor da consulta, e (c) o nome e crm dos médicos.
SELECT pessoa_paciente.nome AS nome_paciente, pessoa_paciente.email AS email_paciente, ag.data_hora_consulta, ag.valor_consulta, pessoa_medico.nome AS nome_medico, med.crm
FROM Agendamento AS ag
INNER JOIN Paciente AS pac
    ON ag.cpf_paciente = pac.cpf
INNER JOIN Pessoa AS pessoa_paciente
    ON pac.cpf = pessoa_paciente.cpf
INNER JOIN Medico AS med
    ON ag.cpf_medico = med.cpf
INNER JOIN Pessoa AS pessoa_medico
    ON med.cpf = pessoa_medico.cpf;


-- 9. Listar a data/hora das consultas agendadas para todos os cardiologistas  cadastrados.  
SELECT ag.data_hora_consulta FROM Agendamento AS ag
INNER JOIN Medico AS m
    ON ag.cpf_medico = m.cpf
INNER JOIN Medico_Especialidade AS me
    ON m.cpf = me.cpf_medico
INNER JOIN Especialidade AS e
    ON me.id_especialidade = e.id
WHERE e.descricao = 'Cardiologia';

  
-- 10. Listar o nome e CRM dos médicos e a média das suas consultas agendadas para o mês de dezembro/2020.
SELECT p.nome, m.crm, AVG(ag.valor_consulta) AS media_consultas
FROM Medico AS m
INNER JOIN Pessoa AS p
    ON m.cpf = p.cpf
LEFT JOIN Agendamento AS ag
    ON m.cpf = ag.cpf_medico AND ag.data_hora_consulta >= '2020-12-01' AND ag.data_hora_consulta < '2021-01-01'
GROUP BY m.cpf, p.nome, m.crm;
