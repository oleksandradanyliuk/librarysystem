-- Реагує на додавання нового читача і виводить повідомлення про реєстрацію.
CREATE TRIGGER trg_NewReader
ON Readers
AFTER INSERT
AS
BEGIN
    DECLARE @ReaderName NVARCHAR(100);
    SELECT @ReaderName = Name FROM inserted;
    PRINT N'Новий читач доданий: ' + @ReaderName;
END;



INSERT INTO Readers (ReaderID, Surname, Name, SecondName, ReaderCategory, PlaceOfWorkOrStudy, DateOfBirth, DateOfRegistration)
VALUES (11, N'Shevchenko', N'Oleksiy', N'Petrovych', N'Student', N'Kyiv University', '2005-01-15', '2025-12-21');
SELECT * FROM Readers;
