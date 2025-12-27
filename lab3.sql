-- Знайти всі бібліотеки, розташовані у Києві. (Оператор =)
SELECT * FROM Libraries WHERE City = N'Kyiv';
-- Знайти читачів, які народилися після 1 січня 2000 року. (Оператор >)
SELECT ReaderID, Surname, Name, DateOfBirth FROM Readers WHERE DateOfBirth > '2000-01-01';
-- Знайти читальні зали, в яких кількість місць більше ніж 100. (Оператор >)
SELECT RoomID, Name, NumberOfSeats FROM ReadingRooms WHERE NumberOfSeats > 100;


-- Знайти книги з категорії "Textbook" та кількістю сторінок більше 500. (AND)
SELECT LiteratureItemID, Name, LiteratureCategory, NumberOfPages FROM Literature WHERE LiteratureCategory = N'Textbook' AND NumberOfPages > 500;
-- Знайти читачів, які є "Student" або "Pupil". (OR)
SELECT ReaderID, Surname, ReaderCategory FROM Readers WHERE ReaderCategory = N'Student' OR ReaderCategory = N'Pupil';
-- Знайти всі бібліотеки, які НЕ розташовані у Львові. (NOT)
SELECT * FROM Libraries WHERE NOT City = N'Lviv'
  

-- Знайти зали з < 60 або > 70 місцями, які знаходяться на 1 поверсі. (Комбінація AND/OR)
SELECT RoomID, Name, NumberOfSeats, Floor FROM ReadingRooms WHERE Floor = 1 AND (NumberOfSeats < 60 OR NumberOfSeats > 70);
-- Знайти книги, які не є "Fiction" і мають рік публікації пізніше 2020. (Комбінація NOT/AND)
SELECT LiteratureItemID, Name, LiteratureCategory, YearOfPublication FROM Literature WHERE NOT LiteratureCategory = N'Fiction' AND YearOfPublication > 2020;


-- Знайти зали, де кількість місць на одного співробітника більша за 25. (Вираз над стовпцями)
SELECT RoomID, Name, NumberOfSeats / NumberOfEmployees AS SeatsPerEmployee FROM ReadingRooms WHERE (NumberOfSeats / NumberOfEmployees) > 25;
-- Знайти книги, назву яких сформовано з категорії та року публікації. (Конкатенація)
SELECT LiteratureItemID, Name, LiteratureCategory + N', ' + CAST(YearOfPublication AS NVARCHAR(4)) AS CustomTitle FROM Literature WHERE YearOfPublication IS NOT NULL;


-- Знайти читачів, які працюють/навчаються у визначених університетах. (IN)
SELECT ReaderID, Surname, PlaceOfWorkOrStudy FROM Readers WHERE PlaceOfWorkOrStudy IN (N'National University "Odesa"', N'Kharkiv Polytechnic Institute')
-- Знайти зали, які мають ідентифікатори 1, 5 або 10. (IN)
SELECT RoomID, Name FROM ReadingRooms WHERE RoomID IN (1, 5, 10);

-- Знайти книги, видані з 2018 по 2020 рік включно. (BETWEEN)
SELECT LiteratureItemID, Name, YearOfPublication FROM Literature WHERE YearOfPublication BETWEEN 2018 AND 2020;
-- Знайти читачів, які були зареєстровані з 1990 по 2000 рік включно. (BETWEEN для дати)
SELECT ReaderID, Surname, DateOfRegistration FROM Readers WHERE DateOfRegistration BETWEEN '1990-01-01' AND '2000-12-31';


-- Знайти всі назви бібліотек, які починаються зі слова "Central". (LIKE + %)
SELECT LibraryID, Name FROM Libraries WHERE Name LIKE N'Central%';
-- Знайти читачів, чиє прізвище містить літеру "N". (LIKE + %)
SELECT ReaderID, Surname, Name FROM Readers WHERE Surname LIKE N'%N%' OR Surname LIKE N'%n%';

-- Знайти всі книги, для яких не вказано автора. (IS NULL)
SELECT LiteratureItemID, Name, Authors FROM Literature WHERE Authors IS NULL; 
-- Знайти всіх читачів, у яких зазначено місце роботи/навчання. (IS NOT NULL)
SELECT ReaderID, Surname, PlaceOfWorkOrStudy FROM Readers WHERE PlaceOfWorkOrStudy IS NOT NULL AND PlaceOfWorkOrStudy != N'-'; 


-- Некоректна перервірка (= NULL)
-- Спроба знайти читачів без по батькові, використовуючи некоректний оператор.
SELECT ReaderID, Surname, SecondName FROM Readers WHERE SecondName = NULL; -- Результат: 0 рядків.

-- Коректна перервірка (IS NULL)
-- Знайти всіх читачів, у яких не вказано по батькові.
SELECT ReaderID, Surname, SecondName FROM Readers WHERE SecondName IS NULL;
-- Результат: Поверне всі рядки, де поле SecondName має значення NULL.


-- Перевірка на присутність (IS NOT NULL)
-- Знайти всіх читачів, у яких точно вказано по батькові.
SELECT ReaderID, Surname, SecondName FROM Readers WHERE SecondName IS NOT NULL;
-- Результат: Поверне всі рядки, де SecondName містить будь-яке значення.


-- Порівняння INT зі строковим значенням (Неявне перетворення)
-- SQL Server неявно перетворить '450' на число 450. Запит буде виконано.
SELECT LiteratureItemID, Name, NumberOfPages FROM Literature WHERE NumberOfPages = '450';


-- Порівняння INT з числовим значенням 
-- Найшвидший і найчистіший метод, не вимагає перетворення.
SELECT LiteratureItemID, Name, NumberOfPages FROM Literature WHERE NumberOfPages = 450;


-- Використання IN 
-- Знайти читачів з категорією Student, Pupil або Researcher.
SELECT ReaderID, Surname, ReaderCategory FROM Readers WHERE ReaderCategory IN (N'Student', N'Pupil', N'Researcher');


-- Еквівалентний ланцюжок OR
-- Знайти читачів з категорією Student, Pupil або Researcher.
SELECT ReaderID, Surname, ReaderCategory FROM Readers WHERE ReaderCategory = N'Student' OR ReaderCategory = N'Pupil' OR ReaderCategory = N'Researcher';


-- хочемо знайти читачів, зареєстрованих у вересні 2015 року (з 01.09.2015 по 30.09.2015).
--  Використання BETWEEN (Включає обидві межі).
SELECT ReaderID, Surname, DateOfRegistration FROM Readers WHERE DateOfRegistration BETWEEN '2015-09-01' AND '2015-09-30';


-- Використання напіввідкритих меж 
-- Включає записи з 2015-09-01 і до (але не включаючи) 2015-10-01.
SELECT ReaderID, Surname, DateOfRegistration FROM Readers WHERE DateOfRegistration >= '2015-09-01' AND DateOfRegistration < '2015-10-01';