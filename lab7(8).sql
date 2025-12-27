--Створити процедуру, яка приймає ID читального залу (@RoomID) та повертає назву залу, назву бібліотеки, до якої він належить, та загальну кількість книг, що зберігаються в цьому залі.


CREATE PROCEDURE GetRoomStatistics
    @RoomID INT
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT
        RR.Name AS RoomName, L.Name AS LibraryName, RR.NumberOfSeats,
        COUNT(Lit.LiteratureItemID) AS TotalBooksInRoom
    FROM
        ReadingRooms RR 
    JOIN
        Libraries L ON RR.LibraryID = L.LibraryID 
    LEFT JOIN
        Literature Lit ON RR.RoomID = Lit.RoomID
    WHERE
        RR.RoomID = @RoomID
    GROUP BY
        RR.Name, L.Name, RR.NumberOfSeats;
END;

-- Виклик процедури
EXEC GetRoomStatistics @RoomID = 2;