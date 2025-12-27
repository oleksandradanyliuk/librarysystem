--  Реагує на видалення запису про видану книгу та повідомляє про видалення.

CREATE TRIGGER trg_DeleteBorrowedBook
ON BorrowedBooks
AFTER DELETE
AS
BEGIN
    DECLARE @BorrowedID INT;
    SELECT @BorrowedID = BorrowedID FROM deleted;
    PRINT N'Запис про видану книгу видалено, BorrowedID = ' + CAST(@BorrowedID AS NVARCHAR);
END;


DELETE FROM BorrowedBooks
WHERE BorrowedID = 16;
