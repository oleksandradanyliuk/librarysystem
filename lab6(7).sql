-- Створити перегляд, що містить лише ID, прізвище та ім'я читача, приховуючи конфіденційні дані (дати народження, місце роботи).

CREATE VIEW BasicReaderContacts AS
SELECT
    ReaderID, Surname, Name 
FROM
    Readers;

