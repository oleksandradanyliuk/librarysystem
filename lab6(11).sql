-- Змінити умову фільтрації: залишити зали з місткістю 70 і більше місць.

ALTER VIEW HighCapacityRooms AS
SELECT
    RoomID, Name, LibraryID, NumberOfSeats
FROM
    ReadingRooms
WHERE
    NumberOfSeats >= 70;

