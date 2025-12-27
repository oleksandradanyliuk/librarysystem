--- Аналіз кількості місць та персоналу в бібліотеках
SELECT 
    LibraryID,
    COUNT(*) AS TotalRooms,
    AVG(NumberOfSeats) AS AvgSeats,
    SUM(NumberOfEmployees) AS TotalEmployees
FROM ReadingRooms
GROUP BY LibraryID
HAVING AVG(NumberOfSeats) >
       (SELECT AVG(NumberOfSeats) FROM ReadingRooms)
ORDER BY AvgSeats DESC;


-- Порівняння залів за поверхами
SELECT 
    Floor,
    MAX(NumberOfSeats) AS MaxSeats,
    MIN(NumberOfSeats) AS MinSeats,
    COUNT(*) AS RoomsCount
FROM ReadingRooms
GROUP BY Floor
HAVING COUNT(*) > 
       (SELECT COUNT(*) FROM ReadingRooms WHERE Floor = 1);



-- Аналіз тривалості роботи читальних залів
SELECT 
    Name AS RoomName,
    OpeningHour,
    ClosingHour,
    (CAST(SUBSTRING(ClosingHour, 1, 2) AS INT) -
     CAST(SUBSTRING(OpeningHour, 1, 2) AS INT)) AS WorkingHours
FROM ReadingRooms
WHERE 
    (CAST(SUBSTRING(ClosingHour, 1, 2) AS INT) -
     CAST(SUBSTRING(OpeningHour, 1, 2) AS INT)) >
    (SELECT AVG(
       CAST(SUBSTRING(ClosingHour, 1, 2) AS INT) -
       CAST(SUBSTRING(OpeningHour, 1, 2) AS INT)
     ) FROM ReadingRooms);


-- Статистика літератури за категоріями
SELECT 
    LiteratureCategory AS Category,
    COUNT(*) AS TotalItems,
    AVG(NumberOfPages) AS AvgPages,
    MAX(YearOfPublication) AS LatestYear
FROM Literature
GROUP BY LiteratureCategory
HAVING COUNT(*) >
       (SELECT COUNT(*) FROM Literature WHERE LiteratureCategory = 'Fiction');


-- Кількість виданих книжок на читача
SELECT 
    ReaderID,
    COUNT(*) AS BooksBorrowed,
    MIN(DateOfIssue) AS FirstBorrowing,
    MAX(DateOfIssue) AS LastBorrowing
FROM BorrowedBooks
GROUP BY ReaderID
HAVING COUNT(*) >= 
       (SELECT AVG(cnt)
        FROM (SELECT COUNT(*) AS cnt
              FROM BorrowedBooks GROUP BY ReaderID) AS X);



-- Аналіз книжок за роками видання
SELECT 
    YearOfPublication,
    COUNT(*) AS ItemsCount,
    SUM(NumberOfPages) AS TotalPages,
    AVG(NumberOfPages) AS AvgPages
FROM Literature
GROUP BY YearOfPublication
HAVING AVG(NumberOfPages) >
       (SELECT AVG(NumberOfPages) FROM Literature);


-- Порівняння популярності залів та категорій літератури
SELECT 
    'Rooms' AS Source,
    RoomID AS EntityID,
    (SELECT COUNT(*) FROM Literature L WHERE L.RoomID = R.RoomID) AS UsageCount
FROM ReadingRooms R

UNION ALL

SELECT 
    'Categories' AS Source,
    NULL AS EntityID,
    COUNT(*) AS UsageCount
FROM Literature
GROUP BY LiteratureCategory;

-- Порівняння активності читачів і наповненості залів
SELECT 
    'Readers' AS Source,
    ReaderID AS ID,
    COUNT(*) AS Metric
FROM BorrowedBooks
GROUP BY ReaderID
HAVING COUNT(*) >
       (SELECT AVG(cnt)
        FROM (SELECT COUNT(*) AS cnt FROM BorrowedBooks GROUP BY ReaderID) AS X)

UNION

SELECT 
    'Rooms' AS Source,
    RoomID AS ID,
    COUNT(*) AS Metric
FROM Literature
GROUP BY RoomID
HAVING COUNT(*) >
      (SELECT AVG(cnt)
       FROM (SELECT COUNT(*) AS cnt FROM Literature GROUP BY RoomID) AS Y);


-- Узагальнення літератури та читачів
SELECT 
    'BooksAfter2020' AS GroupName,
    YearOfPublication AS Value,
    COUNT(*) AS Amount
FROM Literature
WHERE YearOfPublication >= 2020
GROUP BY YearOfPublication

UNION

SELECT
    'StudentReaders' AS GroupName,
    NULL AS Value,
    COUNT(*) AS Amount
FROM Readers
WHERE ReaderCategory = 'Student';
