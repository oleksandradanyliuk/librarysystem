--Створити процедуру, яка приймає ID виданої книги (@BorrowedID) і повертає прізвище читача, назву книги та назву бібліотеки, де знаходиться ця книга.

CREATE PROCEDURE GetBorrowedBookDetails
    @BorrowedID INT
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT
        R.Surname + N' ' + R.Name AS ReaderFullName,
        Lit.Name AS BookName, Lib.Name AS LibraryName, BB.DateOfIssue
    FROM
        BorrowedBooks BB 
    JOIN
        Readers R ON BB.ReaderID = R.ReaderID 
    JOIN
        Literature Lit ON BB.LiteratureItemID = Lit.LiteratureItemID 
    JOIN
        ReadingRooms RR ON Lit.RoomID = RR.RoomID
    JOIN
        Libraries Lib ON RR.LibraryID = Lib.LibraryID
    WHERE
        BB.BorrowedID =  @BorrowedID;
END; 

--Виклик процедури
EXEC GetBorrowedBookDetails  @BorrowedID = 10;

