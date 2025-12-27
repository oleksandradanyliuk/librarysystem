-- Відображає прізвище читача та його поточний вік у роках.

CREATE VIEW ReaderAgeView AS
SELECT
    ReaderID, Surname, Name, DateOfBirth,
    DATEDIFF(YEAR, DateOfBirth, GETDATE()) AS CurrentAge 
FROM
    Readers
WHERE
    DateOfBirth IS NOT NULL;


