-- Створити процедуру, яка повертає інформацію про читальні зали, фільтруючи їх за ідентифікатором бібліотеки (@LibraryID). Якщо ідентифікатор не вказано, процедура повертає список усіх залів. 

CREATE PROCEDURE GetRoomsByLibrary
    @LibraryID INT = NULL  
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT
        RoomID, Name, NumberOfSeats, Floor
    FROM
        ReadingRooms
    WHERE
        LibraryID = ISNULL(@LibraryID, LibraryID);
END; 

EXEC GetRoomsByLibrary @LibraryID = 1;

EXEC GetRoomsByLibrary;
