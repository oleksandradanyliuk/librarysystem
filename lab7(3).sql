-- Створити процедуру, яка приймає рік публікації (@Year) і повертає загальну кількість книг, виданих у цьому році, через вихідний параметр (@TotalCount).
CREATE PROCEDURE CountLiteratureByYear
    @Year INT,  @TotalCount INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT
        @TotalCount  = COUNT(LiteratureItemID)
    FROM
        Literature
    WHERE
        YearOfPublication = @Year;
END;

DECLARE @Count INT;
EXEC CountLiteratureByYear
    @Year = 2021,
    @TotalCount  = @Count OUTPUT;

SELECT N'Кількість книг, виданих у 2021 році:' AS Result, @Count AS TotalItems;
