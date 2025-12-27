-- Реагує на зміну місця роботи/навчання читача і повідомляє про оновлення.

CREATE TRIGGER trg_UpdateReaderWorkplace
ON Readers
AFTER UPDATE
AS
BEGIN
    IF UPDATE(PlaceOfWorkOrStudy)
    BEGIN
        DECLARE @ReaderID INT, @NewPlace NVARCHAR(255);
        SELECT @ReaderID = ReaderID, @NewPlace = PlaceOfWorkOrStudy FROM inserted;
        PRINT N'Місце роботи/навчання оновлено для читача ID ' + CAST(@ReaderID AS NVARCHAR) + N': ' + @NewPlace;
    END
END;
UPDATE Readers
SET PlaceOfWorkOrStudy = N'Odesa National University'
WHERE ReaderID = 11;
SELECT * FROM Readers;
