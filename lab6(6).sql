-- Створити перегляд, що відображає лише літературу категорії "Fiction".

CREATE VIEW OnlyFiction AS
SELECT
    LiteratureItemID, Name, Authors, YearOfPublication
FROM
    Literature
WHERE
    LiteratureCategory = N'Fiction'; 
