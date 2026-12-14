CREATE OR ALTER PROCEDURE SP_Verificar_Emprestimos
AS
BEGIN
    BEGIN TRY

        -- atualizar para atrsado o status dos emprestimos
        UPDATE Emprestimo
        SET Status = 'Atrasado'
        WHERE Status = 'Ativo'
        AND Data_devolucao < GETDATE();

    END TRY
    BEGIN CATCH

        THROW;

    END CATCH;
END;