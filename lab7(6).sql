--Створити процедуру, яка повертає кількість місць у читальному залі, використовуючи RETURN для виведення значення, якщо кількість місць менше 100. Якщо більше або дорівнює 100, повертає -1 (код помилки). 

CREATE PROCEDURE GetRoomSeatsCount
    @RoomID INT
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @Seats INT;
    
    SELECT @Seats = NumberOfSeats
    FROM ReadingRooms
    WHERE RoomID = @RoomID;
    
    IF @Seats IS NULL
        RETURN -99; -- Зал не знайдено

    IF @Seats < 100
        RETURN @Seats; -- Повертаємо фактичну кількість місць
    ELSE
        RETURN -1; -- Код: Кількість місць занадто велика
END
GO
--  Виклик (Зал 1: 120 місць -  поверне 1)
DECLARE @SeatsStatus INT;
EXEC @SeatsStatus = GetRoomSeatsCount @RoomID= 1;
SELECT N'Статус/Місця (Зал 1):' AS Result,@SeatsStatus AS Value;
-- Виклик (Зал 6: 45 місць -  поверне 45)
EXEC @SeatsStatus = GetRoomSeatsCount @RoomID = 6;
SELECT N'Статус/Місця (Зал 6):' AS Result, @SeatsStatus AS Value; 
