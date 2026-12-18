## Atividade 03 - Modelo de dados

### Modelo Relacional

![Modelo Relacional](modelo_relacional.png)

---

### Dicionário de Dados

**Tabela** : Usuário

*Descrição* : Contas de acesso ao sistema (matrícula e senha).

| Colunas | Descrição | Tipo de Dado | Tamanho | Null | PK | FK | Unique | Identity | Default | Check |
| ------- | --------- | ------------ | ------- | ---- | -- | -- | ------ | -------- | ------- | ----- |
| id | Identificador do usuário | integer | — | ☐ | ☑ | ☐ | ☑ | ☑ | — | — |
| nome | Nome de login | varchar | 150 | ☐ | ☐ | ☐ | ☐ | ☐ | — | — |
| senha | senha | varchar | 100 | ☐ | ☐ | ☐ | ☐ | ☐ | — | — |
| email | E-mail acadêmico | varchar | 254 | ☐ | ☐ | ☐ | ☐ | ☐ | — | — |
| telefone | Telefone para contato | varchar | 12 | ☑ | ☐ | ☐ | ☐ | ☐ | — | — |
| data_nasc | Data de Nascimento | date | —  | ☐ | ☐| ☐| ☐| ☐| — |— |
| matricula | Matrícula | varchar | 12 | ☐ | ☐| ☐| ☑ | ☐| — |— |

---

**Tabela** : Aluno

*Descrição* : Dados dos aluno matriculados

| Colunas | Descrição | Tipo de Dado | Tamanho | Null | PK | FK | Unique | Identity | Default | Check |
| ------- | --------- | ------------ | ------- | ---- | -- | -- | ------ | -------- | ------- | ----- |
| id | Identificador do aluno | integer | — | ☐ | ☑ | ☐ | ☑ | ☑ | — | — |
| data_ingresso | Data de ingresso | date | — | ☐ | ☐ | ☐ | ☐ | ☐ | — | — |
| status | Status do aluno | char | 1 | ☐ | ☐ | ☐ | ☐ | ☐ | — | — |
| user | Chave estrangeira para tabela usuário | integer | — | ☐ | ☐ | ☑ | ☐ | ☐ | — | — |

---

**Tabela** : Professor

*Descrição* : Dados dos professores matriculados

| Colunas | Descrição | Tipo de Dado | Tamanho | Null | PK | FK | Unique | Identity | Default | Check |
| ------- | --------- | ------------ | ------- | ---- | -- | -- | ------ | -------- | ------- | ----- |
| id | Identificador do professor | integer | — | ☐ | ☑ | ☐ | ☑ | ☑ | — | — |
| titulacao | Titulação do professor | varchar | 20 | ☐ | ☐ | ☐ | ☐ | ☐ | — | — |
| data_contratacao | Data de contratação | date | — | ☐ | ☐ | ☐ | ☐ | ☐ | — | — |
| user | Chave estrangeira para tabela usuário | integer | — | ☐ | ☑ | ☐ | ☑ | ☐ | — | — |

---

**Tabela** : Aluno_Oferta

*Descrição* : Tabela de matrícula dos alunos em uma oferta de disciplina

| Colunas | Descrição | Tipo de Dado | Tamanho | Null | PK | FK | Unique | Identity | Default | Check |
| ------- | --------- | ------------ | ------- | ---- | -- | -- | ------ | -------- | ------- | ----- |
| id | Identificador da inscrição do aluno na oferta | integer | — | ☐ | ☑ | ☐ | ☑ | ☑ | — | — |
| perc_presenca | Percentual de presença | integer | — | ☐ | ☐ | ☐ | ☐ | ☐ | — | — |
| nota | Nota do aluno na disciplina ofertada | integer | — | ☑ | ☐ | ☐ | ☐ | ☐ | — | — |
| id_aluno | Chave estrangeira para tabela aluno| integer | — | ☐ | ☐ | ☑ | ☐ | ☐ | — | — |
| id_oferta | Chave estrangeira para tabela oferta_disciplina| integer | — | ☐ | ☐ | ☑ | ☐ | ☐ | — | — |

---

**Tabela** : Oferta_Disciplina

*Descrição* : Contas de acesso ao sistema (matrícula e senha).

| Colunas | Descrição | Tipo de Dado | Tamanho | Null | PK | FK | Unique | Identity | Default | Check |
| ------- | --------- | ------------ | ------- | ---- | -- | -- | ------ | -------- | ------- | ----- |
| id | Identificador da oferta da disciplina | integer | — | ☐ | ☑ | ☐ | ☑ | ☑ | — | — |
| sala | Sala de aula na qual a disciplina é ofertada | integer | — | ☐ | ☐ | ☐ | ☐ | ☐ | — | — |
| horario | Horário em que a disciplina é ofertada | integer | — | ☐ | ☐ | ☐ | ☐ | ☐ | — | — |
| id_professor | Chave estrangeira para tabela professor| — | — | ☐ | ☐ | ☑ | ☐ | ☐ | — | — |
| id_disciplina | Chave estrangeira para tabela disciplina| — | — | ☐ | ☐ | ☑ | ☐ | ☐ | — | — |

---

**Tabela** : Disciplina

*Descrição* : Contas de acesso ao sistema (matrícula e senha).

| Colunas | Descrição | Tipo de Dado | Tamanho | Null | PK | FK | Unique | Identity | Default | Check |
| ------- | --------- | ------------ | ------- | ---- | -- | -- | ------ | -------- | ------- | ----- |
| id | Identificador da disciplina | integer | — | ☐ | ☑ | ☐ | ☑ | ☑ | — | — |
| nome | Nome da disciplina| varchar | 10 | ☐ | ☐ | ☐ | ☐ | ☐ | — | — |
| carga_horaria | Carga horária da disciplina | integer | — | ☐ | ☐ | ☐ | ☐ | ☐ | — | — |
| requisito | Requisito da disciplina | integer | — | ☑ | ☐ | ☑ | ☐ | ☐ | — | — |
