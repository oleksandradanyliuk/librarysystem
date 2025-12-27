-- Бібліотеки у великих містах 

CREATE VIEW LibrariesInBigCities AS
SELECT
    LibraryID, Name, Address, City
FROM
    Libraries
WHERE
    City IN (N'Kyiv', N'Kharkiv');
