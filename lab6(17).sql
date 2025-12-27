-- Змінити фільтр: включити читачів, зареєстрованих після 2005-01-01, зберігаючи WITH CHECK OPTION

ALTER VIEW RecentlyRegisteredReaders AS
SELECT
    ReaderID, Surname, Name, DateOfRegistration, ReaderCategory
FROM
    Readers
WHERE
    DateOfRegistration >= '2005-01-01' 
WITH CHECK OPTION;
