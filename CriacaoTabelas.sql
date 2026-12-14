Create table Livro
(
	ISBN char(13) NOT NULL,
	Titulo varchar(100) NOT NULL,
	Editora varchar(100),
	Ano_Publicacao int,
	Quantidade int,

	constraint pk_livro primary key(ISBN)
);

Create Table Autor
(
	ID_Autor int identity(1,1) NOT NULL,
	Nome varchar(100)NOT NULL,
	Nacionalidade varchar(50),

	constraint pk_autor primary key(ID_Autor)
);

Create Table Autor_Livro
(
	ID_Autor int,
	ISBN char(13),

	constraint pk_autor_livro primary key(ID_Autor,ISBN),
	constraint fk_autor_autor_livro foreign key(ID_Autor) references Autor(ID_Autor),
	constraint fk_livro_autor_livro foreign key(ISBN) references Livro(ISBN)
);


create table Usuario
(
	ID_Usuario int identity(1,1) not null,
	Nome varchar(100) not null,
	Email varchar(100) not null,
	Telefone char(11),
	Data_Cadastro date not null default GETDATE(),

	constraint pk_usuario primary key(ID_Usuario)
);

create table Emprestimo
(
	Codigo int identity(1,1) not null,
  	ID_Usuario int not null,
	ISBN char(13) NOT NULL,
	Data_Emprestimo datetime2 not null default GETDATE(),
	Data_Devolucao datetime2 not null,
	Data_Dev_Real datetime2,
	Status varchar(20) not null default ('Ativo'),

  	constraint pk_Emprestimo primary key(Codigo),
	constraint fk_usuario_emprestimo foreign key(Id_usuario) references usuario(id_usuario),
	constraint fk_livro_emprestimo foreign key(ISBN) references Livro(ISBN)
);





