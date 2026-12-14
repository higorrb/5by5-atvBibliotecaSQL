INSERT INTO Livro (ISBN, Titulo, Editora, Ano_Publicacao, Quantidade)
VALUES
('9788535902778', 'O Senhor dos Aneis', 'HarperCollins', 1954, 5),
('9788535914849', 'Dom Casmurro', 'Companhia das Letras', 1899, 3),
('9788576573005', 'Harry Potter e a Pedra Filosofal', 'Rocco', 1997, 8),
('9788532530783', 'O Pequeno Principe', 'Agir', 1943, 4),
('9786555320353', '1984', 'Companhia das Letras', 1949, 6);

INSERT INTO Autor (Nome, Nacionalidade)
VALUES
('J.R.R. Tolkien', 'Britanica'),
('Machado de Assis', 'Brasileira'),
('J.K. Rowling', 'Britanica'),
('Antoine de Saint-Exupery', 'Francesa'),
('George Orwell', 'Britanica');

INSERT INTO Autor_Livro (ID_Autor, ISBN)
VALUES
(1, '9788535902778'),
(2, '9788535914849'),
(3, '9788576573005'),
(4, '9788532530783'),
(5, '9786555320353');

INSERT INTO Usuario (Nome, Email, Telefone)
VALUES
('Joao Silva', 'joao@universidade.edu.br', '11987654321'),
('Maria Santos', 'maria@universidade.edu.br', '11987654322'),
('Pedro Oliveira', 'pedro@universidade.edu.br', '11987654323'),
('Ana Costa', 'ana@universidade.edu.br', '11987654324');

EXEC SP_Realizar_Emprestimo
    @id_usuario = 1,
    @isbn = '9788535902778';

EXEC SP_Realizar_Emprestimo
    @id_usuario = 1,
    @isbn = '9788535914849';

EXEC SP_Realizar_Emprestimo
    @id_usuario = 1,
    @isbn = '9788576573005';
    
EXEC SP_Realizar_Devolucao
    @codigo = 5;

EXEC sp_verificar_emprestimos

select * from livro
select * from autor_livro
select * from usuario

SELECT
    E.Codigo,
    U.Nome AS Usuario,
    L.Titulo AS Livro,
    E.Data_Emprestimo,
    E.Data_Devolucao,
    E.Data_Dev_Real,
    E.Status
FROM Emprestimo E
JOIN Usuario U
ON E.ID_Usuario = U.ID_Usuario
JOIN Livro L
ON E.ISBN = L.ISBN;