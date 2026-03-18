CREATE DATABASE if not exists Revisao;
Use Revisao;

CREATE TABLE if not exists Aluno(
	Nome_Aluno varchar(15) NOT NULL,
	Numero_Aluno int NOT NULL,
	Tipo_Aluno char(1),
	Curso varchar(30),
	primary key(Numero_Aluno)
);

CREATE TABLE if not exists Disciplina(
	Nome_Disciplina varchar(40) NOT NULL,
	Numero_Disciplina varchar(7) NOT NULL,
    Creditos int,
	Departamento varchar(15),
	primary key(Numero_Disciplina)
);

CREATE TABLE if not exists Turma(
	IDTurma int NOT NULL,
	Numero_Disciplina varchar(7),
	Ano varchar(15),
    Professor varchar(15),
    primary key (IDTurma),
    foreign key (Numero_Disciplina) references Disciplina (Numero_Disciplina) 
    on update cascade
    on delete cascade
);

CREATE TABLE if not exists Historico_Escolar(
	Numero_Aluno int NOT NULL,
    IDTurma int NOT NULL,
    Nota int NOT NULL,
    foreign key (Numero_Aluno) references Aluno (Numero_Aluno)
    on update cascade
    on delete cascade,
	foreign key (IDTurma) references Turma (IDTurma)
    on update cascade
    on delete cascade,
    primary key (Numero_Aluno, IDTurma)
);

INSERT INTO Aluno value("Silva", 17, 1, "Ciência da Computação");
INSERT INTO Aluno value("Braga", 8, 2, "Ciência da Computação");

INSERT INTO Disciplina value("Introdução a Ciência da Computação", "CC130", 4, "CC");
INSERT INTO Disciplina value("Estrutura de Dados", "CC3320", 4, "CC");
INSERT INTO Disciplina value("Matemática Discreta", "MAT2410", 3, "MAT");
INSERT INTO Disciplina value("Banco de Dados", "Cc3380", 3, "CC");

INSERT INTO Turma value(85, "MAT2410", "SEGUNDO", "2015", "Kleber");
INSERT INTO Turma value(92, "CC1310", "SEGUNDO", "2015", "Anderson");
INSERT INTO Turma value(102, "CC3320", "PRIMEIRO", "2016", "Carlos");
INSERT INTO Turma value(112, "MAT2410", "SEGUNDO", "2016", "Anderson");
INSERT INTO Turma value(135, "CC3380", "SEGUNDO", "2016", "Santos");

INSERT INTO Historico_Escolar value(17, 112, "B");
INSERT INTO Historico_Escolar value(17, 119, "C");
INSERT INTO Historico_Escolar value(8, 85, "A");
INSERT INTO Historico_Escolar value(8, 92, "A");
INSERT INTO Historico_Escolar value(8, 102, "B");
INSERT INTO Historico_Escolar value(8, 135, "A");

