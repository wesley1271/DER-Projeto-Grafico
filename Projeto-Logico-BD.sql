create database projeto_portfolio;
use projeto_portfolio;

create table usuario (
id_usuario serial primary key,
nome_usuario varchar (30) not null,
email varchar (30) unique not null,
senha varchar (60) not null
);

create table projeto (
id_projeto serial primary key,
id_criador int not null,
titulo varchar (50) not null,
foreign key (id_criador) references usuario(id_usuario) on delete cascade
);

create table linguagem (
id_linguagem serial primary key,
nome_linguagem varchar (30) unique not null
);

create table projeto_linguagem (
id_projeto int not null,
id_linguagem int not null,
primary key (id_projeto, id_linguagem ),
foreign key (id_projeto) references projeto(id_projeto) on delete cascade,
foreign key (id_linguagem) references linguagem(id_linguagem) on delete cascade 
);

create table projeto_usuario (
id_projeto int not null,
id_usuario int not null,
primary key (id_projeto, id_usuario),
foreign key (id_projeto) references projeto(id_projeto) on delete cascade,
foreign key (id_usuario) references usuario(id_usuario) on delete cascade
);