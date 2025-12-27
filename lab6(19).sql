-- INSERT,
SELECT MAX(ReaderID) FROM Readers;
INSERT INTO RecentlyRegisteredReaders (ReaderID, Surname, Name, DateOfRegistration, ReaderCategory)
VALUES (12, N'Hordienko', N'Oleh', '2024-01-01', N'Postgraduate');
SELECT * FROM Readers WHERE ReaderID = 12;

-- Спроба вставки, що порушує WITH CHECK OPTION (Спричинить помилку)
INSERT INTO RecentlyRegisteredReaders (ReaderID, Surname, Name, DateOfRegistration, ReaderCategory) 
VALUES (13, N'Testovyi', N'Reader', '1995-01-01', N'Retired'); 


-- UPDATE

UPDATE RecentlyRegisteredReaders
SET Name = N'Oleh_New'
WHERE ReaderID = 12;
SELECT * FROM Readers WHERE ReaderID = 12;


-- Спроба оновлення, що порушує WITH CHECK OPTION (Спричинить помилку) 

UPDATE RecentlyRegisteredReaders 
SET DateOfRegistration = '1995-01-01' -- Значення, що порушує умову >= 2005-01-01 WHERE ReaderID = 12;


-- DELETE

--Видалити щойно створеного тестового читача через перегляд.

DELETE FROM RecentlyRegisteredReaders
WHERE ReaderID = 12;
SELECT * FROM Readers WHERE ReaderID = 12;
