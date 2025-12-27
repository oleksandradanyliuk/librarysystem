-- 1. Декартовий добуток (CROSS JOIN)
-- 1.1 Читачі × Читальні зали
SELECT Readers.ReaderID, Readers.Surname, ReadingRooms.RoomID, ReadingRooms.Name
FROM Readers
CROSS JOIN ReadingRooms;

-- 1.2 Бібліотеки × Література
SELECT Libraries.Name AS LibraryName, Literature.Name AS BookName
FROM Libraries
CROSS JOIN Literature;


-- 2. INNER JOIN (за рівністю)
-- 2.1 Кімнати кожної бібліотеки
SELECT Libraries.Name AS LibraryName, ReadingRooms.Name AS RoomName
FROM Libraries
INNER JOIN ReadingRooms
    ON Libraries.LibraryID = ReadingRooms.LibraryID;



-- 2.2 Інформація про видані книги
SELECT BorrowedBooks.BorrowedID, Readers.Surname, Literature.Name AS BookName
FROM BorrowedBooks
INNER JOIN Readers ON BorrowedBooks.ReaderID = Readers.ReaderID
INNER JOIN Literature ON BorrowedBooks.LiteratureItemID = Literature.LiteratureItemID;



-- 2.3 Література + кімнати
SELECT Literature.Name, ReadingRooms.Name AS RoomName
FROM Literature
INNER JOIN ReadingRooms
    ON Literature.RoomID = ReadingRooms.RoomID;


-- 3. INNER JOIN + WHERE (фільтрація)
-- 3.1 Література, видана студентам
SELECT Readers.Name, Readers.Surname, Literature.Name AS BookName
FROM BorrowedBooks
INNER JOIN Readers ON BorrowedBooks.ReaderID = Readers.ReaderID
INNER JOIN Literature ON BorrowedBooks.LiteratureItemID = Literature.LiteratureItemID
WHERE Readers.ReaderCategory = 'Student';



-- 3.2 Література, видана після 15 вересня 2025
SELECT BorrowedBooks.BorrowedID, Literature.Name, BorrowedBooks.DateOfIssue
FROM BorrowedBooks
INNER JOIN Literature ON BorrowedBooks.LiteratureItemID = Literature.LiteratureItemID
WHERE BorrowedBooks.DateOfIssue > '2025-09-15';



-- 3.3 Кімнати з >70 місцями
SELECT Libraries.Name, ReadingRooms.Name, ReadingRooms.NumberOfSeats
FROM ReadingRooms
INNER JOIN Libraries ON ReadingRooms.LibraryID = Libraries.LibraryID
WHERE ReadingRooms.NumberOfSeats > 70;




-- 4. JOIN трьох таблиць
-- 4.1 Видана література з назвою бібліотеки
SELECT BorrowedBooks.BorrowedID,
       Literature.Name AS BookName,
       Libraries.Name AS LibraryName
FROM BorrowedBooks
JOIN Literature ON BorrowedBooks.LiteratureItemID = Literature.LiteratureItemID
JOIN ReadingRooms ON Literature.RoomID = ReadingRooms.RoomID
JOIN Libraries ON ReadingRooms.LibraryID = Libraries.LibraryID;


-- 4.2 Читач – книга – кімната
SELECT Readers.Surname, Literature.Name AS BookName, ReadingRooms.Name AS RoomName
FROM BorrowedBooks
JOIN Readers ON BorrowedBooks.ReaderID = Readers.ReaderID
JOIN Literature ON BorrowedBooks.LiteratureItemID = Literature.LiteratureItemID
JOIN ReadingRooms ON Literature.RoomID = ReadingRooms.RoomID;


-- 5. Тета-з'єднання
-- Книги з >300 сторінок
SELECT Literature.Name, Literature.NumberOfPages, ReadingRooms.Name AS RoomName
FROM Literature
JOIN ReadingRooms ON Literature.RoomID = ReadingRooms.RoomID
WHERE Literature.NumberOfPages > 300;




-- 6. FULL OUTER JOIN (копії INNER JOIN)
-- 6.1 Бібліотеки + кімнати
SELECT Libraries.Name, ReadingRooms.Name AS RoomName
FROM Libraries
FULL OUTER JOIN ReadingRooms
    ON Libraries.LibraryID = ReadingRooms.LibraryID;

-- 6.2 BorrowedBooks + Readers
SELECT BorrowedBooks.BorrowedID, Readers.Surname
FROM BorrowedBooks
FULL OUTER JOIN Readers
    ON BorrowedBooks.ReaderID = Readers.ReaderID;

-- 6.3 Literature + Rooms
SELECT Literature.Name, ReadingRooms.Name AS RoomName
FROM Literature
FULL OUTER JOIN ReadingRooms
    ON Literature.RoomID = ReadingRooms.RoomID;


-- 7. LEFT OUTER JOIN
-- 7.1 Усі бібліотеки + кімнати
SELECT Libraries.Name, ReadingRooms.Name
FROM Libraries
LEFT JOIN ReadingRooms
    ON Libraries.LibraryID = ReadingRooms.LibraryID;

-- 7.2 Усі читачі + видані книги
SELECT Readers.Surname, BorrowedBooks.BorrowedID
FROM Readers
LEFT JOIN BorrowedBooks
    ON Readers.ReaderID = BorrowedBooks.ReaderID;


-- 8. RIGHT OUTER JOIN
-- 8.1 Кімнати + бібліотеки
SELECT Libraries.Name, ReadingRooms.Name
FROM Libraries
RIGHT JOIN ReadingRooms
    ON Libraries.LibraryID = ReadingRooms.LibraryID;

-- 8.2 Видані книги + читачі
SELECT Readers.Surname, BorrowedBooks.BorrowedID
FROM Readers
RIGHT JOIN BorrowedBooks
    ON Readers.ReaderID = BorrowedBooks.ReaderID;


-- 9. Самоз'єднання (симетричне)
-- Читачі з однаковою категорією (без повторів)
SELECT r1.ReaderID, r1.Surname AS Reader1, r2.ReaderID, r2.Surname AS Reader2, r1.ReaderCategory
FROM Readers r1
JOIN Readers r2
    ON r1.ReaderCategory = r2.ReaderCategory
   AND r1.ReaderID < r2.ReaderID;
