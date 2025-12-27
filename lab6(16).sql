-- Додати до вибірки поле ReaderCategory.

ALTER VIEW BasicReaderContacts AS
SELECT
    ReaderID, Surname, Name, ReaderCategory
FROM
    Readers;

