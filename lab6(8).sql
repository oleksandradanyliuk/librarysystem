-- Створити перегляд для читачів, зареєстрованих після 2015-01-01, і гарантувати, що будь-яка спроба вставити чи оновити рядок через цей перегляд дотримується цієї умови.

CREATE VIEW RecentlyRegisteredReaders AS
SELECT
    ReaderID, Surname, Name, DateOfRegistration
FROM
    Readers
WHERE
    DateOfRegistration >= '2015-01-01'
WITH CHECK OPTION; 

