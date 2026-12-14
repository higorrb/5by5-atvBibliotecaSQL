CREATE or ALTER PROCEDURE SP_Realizar_Emprestimo
	@id_usuario int,
    @isbn char(13)
AS
BEGIN
	begin TRY
	if NOT EXISTS(select id_usuario from Usuario where id_usuario = @id_usuario)
    BEGIN
    	throw 50001, 'usuario nao encontrado', 1
    END
    
    if NOT EXISTS(select isbn from Livro where isbn = @isbn)
    BEGIN
    	throw 50002, 'livro nao encontrado', 1
    END
    
    --verificar situacao usuario
    IF EXISTS(
      	select id_usuario 
        from Emprestimo 
        where 
   		id_usuario = @id_usuario AND 
        status = 'Atrasado')
   BEGIN
   		throw 50003, 'usuario com pendencia de ATRASO', 1
   END
    
    --verificar quantidade
    DECLARE @quantidade int
    select @quantidade = quantidade from Livro where isbn = @isbn
	
    IF(@quantidade <= 0)
    BEGIN
    	throw 50004, 'quantidade de livros invalida', 1
    END
    
    --insere emprestimo 
    insert Emprestimo(id_usuario, isbn, data_emprestimo, data_devolucao)
    values(@id_usuario, @isbn, GETDATE(), DATEADD(DAY, 7, GETDATE()))
    
    --atualiza a quantidade
    UPDATE Livro
    SET quantidade -= 1
    where isbn = @isbn
    
    END TRY
    BEGIN CATCH
    
    throw
    
    END CATCH
    
END;
