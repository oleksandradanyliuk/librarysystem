-- Реагує на додавання або зміну книги та виводить її назву та категорію.

CREATE TRIGGER trg_LiteratureInsertUpdate
ON Literature
AFTER INSERT, UPDATE
AS
BEGIN
    DECLARE @LitName NVARCHAR(255), @Category NVARCHAR(100);
    SELECT @LitName = Name, @Category = LiteratureCategory FROM inserted;
    PRINT N'Книга оновлена/додана: ' + @LitName + N', категорія: ' +  @Category;
END;


INSERT INTO Literature (LiteratureID, Name, LiteratureCategory, Authors, PublishingHouse, YearOfPublication, NumberOfPages, RoomID)
VALUES (11, N'Physics 101', N'Textbook', N'Bohdanov K.', N'Kyiv Press', 2024, 350, 1);

UPDATE Literature
SET Name = N'Physics 102'
WHERE LiteratureItemID = 11;
