-- Додати місто до вибірки.

ALTER VIEW BigCityLibraryIDs AS
SELECT
    LibraryID, Name, City 
FROM
    LibrariesInBigCities;
