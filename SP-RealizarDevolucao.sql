CREATE OR ALTER PROCEDURE SP_Realizar_Devolucao
    @codigo int
AS
BEGIN
    BEGIN TRY

        -- verificar se o emprestimo existe
        IF NOT EXISTS (
            SELECT Codigo
            FROM Emprestimo
            WHERE Codigo = @codigo
        )
        BEGIN
            THROW 50005, 'emprestimo nao encontrado', 1;
        END;

        -- verificar se o emprestimo ja foi devolvido
        IF EXISTS (
            SELECT Codigo
            FROM Emprestimo
            WHERE Codigo = @codigo
              AND Data_Dev_Real IS NOT NULL
        )
        BEGIN
            THROW 50006, 'livro ja foi devolvido', 1;
        END;

        -- registrar a devolucao
        UPDATE Emprestimo
        SET Data_Dev_Real = GETDATE(),
            Status = 'Devolvido'
        WHERE Codigo = @codigo;

        -- atualizar quantidade do livro
        UPDATE Livro
        SET Quantidade += 1
        WHERE ISBN = (
            SELECT ISBN
            FROM Emprestimo
            WHERE Codigo = @codigo
        );

    END TRY
    BEGIN CATCH

        THROW;

    END CATCH;
END;