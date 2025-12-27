-- Створити перегляд, який підраховує кількість одиниць літератури в кожному читальному залі, використовуючи агрегатну функцію, що зробить його неоновлюваним.
CREATE VIEW LiteratureCountByRoom AS
SELECT
    RR.Name AS RoomName, COUNT(L.LiteratureItemID) AS TotalItems, 
    RR.NumberOfSeats
FROM
    ReadingRooms RR
JOIN
    Literature L ON RR.RoomID = L.RoomID
GROUP BY
    RR.Name, RR.NumberOfSeats;
