-- ID Бібліотек у великих містах.

CREATE VIEW BigCityLibraryIDs AS
SELECT
    LibraryID, Name
FROM
    LibrariesInBigCities;
