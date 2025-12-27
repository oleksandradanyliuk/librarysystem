-- Додати агрегатну функцію AVG для демонстрації зміни неоновлюваного перегляду.

ALTER VIEW LiteratureCountByRoom AS
SELECT
    RR.Name AS RoomName, COUNT(L.LiteratureItemID) AS TotalItems,
    AVG(L.NumberOfPages) AS AvgPagesInRoom, RR.NumberOfSeats
FROM
    ReadingRooms RR
JOIN
    Literature L ON RR.RoomID = L.RoomID
GROUP BY
    RR.Name, RR.NumberOfSeats;

