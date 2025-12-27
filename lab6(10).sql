-- Додати до перегляду адресу бібліотеки.

ALTER VIEW LibrariesInBigCities AS
SELECT
    LibraryID, Name, Address, City
FROM
    Libraries
WHERE
    City IN (N'Kyiv', N'Kharkiv');

