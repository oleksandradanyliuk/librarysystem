-- Додати обчислюване поле, яке показує рік реєстрації читача.

ALTER VIEW ReaderAgeView AS
SELECT
    ReaderID, Surname, Name, DateOfBirth,
    DATEDIFF(YEAR, DateOfBirth, GETDATE()) AS CurrentAge,
    YEAR(DateOfRegistration) AS RegistrationYear 
FROM
    Readers
WHERE
    DateOfBirth IS NOT NULL;


