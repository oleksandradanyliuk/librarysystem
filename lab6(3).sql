-- Назви високомістких залів у Києві.

CREATE VIEW KyivHighCapacityRoomNames AS
SELECT
    HCR.Name AS RoomName, LBC.Name AS LibraryName
FROM
    HighCapacityRooms HCR
JOIN
    LibrariesInBigCities LBC ON HCR.LibraryID = LBC.LibraryID
WHERE
    LBC.City = N'Kyiv';     

