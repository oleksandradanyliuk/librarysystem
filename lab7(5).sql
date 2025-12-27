--Створити процедуру, яка перевіряє, чи існує читач з заданим ID. Процедура має повернути 1, якщо читач знайдений, або 0, якщо не знайдений.

CREATE PROCEDURE CheckReaderExists
    @ReaderID INT
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM Readers WHERE ReaderID = @ReaderID)
    BEGIN
        RETURN 1; 
    END
    ELSE
    BEGIN
        RETURN 0; -- Читач не знайдений
    END
END
GO
DECLARE @Status INT;
EXEC @Status = CheckReaderExists @ReaderID = 3;
SELECT N'Статус (ID 3):' AS Result, @Status AS StatusCode; 

EXEC @Status = CheckReaderExists @ReaderID = 999;
SELECT N'Статус (ID 999):' AS Result, @Status AS StatusCode; 
