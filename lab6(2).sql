-- Читальні зали з високою місткістю 

CREATE VIEW HighCapacityRooms AS
SELECT
    RoomID, Name, LibraryID, NumberOfSeats
FROM
    ReadingRooms
WHERE
    NumberOfSeats >= 80;

