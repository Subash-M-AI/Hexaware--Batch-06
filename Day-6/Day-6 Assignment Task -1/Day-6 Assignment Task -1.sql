CREATE DATABASE TMS_PracticeDB;
GO

USE TMS_PracticeDB;
GO

CREATE TABLE Learner
(
    Learner_ID INT PRIMARY KEY,
    Learner_Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Age INT CHECK (Age > 18),
    City VARCHAR(50)
);

INSERT INTO Learner
(Learner_ID, Learner_Name, Email, Age, City)
VALUES
(101, 'Arun', 'arun@gmail.com', 22, 'Jodhpur'),
(102, 'Amit', 'amit@gmail.com', 24, 'Salem'),
(103, 'Priya', 'priya@gmail.com', 28, 'Jodhpur'),
(104, 'Rahul', 'rahul@gmail.com', 30, 'Chennai'),
(105, 'Anitha', 'anitha@gmail.com', 21, 'Bangalore');

SELECT * FROM Learner;

SELECT Learner_name,City FROM Learner;

SELECT * FROM Learner WHERE City='Jodhpur';

SELECT * FROM Learner WHERE Age>25;

SELECT * FROM Learner WHERE Learner_name LIKE 'A%';

UPDATE Learner
SET City = 'Coimbatore'
WHERE Learner_ID = 101;

UPDATE Learner
SET Age = 26
WHERE Learner_ID = 102;

DELETE FROM Learner
WHERE Learner_ID = 105;
