CREATE DATABASE IF NOT EXISTS presenca_escolar;
USE presenca_escolar;

CREATE TABLE curso (
    id_curso INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    carga_horaria INT NOT NULL
);

CREATE TABLE turma (
    id_turma INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL,
    ano_letivo INT NOT NULL,
    id_curso INT NOT NULL,
    FOREIGN KEY (id_curso) REFERENCES curso(id_curso)
);

CREATE TABLE aluno (
    id_aluno INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    data_nascimento DATE NOT NULL,
    email VARCHAR(100) NOT NULL,
    id_turma INT NOT NULL,
    FOREIGN KEY (id_turma) REFERENCES turma(id_turma)
);

CREATE TABLE matricula (
    id_matricula INT PRIMARY KEY AUTO_INCREMENT,
    data_matricula DATE NOT NULL,
    situacao VARCHAR(30) NOT NULL,
    id_aluno INT NOT NULL UNIQUE,
    FOREIGN KEY (id_aluno) REFERENCES aluno(id_aluno)
);

CREATE TABLE professor (
    id_professor INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    especialidade VARCHAR(100) NOT NULL
);

CREATE TABLE disciplina (
    id_disciplina INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    carga_horaria INT NOT NULL,
    id_professor INT NOT NULL,
    FOREIGN KEY (id_professor) REFERENCES professor(id_professor)
);

CREATE TABLE periodo (
    id_periodo INT PRIMARY KEY AUTO_INCREMENT,
    descricao VARCHAR(50) NOT NULL
);

CREATE TABLE sala (
    id_sala INT PRIMARY KEY AUTO_INCREMENT,
    numero VARCHAR(20) NOT NULL,
    capacidade INT NOT NULL
);

CREATE TABLE aula (
    id_aula INT PRIMARY KEY AUTO_INCREMENT,
    data_aula DATE NOT NULL,
    horario TIME NOT NULL,
    id_disciplina INT NOT NULL,
    id_professor INT NOT NULL,
    id_turma INT NOT NULL,
    id_sala INT NOT NULL,
    id_periodo INT NOT NULL,
    FOREIGN KEY (id_disciplina) REFERENCES disciplina(id_disciplina),
    FOREIGN KEY (id_professor) REFERENCES professor(id_professor),
    FOREIGN KEY (id_turma) REFERENCES turma(id_turma),
    FOREIGN KEY (id_sala) REFERENCES sala(id_sala),
    FOREIGN KEY (id_periodo) REFERENCES periodo(id_periodo)
);

CREATE TABLE presenca (
    id_presenca INT PRIMARY KEY AUTO_INCREMENT,
    status VARCHAR(20) NOT NULL,
    id_aluno INT NOT NULL,
    id_aula INT NOT NULL,
    FOREIGN KEY (id_aluno) REFERENCES aluno(id_aluno),
    FOREIGN KEY (id_aula) REFERENCES aula(id_aula)
);

INSERT INTO curso (nome, carga_horaria) VALUES
('Desenvolvimento de Sistemas', 1200),
('Administracao', 1000),
('Informatica', 1100),
('Logistica', 900),
('Mecanica', 1300),
('Enfermagem', 1200),
('Eletrotecnica', 1150),
('Marketing', 900),
('Recursos Humanos', 850),
('Contabilidade', 1000);

INSERT INTO turma (nome, ano_letivo, id_curso) VALUES
('DS1', 2026, 1),
('DS2', 2026, 1),
('ADM1', 2026, 2),
('INFO1', 2026, 3),
('LOG1', 2026, 4),
('MEC1', 2026, 5),
('ENF1', 2026, 6),
('ELET1', 2026, 7),
('MKT1', 2026, 8),
('RH1', 2026, 9);

INSERT INTO aluno (nome, data_nascimento, email, id_turma) VALUES
('Joao Silva', '2008-03-10', 'joao@gmail.com', 1),
('Maria Oliveira', '2007-07-15', 'maria@gmail.com', 1),
('Carlos Souza', '2008-01-20', 'carlos@gmail.com', 2),
('Ana Lima', '2007-09-11', 'ana@gmail.com', 2),
('Pedro Santos', '2008-06-05', 'pedro@gmail.com', 3),
('Julia Costa', '2007-12-18', 'julia@gmail.com', 3),
('Lucas Rocha', '2008-04-22', 'lucas@gmail.com', 4),
('Fernanda Alves', '2007-08-30', 'fernanda@gmail.com', 4),
('Bruno Martins', '2008-11-02', 'bruno@gmail.com', 5),
('Camila Pereira', '2007-02-14', 'camila@gmail.com', 5);

INSERT INTO matricula (data_matricula, situacao, id_aluno) VALUES
('2026-01-10', 'Ativa', 1),
('2026-01-10', 'Ativa', 2),
('2026-01-11', 'Ativa', 3),
('2026-01-11', 'Ativa', 4),
('2026-01-12', 'Ativa', 5),
('2026-01-12', 'Ativa', 6),
('2026-01-13', 'Ativa', 7),
('2026-01-13', 'Ativa', 8),
('2026-01-14', 'Ativa', 9),
('2026-01-14', 'Ativa', 10);

INSERT INTO professor (nome, especialidade) VALUES
('Ricardo Gomes', 'Programacao'),
('Patricia Mendes', 'Banco de Dados'),
('Roberto Lima', 'Administracao'),
('Juliana Castro', 'Logistica'),
('Felipe Almeida', 'Mecanica'),
('Mariana Torres', 'Enfermagem'),
('Eduardo Nunes', 'Eletrotecnica'),
('Sabrina Dias', 'Marketing'),
('Renato Barros', 'Recursos Humanos'),
('Helena Cardoso', 'Contabilidade');

INSERT INTO disciplina (nome, carga_horaria, id_professor) VALUES
('Programacao Web', 80, 1),
('Banco de Dados', 60, 2),
('Gestao Empresarial', 70, 3),
('Transporte e Logistica', 50, 4),
('Mecanica Industrial', 90, 5),
('Primeiros Socorros', 60, 6),
('Instalacoes Eletricas', 80, 7),
('Marketing Digital', 60, 8),
('Gestao de Pessoas', 70, 9),
('Contabilidade Basica', 80, 10);

INSERT INTO periodo (descricao) VALUES
('Matutino'),
('Vespertino'),
('Noturno'),
('Integral'),
('Sabado');

INSERT INTO sala (numero, capacidade) VALUES
('A101', 40),
('A102', 35),
('B201', 30),
('B202', 45),
('Lab01', 25),
('Lab02', 28),
('C301', 40),
('C302', 38),
('Auditorio', 100),
('Oficina01', 30);

INSERT INTO aula (data_aula, horario, id_disciplina, id_professor, id_turma, id_sala, id_periodo) VALUES
('2026-03-01', '08:00:00', 1, 1, 1, 5, 1),
('2026-03-01', '10:00:00', 2, 2, 1, 5, 1),
('2026-03-02', '08:00:00', 1, 1, 2, 1, 1),
('2026-03-02', '19:00:00', 3, 3, 3, 2, 3),
('2026-03-03', '14:00:00', 4, 4, 4, 3, 2),
('2026-03-03', '20:00:00', 5, 5, 5, 10, 3),
('2026-03-04', '09:00:00', 2, 2, 2, 5, 1),
('2026-03-04', '15:00:00', 3, 3, 3, 2, 2),
('2026-03-05', '08:30:00', 4, 4, 4, 3, 1),
('2026-03-05', '19:30:00', 5, 5, 5, 10, 3),
('2026-03-06', '08:00:00', 6, 6, 7, 7, 1),
('2026-03-06', '14:00:00', 7, 7, 8, 6, 2),
('2026-03-07', '09:00:00', 8, 8, 9, 8, 1),
('2026-03-07', '10:30:00', 9, 9, 10, 9, 1),
('2026-03-08', '19:00:00', 10, 10, 3, 4, 3),
('2026-03-08', '20:30:00', 1, 1, 1, 5, 3),
('2026-03-09', '08:00:00', 2, 2, 2, 5, 1),
('2026-03-09', '14:00:00', 3, 3, 3, 2, 2),
('2026-03-10', '08:00:00', 4, 4, 4, 3, 1),
('2026-03-10', '19:00:00', 5, 5, 5, 10, 3);

INSERT INTO presenca (status, id_aluno, id_aula) VALUES
('Presente', 1, 1),
('Presente', 2, 1),
('Falta', 1, 2),
('Presente', 2, 2),
('Atraso', 3, 3),
('Presente', 4, 3),
('Presente', 5, 4),
('Falta', 6, 4),
('Presente', 7, 5),
('Presente', 8, 5),
('Atraso', 9, 6),
('Presente', 10, 6),
('Presente', 3, 7),
('Falta', 4, 7),
('Presente', 5, 8),
('Presente', 6, 8),
('Atraso', 7, 9),
('Presente', 8, 9),
('Presente', 9, 10),
('Falta', 10, 10);


SELECT nome, carga_horaria FROM curso;
SELECT nome, ano_letivo FROM turma;
SELECT nome, email FROM aluno;
SELECT data_matricula, situacao FROM matricula;
SELECT nome, especialidade FROM professor;
SELECT nome, carga_horaria FROM disciplina;
SELECT descricao FROM periodo;
SELECT numero, capacidade FROM sala;
SELECT data_aula, horario FROM aula;
SELECT status FROM presenca;


SELECT turma.nome, curso.nome
FROM turma, curso
WHERE turma.id_curso = curso.id_curso;

SELECT aluno.nome, turma.nome
FROM aluno, turma
WHERE aluno.id_turma = turma.id_turma;

SELECT aluno.nome, matricula.situacao
FROM aluno, matricula
WHERE aluno.id_aluno = matricula.id_aluno;

SELECT disciplina.nome, professor.nome
FROM disciplina, professor
WHERE disciplina.id_professor = professor.id_professor;

SELECT aula.data_aula, disciplina.nome
FROM aula, disciplina
WHERE aula.id_disciplina = disciplina.id_disciplina;

SELECT aula.data_aula, turma.nome
FROM aula, turma
WHERE aula.id_turma = turma.id_turma;

SELECT aula.data_aula, sala.numero
FROM aula, sala
WHERE aula.id_sala = sala.id_sala;

SELECT aula.data_aula, periodo.descricao
FROM aula, periodo
WHERE aula.id_periodo = periodo.id_periodo;

SELECT presenca.status, aluno.nome
FROM presenca, aluno
WHERE presenca.id_aluno = aluno.id_aluno;

SELECT presenca.status, aula.data_aula
FROM presenca, aula
WHERE presenca.id_aula = aula.id_aula;


SELECT aluno.nome, turma.nome, curso.nome
FROM aluno, turma, curso
WHERE aluno.id_turma = turma.id_turma
AND turma.id_curso = curso.id_curso;

SELECT professor.nome, disciplina.nome, aula.data_aula
FROM professor, disciplina, aula
WHERE professor.id_professor = disciplina.id_professor
AND disciplina.id_disciplina = aula.id_disciplina;

SELECT professor.nome, disciplina.nome, turma.nome
FROM professor, disciplina, turma, aula
WHERE professor.id_professor = aula.id_professor
AND disciplina.id_disciplina = aula.id_disciplina
AND turma.id_turma = aula.id_turma;

SELECT aluno.nome, aula.data_aula, presenca.status
FROM aluno, aula, presenca
WHERE aluno.id_aluno = presenca.id_aluno
AND aula.id_aula = presenca.id_aula;

SELECT aula.data_aula, sala.numero, periodo.descricao
FROM aula, sala, periodo
WHERE aula.id_sala = sala.id_sala
AND aula.id_periodo = periodo.id_periodo;

SELECT aluno.nome, turma.nome, matricula.situacao
FROM aluno, turma, matricula
WHERE aluno.id_turma = turma.id_turma
AND aluno.id_aluno = matricula.id_aluno;

SELECT disciplina.nome, professor.nome, sala.numero, aula.horario
FROM disciplina, professor, sala, aula
WHERE disciplina.id_disciplina = aula.id_disciplina
AND professor.id_professor = aula.id_professor
AND sala.id_sala = aula.id_sala;

SELECT curso.nome, turma.nome, aula.data_aula
FROM curso, turma, aula
WHERE curso.id_curso = turma.id_curso
AND turma.id_turma = aula.id_turma;

SELECT aluno.nome, disciplina.nome, presenca.status
FROM aluno, presenca, aula, disciplina
WHERE aluno.id_aluno = presenca.id_aluno
AND presenca.id_aula = aula.id_aula
AND aula.id_disciplina = disciplina.id_disciplina;

SELECT aluno.nome, professor.nome, disciplina.nome, presenca.status
FROM aluno, professor, disciplina, aula, presenca
WHERE aluno.id_aluno = presenca.id_aluno
AND presenca.id_aula = aula.id_aula
AND aula.id_professor = professor.id_professor
AND aula.id_disciplina = disciplina.id_disciplina;


SELECT nome, email
FROM aluno
WHERE id_turma = 1;

SELECT nome, carga_horaria
FROM disciplina
WHERE carga_horaria >= 70;

SELECT data_aula, horario
FROM aula
WHERE data_aula = '2026-03-01';

SELECT status, id_aluno, id_aula
FROM presenca
WHERE status = 'Falta';

SELECT nome, especialidade
FROM professor
WHERE especialidade = 'Banco de Dados';


SELECT nome, email
FROM aluno
ORDER BY nome;

SELECT nome, carga_horaria
FROM curso
ORDER BY carga_horaria DESC;

SELECT nome, especialidade
FROM professor
ORDER BY especialidade;

SELECT data_aula, horario
FROM aula
ORDER BY data_aula, horario;

SELECT numero, capacidade
FROM sala
ORDER BY capacidade DESC;


SELECT turma.nome, COUNT(aluno.id_aluno) AS total_alunos
FROM turma, aluno
WHERE turma.id_turma = aluno.id_turma
GROUP BY turma.nome;

SELECT curso.nome, COUNT(turma.id_turma) AS total_turmas
FROM curso, turma
WHERE curso.id_curso = turma.id_curso
GROUP BY curso.nome;

SELECT professor.nome, COUNT(disciplina.id_disciplina) AS total_disciplinas
FROM professor, disciplina
WHERE professor.id_professor = disciplina.id_professor
GROUP BY professor.nome;

SELECT disciplina.nome, COUNT(aula.id_aula) AS total_aulas
FROM disciplina, aula
WHERE disciplina.id_disciplina = aula.id_disciplina
GROUP BY disciplina.nome;

SELECT presenca.status, COUNT(presenca.id_presenca) AS total_registros
FROM presenca
GROUP BY presenca.status;