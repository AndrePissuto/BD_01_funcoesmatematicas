create database funcoes;
use funcoes;


create table aluno (
    idaluno int auto_increment primary key,
    ra char(8) not null unique,
    nome varchar(45),
    email varchar(45)
);

create table professor (
    idprofessor int auto_increment primary key,
    nome varchar(45),
    disciplina varchar(45)
) auto_increment = 10000;


create table avaliacao (
    idavaliacao int auto_increment primary key,
    data date,
    hora time,
    nota decimal(4,2)
);

create table grupo (
    idgrupo int auto_increment primary key,
    nome varchar(45),
    descricao varchar(500),
    aluno_idaluno int,
    avaliacao_idavaliacao int,
    foreign key (aluno_idaluno) references aluno(idaluno),
    foreign key (avaliacao_idavaliacao) references avaliacao(idavaliacao)
);

create table avaliacao_professor (
    avaliacao_idavaliacao int,
    professor_idprofessor int,
    primary key (avaliacao_idavaliacao, professor_idprofessor),
    foreign key (avaliacao_idavaliacao) references avaliacao(idavaliacao),
    foreign key (professor_idprofessor) references professor(idprofessor)
);

create table grupo_professor (
    grupo_idgrupo int,
    professor_idprofessor int,
    primary key (grupo_idgrupo, professor_idprofessor),
    foreign key (grupo_idgrupo) references grupo(idgrupo),
    foreign key (professor_idprofessor) references professor(idprofessor)
);


insert into aluno (ra, nome, email) values
('03261021', 'joao', 'joao@email.com'),
('03261034', 'maria', 'maria@email.com'),
('03261078', 'pedro', 'pedro@email.com'),
('03261067', 'ana', 'ana@email.com');

insert into professor (nome, disciplina) values
('vivian', 'bd'),
('caramico', 'pi'),
('frizza', 'alc');

insert into avaliacao (data, hora, nota) values
('2026-01-01', '10:00:00', 8.5),
('2026-01-01', '11:00:00', 9.0),
('2026-01-02', '10:00:00', 7.5),
('2026-01-02', '11:00:00', 8.0);

insert into grupo (nome, descricao, aluno_idaluno, avaliacao_idavaliacao) values
('grupo a', 'projeto 1', 1, 1),
('grupo b', 'projeto 2', 3, 3);

insert into avaliacao_professor (avaliacao_idavaliacao, professor_idprofessor) values
(1, 10000),
(1, 10001),
(2, 10000),
(2, 10002),
(3, 10001),
(3, 10002),
(4, 10000),
(4, 10001);

insert into grupo_professor (grupo_idgrupo, professor_idprofessor) values
(1, 10000),
(1, 10001),
(2, 10001),
(2, 10002);

-- 3
select * from grupo;
select * from aluno;
select * from professor;
select * from avaliacao;
select * from avaliacao_professor;
select * from grupo_professor;

-- 4
select g.*, a.* from grupo g join aluno a on a.idaluno = g.aluno_idaluno;

-- 5
select g.*, a.*
from grupo g
join aluno a on a.idaluno = g.aluno_idaluno
where g.idgrupo = 2;

-- 5
select round(avg(nota),2) as media
from avaliacao;

-- 4
select min(nota) as menor, max(nota) as maior
from avaliacao;

-- 5
select sum(nota) as soma
from avaliacao;

-- 6
select p.*, g.*, av.data, av.hora
from avaliacao av
join avaliacao_professor ahp on ahp.avaliacao_idavaliacao = av.idavaliacao
join professor p on p.idprofessor = ahp.professor_idprofessor
join grupo g on g.idgrupo = av.idavaliacao;

-- 7
select p.*, g.*, av.data, av.hora
from avaliacao av
join avaliacao_professor ahp on ahp.avaliacao_idavaliacao = av.idavaliacao
join professor p on p.idprofessor = ahp.professor_idprofessor
join grupo g on g.idgrupo = av.idavaliacao
where g.idgrupo = 1;

-- 8
select g.nome
from grupo g
join avaliacao av on av.idavaliacao = g.avaliacao_idavaliacao
join avaliacao_professor ahp on ahp.avaliacao_idavaliacao = av.idavaliacao
where ahp.professor_idprofessor = 10000;

-- 9
select g.*, a.*, p.*, av.data, av.hora
from grupo g
join aluno a on a.idaluno = g.aluno_idaluno
join avaliacao av on av.idavaliacao = g.avaliacao_idavaliacao
join avaliacao_professor ahp on ahp.avaliacao_idavaliacao = av.idavaliacao
join professor p on p.idprofessor = ahp.professor_idprofessor;