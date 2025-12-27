-- Змінити фільтр: включити також категорію "Art Album".

ALTER VIEW OnlyFiction AS
SELECT
    LiteratureItemID, Name, Authors, YearOfPublication, LiteratureCategory
FROM
    Literature
WHERE
    LiteratureCategory IN (N'Fiction', N'Art Album');

