# Sistema de Gestão de Presença Escolar

🇧🇷 **Português** \| [🇺🇸 English](#school-attendance-management-system)

## 🇧🇷 Português

### Sobre o projeto

O **Sistema de Gestão de Presença Escolar** é um projeto acadêmico de
Banco de Dados desenvolvido com o objetivo de modelar a organização de
uma instituição de ensino e registrar informações relacionadas a cursos,
turmas, alunos, professores, disciplinas, aulas e presenças.

O projeto utiliza **MySQL** e demonstra a criação de um banco de dados
relacional, a definição de chaves primárias e estrangeiras, a inserção
de dados de exemplo e a elaboração de consultas SQL para recuperar e
relacionar informações.

Projeto desenvolvido no 2º bimestre do Curso Técnico em Informática, na disciplina de Banco de Dados no 2 ano do ensino médio dos colégios UNIVAP.

### Tecnologias utilizadas

-   **MySQL** --- criação e gerenciamento do banco de dados.
-   **SQL** --- definição das tabelas, relacionamentos, inserção de
    dados e consultas.

### Estrutura do banco de dados

O banco de dados `presenca_escolar` contém 10 tabelas:

  -----------------------------------------------------------------------
  Tabela                              Descrição
  ----------------------------------- -----------------------------------
  `curso`                             Armazena os cursos oferecidos.

  `turma`                             Registra as turmas e seus
                                      respectivos cursos.

  `aluno`                             Armazena os dados dos alunos e sua
                                      turma.

  `matricula`                         Registra a matrícula e a situação
                                      de cada aluno.

  `professor`                         Armazena os dados dos professores e
                                      suas especialidades.

  `disciplina`                        Registra as disciplinas e os
                                      professores responsáveis.

  `periodo`                           Identifica os períodos das aulas.

  `sala`                              Armazena as salas e suas
                                      capacidades.

  `aula`                              Registra as aulas, relacionando
                                      disciplina, professor, turma, sala
                                      e período.

  `presenca`                          Registra a situação de presença de
                                      cada aluno em uma aula.
  -----------------------------------------------------------------------

### Relacionamentos principais

-   Um curso pode possuir várias turmas.
-   Uma turma pode possuir vários alunos.
-   Cada matrícula está associada a um aluno.
-   Um professor pode ser responsável por disciplinas.
-   Uma disciplina pode possuir várias aulas.
-   Uma aula está associada a uma turma, uma sala e um período.
-   A tabela `presenca` relaciona alunos e aulas, registrando o status
    da presença.

Os relacionamentos são implementados por meio de chaves estrangeiras
(`FOREIGN KEY`).

### Funcionalidades e consultas SQL

O script SQL inclui:

-   Criação do banco de dados e das 10 tabelas.
-   Definição de chaves primárias, estrangeiras e restrições.
-   Inserção de dados de exemplo.
-   Consultas para listar informações de cada tabela.
-   Consultas que relacionam dados de diferentes tabelas por meio das
    condições de relacionamento no `WHERE`.
-   Consultas com filtros (`WHERE`) e ordenação (`ORDER BY`).
-   Consultas com funções de agregação, como `COUNT()`, e agrupamento
    com `GROUP BY`.

As consultas foram elaboradas seguindo a proposta do exercício, sem
utilizar a sintaxe explícita `JOIN` nem subconsultas (`SUBSELECT`).

### Como executar

1.  Instale e abra um gerenciador de banco de dados compatível com
    MySQL, como o MySQL Workbench.
2.  Abra o arquivo SQL do projeto.
3.  Execute o script para criar o banco `presenca_escolar`, as tabelas e
    inserir os dados de exemplo.
4.  Execute as consultas disponíveis no final do script para explorar os
    dados.

> **Observação:** execute o script em um ambiente de desenvolvimento ou
> em um banco de dados de testes, pois ele cria e popula a estrutura do
> projeto.

### Objetivo acadêmico

Este projeto foi desenvolvido como atividade da disciplina de Banco de
Dados, com foco em modelagem relacional, relacionamentos entre
entidades, integridade referencial e prática de consultas SQL.

------------------------------------------------------------------------

## 🇺🇸 English

### About the project

The **School Attendance Management System** is an academic Database
project designed to model the organization of an educational institution
and store information about courses, classes, students, teachers,
subjects, lessons, and attendance records.

The project uses **MySQL** and demonstrates relational database
creation, primary and foreign key definitions, sample data insertion,
and SQL queries to retrieve and relate information.

Built during the 2rd term of the Technical Course in Computer Science, for the Databases class during my 2nd year of high school at UNIVAP.

### Technologies used

-   **MySQL** --- database creation and management.
-   **SQL** --- table definitions, relationships, data insertion, and
    queries.

### Database structure

The `presenca_escolar` database contains 10 tables:

  -----------------------------------------------------------------------
  Table                               Description
  ----------------------------------- -----------------------------------
  `curso`                             Stores the courses offered by the
                                      institution.

  `turma`                             Stores class groups and their
                                      corresponding courses.

  `aluno`                             Stores student information and
                                      their class group.

  `matricula`                         Records each student's enrollment
                                      and status.

  `professor`                         Stores teacher information and
                                      areas of expertise.

  `disciplina`                        Stores subjects and their
                                      responsible teachers.

  `periodo`                           Identifies lesson periods.

  `sala`                              Stores classroom information and
                                      capacity.

  `aula`                              Records lessons, linking subjects,
                                      teachers, class groups, rooms, and
                                      periods.

  `presenca`                          Records each student's attendance
                                      status for a lesson.
  -----------------------------------------------------------------------

### Main relationships

-   A course can have multiple class groups.
-   A class group can have multiple students.
-   Each enrollment is associated with a student.
-   A teacher can be responsible for subjects.
-   A subject can have multiple lessons.
-   A lesson is associated with a class group, a room, and a period.
-   The `presenca` table connects students and lessons, recording
    attendance status.

These relationships are implemented using foreign keys (`FOREIGN KEY`).

### Features and SQL queries

The SQL script includes:

-   Database and table creation.
-   Primary keys, foreign keys, and constraints.
-   Sample data insertion.
-   Queries to retrieve information from individual tables.
-   Queries that relate data from multiple tables through relationship
    conditions in the `WHERE` clause.
-   Filtering with `WHERE` and sorting with `ORDER BY`.
-   Aggregate queries using functions such as `COUNT()` and grouping
    with `GROUP BY`.

The queries follow the assignment's requirements and do not use explicit
`JOIN` syntax or subqueries (`SUBSELECT`).

### How to run

1.  Install and open a MySQL-compatible database management tool, such
    as MySQL Workbench.
2.  Open the project's SQL file.
3.  Run the script to create the `presenca_escolar` database, its
    tables, and the sample records.
4.  Run the queries at the end of the script to explore the data.

> **Note:** run the script in a development or test environment, as it
> creates and populates the project's database structure.

### Academic purpose

This project was developed as part of a Database course assignment,
focusing on relational modeling, entity relationships, referential
integrity, and SQL query practice.
