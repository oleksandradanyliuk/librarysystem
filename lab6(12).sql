-- Змінити перегляд, щоб включити ідентифікатор кімнати (RoomID).

ALTER VIEW KyivHighCapacityRoomNames AS
SELECT
    HCR.RoomID,  HCR.Name AS RoomName, LBC.Name AS LibraryName
FROM
    HighCapacityRooms HCR
JOIN
    LibrariesInBigCities LBC ON HCR.LibraryID = LBC.LibraryID
WHERE
    LBC.City = N'Kyiv';
