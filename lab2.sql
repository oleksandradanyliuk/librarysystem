CREATE TABLE ReadingRooms (
    RoomID INT PRIMARY KEY,
    Name NVARCHAR(255) NOT NULL,
    LibraryID INT NOT NULL,
    NumberOfSeats INT,
    OpeningHour VARCHAR(5) NOT NULL,
    ClosingHour VARCHAR(5) NOT NULL,
    Floor INT,
    NumberOfEmployees INT,
    FOREIGN KEY (LibraryID) REFERENCES Libraries(LibraryID)
);


CREATE TABLE Readers (
    ReaderID INT PRIMARY KEY,
    Surname NVARCHAR(100) NOT NULL,
    Name NVARCHAR(100) NOT NULL,
    SecondName NVARCHAR(100),
    ReaderCategory NVARCHAR(50),
    PlaceOfWorkOrStudy NVARCHAR(255),
    DateOfBirth DATE,
    DateOfRegistration DATE NOT NULL
);


CREATE TABLE Literature (
    LiteratureItemID INT PRIMARY KEY IDENTITY(1,1), 
    LiteratureID INT NOT NULL, 
    Name NVARCHAR(255) NOT NULL,
    LiteratureCategory NVARCHAR(100),
    Authors NVARCHAR(255),
    PublishingHouse NVARCHAR(255),
    YearOfPublication INT,
    NumberOfPages INT,
    RoomID INT NOT NULL,
    FOREIGN KEY (RoomID) REFERENCES ReadingRooms(RoomID)
);

CREATE TABLE BorrowedBooks (
    BorrowedID INT PRIMARY KEY,
    ReaderID INT NOT NULL,
    LiteratureItemID INT NOT NULL,
    DateOfIssue DATE,
    IssueDate DATE,
    TypeOfIssue INT,
    AvailabilityOfCollateral VARCHAR(10),
    FOREIGN KEY (ReaderID) REFERENCES Readers(ReaderID),
    FOREIGN KEY (LiteratureItemID) REFERENCES Literature(LiteratureItemID)
);



INSERT INTO Libraries (LibraryID, Name, Address, City) VALUES
(1, N'Central City Library (1)', N'25 Shevchenko Ave', N'Kyiv'),
(2, N'Regional Scientific Library', N'12 Haharina St', N'Odesa'),
(3, N'Public Library "Dnipro"', N'15 Naberezhna Peremohy St', N'Lviv'),
(4, N'Kharkiv Central Library', N'3 Sumska St', N'Kharkiv'),
(5, N'Vinnytsia Regional Library', N'20 Soborna St', N'Vinnytsia'),
(6, N'Chernihiv Youth Library', N'7 Bohdana Khmelnytskoho St', N'Chernihiv'),
(7, N'Zaporizhzhia City Library', N'14 Peremohy St', N'Zaporizhzhia'),
(8, N'Ivano-Frankivsk Public Library', N'10 Hrushevskoho St', N'Ivano-Frankivsk'),
(9, N'Mykolaiv Regional Library', N'22 Admiralska St', N'Mykolaiv'),
(10, N'Ternopil Scientific Library', N'5 Ruska St', N'Ternopil');


INSERT INTO ReadingRooms
(RoomID, Name, LibraryID, NumberOfSeats, OpeningHour, ClosingHour, Floor, NumberOfEmployees) VALUES
(1, N'Main Reading Room', 1, 120, '09:00', '20:00', 1, 2),
(2, N'Scientific Hall', 1, 80, '09:00', '21:00', 2, 3),
(3, N'Reference Room', 1, 50, '09:00', '20:00', 3, 2),
(4, N'Quiet Study Hall', 2, 60, '08:30', '19:00', 2, 4),
(5, N'Children’s Room', 2, 40, '10:00', '18:00', 1, 3),
(6, N'Youth Reading Hall', 3, 45, '09:00', '19:00', 1, 2),
(7, N'Research Room', 3, 70, '09:00', '20:00', 2, 3),
(8, N'Study Room', 3, 55, '09:00', '18:00', 1, 2),
(9, N'Historical Room', 3, 65, '09:00', '19:00', 2, 3),
(10, N'Academic Hall', 3, 75, '09:00', '21:00', 3, 4),
(11, N'Literary Room', 4, 85, '09:00', '20:00', 2, 3),
(12, N'Media Room', 4, 60, '10:00', '18:00', 1, 2),
(13, N'Children’s Room', 5, 50, '10:00', '18:00', 1, 3),
(14, N'Art Room', 5, 65, '09:00', '19:00', 2, 2),
(15, N'Study Room', 6, 70, '09:00', '20:00', 2, 3),
(16, N'Research Room', 6, 60, '09:00', '20:00', 2, 2),
(17, N'Quiet Study Hall', 6, 40, '08:30', '19:00', 1, 3),
(18, N'Computer Room', 7, 55, '09:00', '19:00', 2, 2),
(19, N'Main Reading Room', 7, 120, '09:00', '20:00', 1, 2),
(20, N'Youth Reading Hall', 7, 50, '09:00', '19:00', 1, 2),
(21, N'Historical Room', 7, 65, '09:00', '19:00', 2, 3),
(22, N'Scientific Hall', 8, 80, '09:00', '21:00', 2, 3),
(23, N'Reference Room', 8, 55, '09:00', '20:00', 3, 2),
(24, N'Art Room', 9, 70, '09:00', '20:00', 2, 3),
(25, N'Academic Hall', 9, 75, '09:00', '21:00', 3, 4),
(26, N'Study Room', 9, 60, '09:00', '20:00', 1, 2),
(27, N'Media Room', 10, 55, '09:00', '18:00', 1, 2),
(28, N'Research Room', 10, 70, '09:00', '20:00', 2, 3),
(29, N'Quiet Study Hall', 10, 60, '08:30', '19:00', 2, 4),
(30, N'Historical Room', 10, 65, '09:00', '19:00', 2, 3);


INSERT INTO Readers
(ReaderID, Surname, Name, SecondName, ReaderCategory, PlaceOfWorkOrStudy, DateOfBirth, DateOfRegistration) VALUES
(1, N'Nehrienko', N'Oleksandra', N'Mikholaivna', N'Student', N'National University "Odesa"', '2006-03-13', '2015-09-16'),
(2, N'Kachur', N'Oleksandra', N'Ruslanivna', N'Retired', N'-', '1953-09-12', '1990-08-25'),
(3, N'Verkhovetska', N'Kateryna', N'Andriivna', N'Researcher', N'Institute of Physics, NASU', '1971-07-16', '1998-04-11'),
(4, N'Shevchenko', N'Dmytro', N'Ivanovych', N'Student', N'Taras Shevchenko National Univ.', '2004-02-19', '2008-02-12'),
(5, N'Bondarenko', N'Iryna', N'Volodymyrivna', N'Teacher', N'Kyiv Secondary School №5', '1989-04-25', '2010-03-03'),
(6, N'Melnyk', N'Andrii', N'Petrovych', N'Researcher', N'Kharkiv Polytechnic Institute', '1980-03-08', '2005-07-15'),
(7, N'Kovalenko', N'Svitlana', N'Oleksandrivna', N'Pupil', N'Lviv Gymnasium №2', '2009-12-11', '2022-09-22'),
(8, N'Hrytsenko', N'Oleksii', N'Mykolaiovych', N'Student', N'Vinnytsia Technical University', '2005-11-21', '2007-10-18'),
(9, N'Polishchuk', N'Maria', N'Serhiivna', N'Librarian', N'Ternopil Scientific Library', '1996-02-28', '2015-01-11'),
(10, N'Danylenko', N'Vasyl', N'Pavlovych', N'Retired', N'–', '1957-01-01', '1999-05-05');



INSERT INTO Literature
(LiteratureID, Name, LiteratureCategory, Authors, PublishingHouse, YearOfPublication, NumberOfPages, RoomID) VALUES
(1, N'Linear Algebra', N'Textbook', N'Ivanenko P., Petrenko L.', N'Osvita', 2020, 450, 1),
(1, N'Linear Algebra', N'Textbook', N'Ivanenko P., Petrenko L.', N'Osvita', 2020, 450, 2),
(1, N'Linear Algebra', N'Textbook', N'Ivanenko P., Petrenko L.', N'Osvita', 2020, 450, 3),
(1, N'Linear Algebra', N'Textbook', N'Ivanenko P., Petrenko L.', N'Osvita', 2020, 450, 10),
(1, N'Linear Algebra', N'Textbook', N'Ivanenko P., Petrenko L.', N'Osvita', 2020, 450, 15),
(1, N'Linear Algebra', N'Textbook', N'Ivanenko P., Petrenko L.', N'Osvita', 2020, 450, 16),
(1, N'Linear Algebra', N'Textbook', N'Ivanenko P., Petrenko L.', N'Osvita', 2020, 450, 22),
(1, N'Linear Algebra', N'Textbook', N'Ivanenko P., Petrenko L.', N'Osvita', 2020, 450, 28),
(1, N'Linear Algebra', N'Textbook', N'Ivanenko P., Petrenko L.', N'Osvita', 2020, 450, 8),
(2, N'Ukrainian Fairy Tales', N'Fiction', N'Collection', N'Veselka', 2018, 120, 5),
(2, N'Ukrainian Fairy Tales', N'Fiction', N'Collection', N'Veselka', 2018, 120, 6),
(2, N'Ukrainian Fairy Tales', N'Fiction', N'Collection', N'Veselka', 2018, 120, 13),
(2, N'Ukrainian Fairy Tales', N'Fiction', N'Collection', N'Veselka', 2018, 120, 20),
(2, N'Ukrainian Fairy Tales', N'Fiction', N'Collection', N'Veselka', 2018, 120, 11),
(3, N'Quantum Mechanics', N'Research', N'Bohdanov K.', N'Akademperiodyka', 2021, 380, 22),
(3, N'Quantum Mechanics', N'Research', N'Bohdanov K.', N'Akademperiodyka', 2021, 380, 12),
(4, N'World History (XX century)', N'Reference', N'Kovalenko A.', N'Ranok', 2019, 600, 25),
(4, N'World History (XX century)', N'Reference', N'Kovalenko A.', N'Ranok', 2019, 600, 4),
(5, N'IT Innovations', N'Popular Science', N'Dmytruk S.', N'Kyiv University Press', 2022, 240, 17),
(5, N'IT Innovations', N'Popular Science', N'Dmytruk S.', N'Kyiv University Press', 2022, 240, 29),
(5, N'IT Innovations', N'Popular Science', N'Dmytruk S.', N'Kyiv University Press', 2022, 240, 7),
(6, N'Ecology and Environment', N'Research', N'Hnatiuk V.', N'Lybid', 2017, 310, 19),
(6, N'Ecology and Environment', N'Research', N'Hnatiuk V.', N'Lybid', 2017, 310, 21),
(6, N'Ecology and Environment', N'Research', N'Hnatiuk V.', N'Lybid', 2017, 310, 26),
(7, N'Children’s Poems', N'Fiction', N'Pavlenko O.', N'Bukrek', 2016, 90, 13),
(7, N'Children’s Poems', N'Fiction', N'Pavlenko O.', N'Bukrek', 2016, 90, 27),
(8, N'Ukrainian Constitution', N'Legal Reference', N'Verkhovna Rada of Ukraine', N'Parliamentary Publisher', 2023, 80, 23),
(8, N'Ukrainian Constitution', N'Legal Reference', N'Verkhovna Rada of Ukraine', N'Parliamentary Publisher', 2023, 80, 1),
(9, N'Computer Networks', N'Textbook', N'Shevchuk M., Horbenko L.', N'Osvita', 2021, 520, 2),
(9, N'Computer Networks', N'Textbook', N'Shevchuk M., Horbenko L.', N'Osvita', 2021, 520, 3),
(9, N'Computer Networks', N'Textbook', N'Shevchuk M., Horbenko L.', N'Osvita', 2021, 520, 10),
(9, N'Computer Networks', N'Textbook', N'Shevchuk M., Horbenko L.', N'Osvita', 2021, 520, 15),
(9, N'Computer Networks', N'Textbook', N'Shevchuk M., Horbenko L.', N'Osvita', 2021, 520, 16),
(9, N'Computer Networks', N'Textbook', N'Shevchuk M., Horbenko L.', N'Osvita', 2021, 520, 18),
(9, N'Computer Networks', N'Textbook', N'Shevchuk M., Horbenko L.', N'Osvita', 2021, 520, 5),
(9, N'Computer Networks', N'Textbook', N'Shevchuk M., Horbenko L.', N'Osvita', 2021, 520, 6),
(9, N'Computer Networks', N'Textbook', N'Shevchuk M., Horbenko L.', N'Osvita', 2021, 520, 7),
(10, N'European Art Album', N'Art Album', N'Various Authors', N'Mystetstvo', 2015, 200, 8),
(10, N'European Art Album', N'Art Album', N'Various Authors', N'Mystetstvo', 2015, 200, 9),
(10, N'European Art Album', N'Art Album', N'Various Authors', N'Mystetstvo', 2015, 200, 30);

INSERT INTO BorrowedBooks
(BorrowedID, ReaderID, LiteratureItemID, DateOfIssue, IssueDate, TypeOfIssue, AvailabilityOfCollateral) VALUES
(1, 1, 1, '2025-09-17', '2025-10-01', 0, 'Yes'),  
(2, 2, 2, '2025-09-18', '2025-10-02', 0, 'No'),   
(3, 3, 3, '2025-09-25', '2025-10-10', 23, 'No'),   
(4, 4, 4, '2025-08-20', '2025-09-10', 0, 'No'),   
(6, 6, 6, '2025-09-26', '2025-10-12', 5, 'No'),    
(7, 7, 7, '2025-09-05', '2025-09-19', 2, 'No'),    
(8, 8, 8, '2025-09-08', '2025-09-22', 28, 'No'),   
(9, 9, 9, '2025-09-02', '2025-09-16', 0, 'Yes'),  
(10, 10, 10, '2025-09-15', '2025-09-30', 0, 'Yes'), 
(11, 1, 11, '2025-09-05', '2025-09-20', 0, 'Yes'),
(12, 2, 12, '2025-09-17', '2025-10-01', 0, 'Yes'),
(13, 3, 13, '2025-09-10', '2025-09-25', 3, 'No'),
(14, 4, 14, '2025-09-18', '2025-10-02', 0, 'Yes'),
(15, 5, 15, '2025-08-20', '2025-09-10', 20, 'No'),
(16, 6, 16, '2025-09-02', '2025-09-16', 0, 'Yes'),
(17, 7, 17, '2025-09-15', '2025-09-30', 0, 'Yes'),
(18, 8, 18, '2025-09-20', '2025-10-05', 0, 'No'),
(19, 9, 19, '2025-09-12', '2025-09-26', 0, 'No'),
(20, 10, 20, '2025-09-08', '2025-09-22', 28, 'No'),
(21, 1, 21, '2025-09-05', '2025-09-20', 0, 'Yes'),
(22, 2, 22, '2025-09-18', '2025-10-02', 0, 'Yes'),
(23, 3, 23, '2025-09-17', '2025-10-01', 0, 'Yes'),
(24, 4, 24, '2025-09-25', '2025-10-10', 0, 'No'),
(25, 5, 25, '2025-09-08', '2025-09-22', 28, 'No'),
(26, 6, 26, '2025-08-20', '2025-09-10', 0, 'No'),
(27, 7, 27, '2025-09-02', '2025-09-16', 0, 'Yes'),
(28, 8, 28, '2025-09-05', '2025-09-20', 14, 'Yes'),
(29, 9, 29, '2025-09-12', '2025-09-26', 0, 'No');