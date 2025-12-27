-- Створити процедуру, яка приймає ID читача (@ReaderID) і повертає його прізвище (@ReaderSurname) та дату реєстрації (@RegDate) через вихідні параметри.

CREATE PROCEDURE GetReaderDetails
    @ReaderID INT,  @ReaderSurname NVARCHAR(100) OUTPUT, 
    @RegDate DATE OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT
        @ReaderSurname  = Surname,
        @RegDate  = DateOfRegistration
    FROM
        Readers
    WHERE
        ReaderID = @ReaderID ;
END; 

DECLARE @Surname NVARCHAR(100);
DECLARE @Registration DATE;

EXEC GetReaderDetails
    @ReaderID = 5,
    @ReaderSurname = @Surname OUTPUT,
    @RegDate = @Registration OUTPUT;

SELECT 
    N'Читач ID 5:' AS ReaderInfo, 
    @Surname AS Surname, 
    @Registration AS RegistrationDate;


