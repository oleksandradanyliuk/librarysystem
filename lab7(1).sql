-- Створити процедуру, яка приймає назву категорії літератури (@Category) і повертає всі книги цієї категорії.

CREATE PROCEDURE GetLiteratureByCategory
    @Category NVARCHAR(100) 
AS
BEGIN
    SET NOCOUNT ON;     
    SELECT
        LiteratureItemID, Name, Authors, YearOfPublication
    FROM
        Literature
    WHERE
        LiteratureCategory = @Category;
END;

EXEC GetLiteratureByCategory @Category = N'Textbook';