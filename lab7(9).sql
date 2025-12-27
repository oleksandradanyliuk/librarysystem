--Створити процедуру, яка оновлює місце роботи/навчання читача (Readers) і одночасно перевіряє, чи є у нього видані книги (BorrowedBooks), щоб занести цей факт у лог.

CREATE PROCEDURE UpdateReaderWorkplace
    @ReaderID INT,
    @NewPlace NVARCHAR(255)
AS
BEGIN
    SET NOCOUNT ON;
-- Оновлення основної таблиці (Readers)
    UPDATE Readers
    SET PlaceOfWorkOrStudy = @NewPlace
    WHERE ReaderID = @ReaderID;
    
    IF @@ROWCOUNT = 0
    BEGIN
        PRINT N'Помилка: Читач з ID ' + CAST(@ReaderID AS NVARCHAR) + N' не знайдений.';
        RETURN -1;
    END
-- Перевірка другої таблиці (BorrowedBooks)
    IF EXISTS (SELECT 1 FROM BorrowedBooks WHERE ReaderID = @ReaderID)
    BEGIN
        PRINT N'Увага: Читач має активні видачі. Місце роботи оновлено, але вимагає додаткової перевірки.';
--  В реальному житті тут був би INSERT в таблицю логування
    END
    
    SELECT N'Місце роботи успішно оновлено для читача ID ' + CAST(@ReaderID  AS NVARCHAR) AS Status;
END;

-- Виклик процедури
EXEC UpdateReaderWorkplace @ReaderID = 1, @NewPlace = N'Kyiv National University of Technology';

