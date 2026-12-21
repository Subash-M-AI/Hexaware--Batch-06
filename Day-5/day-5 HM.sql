
CREATE DATABASE TMS_DB;
GO

USE TMS_DB;
GO

CREATE TABLE Learner (
    Learner_ID INT PRIMARY KEY,
    Learner_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Phone VARCHAR(15) UNIQUE,
    City VARCHAR(50) NOT NULL,
    Date_Of_Birth DATE,
    Is_Active BIT DEFAULT 1
);
GO

CREATE TABLE Course (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(100) NOT NULL UNIQUE,
    Fee DECIMAL(10,2) CHECK (Fee >= 0),
    Duration_Weeks INT CHECK (Duration_Weeks > 0),
    Course_Description VARCHAR(250)
);
GO

CREATE TABLE Trainer (
    Trainer_ID INT PRIMARY KEY,
    Trainer_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Phone VARCHAR(15) UNIQUE
);
GO

CREATE TABLE Batch (
    Batch_ID INT PRIMARY KEY,
    Batch_Name VARCHAR(100) NOT NULL UNIQUE,
    Course_ID INT NOT NULL,
    Trainer_ID INT NOT NULL,
    Start_Date DATE NOT NULL,
    End_Date DATE NOT NULL,
    Batch_Status VARCHAR(20) DEFAULT 'Planned',
    FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID),
    FOREIGN KEY (Trainer_ID) REFERENCES Trainer(Trainer_ID),
    CHECK (End_Date >= Start_Date),
    CHECK (Batch_Status IN ('Planned', 'Ongoing', 'Completed', 'Cancelled'))
);
GO

CREATE TABLE Enrollment (
    Enrollment_ID INT PRIMARY KEY,
    Learner_ID INT NOT NULL,
    Batch_ID INT NOT NULL,
    Enrollment_Date DATE DEFAULT GETDATE(),
    Enrollment_Status VARCHAR(20) DEFAULT 'Active',
    FOREIGN KEY (Learner_ID) REFERENCES Learner(Learner_ID),
    FOREIGN KEY (Batch_ID) REFERENCES Batch(Batch_ID),
    UNIQUE (Learner_ID, Batch_ID),
    CHECK (Enrollment_Status IN ('Active', 'Completed', 'Withdrawn'))
);
GO

CREATE TABLE Attendance (
    Attendance_ID INT PRIMARY KEY,
    Enrollment_ID INT NOT NULL,
    Attendance_Date DATE NOT NULL,
    Attendance_Status VARCHAR(10) NOT NULL,
    Remarks VARCHAR(200),
    FOREIGN KEY (Enrollment_ID) REFERENCES Enrollment(Enrollment_ID),
    UNIQUE (Enrollment_ID, Attendance_Date),
    CHECK (Attendance_Status IN ('Present', 'Absent', 'Late', 'Leave'))
);
GO

CREATE TABLE Assessment_Score (
    Assessment_ID INT PRIMARY KEY,
    Enrollment_ID INT NOT NULL,
    Assessment_Name VARCHAR(100) NOT NULL,
    Assessment_Date DATE NOT NULL,
    Score DECIMAL(5,2) NOT NULL,
    Maximum_Score DECIMAL(5,2) DEFAULT 100,
    FOREIGN KEY (Enrollment_ID) REFERENCES Enrollment(Enrollment_ID),
    UNIQUE (Enrollment_ID, Assessment_Name),
    CHECK (Score >= 0 AND Score <= 100),
    CHECK (Maximum_Score > 0),
    CHECK (Score <= Maximum_Score)
);
GO

INSERT INTO Learner VALUES
(101, 'Amit Kumar', 'amit@gmail.com', '9876501001', 'Salem', '2003-04-12', 1),
(102, 'Nisha Ravi', 'nisha@gmail.com', '9876501002', 'Erode', '2003-08-20', 1),
(103, 'Ravi Kumar', 'ravi@gmail.com', '9876501003', 'Namakkal', '2002-11-05', 1),
(104, 'Priya S', 'priya@gmail.com', '9876501004', 'Salem', '2003-01-18', 1),
(105, 'Karthik M', 'karthik@gmail.com', '9876501005', 'Dharmapuri', '2002-06-25', 1);
GO

INSERT INTO Course VALUES
(201, 'Python Foundation', 12000.00, 8, 'Python Basics'),
(202, 'Java Programming', 15000.00, 10, 'Core Java'),
(203, 'SQL and Database', 10000.00, 6, 'SQL Fundamentals');
GO

INSERT INTO Trainer VALUES
(301, 'Bhavna', 'bhavna@gmail.com', '9887701001'),
(302, 'Arun', 'arun@gmail.com', '9887701002'),
(303, 'Meena', 'meena@gmail.com', '9887701003');
GO

INSERT INTO Batch VALUES
(401, 'PY-Batch-01', 201, 301, '2026-12-01', '2027-01-26', 'Ongoing'),
(402, 'JAVA-Batch-01', 202, 302, '2026-12-05', '2027-02-13', 'Ongoing'),
(403, 'SQL-Batch-01', 203, 303, '2026-12-10', '2027-01-21', 'Ongoing');
GO

INSERT INTO Enrollment VALUES
(501, 101, 401, '2026-12-01', 'Active'),
(502, 102, 401, '2026-12-01', 'Active'),
(503, 103, 402, '2026-12-05', 'Active'),
(504, 104, 403, '2026-12-10', 'Active'),
(505, 101, 403, '2026-12-10', 'Active');
GO

INSERT INTO Attendance VALUES
(601, 501, '2026-12-14', 'Present', 'Attended class'),
(602, 501, '2026-12-15', 'Present', 'Attended class'),
(603, 502, '2026-12-14', 'Absent', 'Not present'),
(604, 503, '2026-12-15', 'Present', 'Attended class'),
(605, 504, '2026-12-15', 'Late', 'Arrived late'),
(606, 505, '2026-12-15', 'Present', 'Attended class');
GO

INSERT INTO Assessment_Score VALUES
(701, 501, 'Python Test 1', '2026-12-16', 85, 100),
(702, 502, 'Python Test 1', '2026-12-16', 78, 100),
(703, 503, 'Java Test 1', '2026-12-17', 90, 100),
(704, 504, 'SQL Test 1', '2026-12-17', 88, 100),
(705, 505, 'SQL Test 1', '2026-12-17', 82, 100);
GO

SELECT * FROM Learner;
SELECT * FROM Course;
SELECT * FROM Trainer;
SELECT * FROM Batch;
SELECT * FROM Enrollment;
SELECT * FROM Attendance;
SELECT * FROM Assessment_Score;
GO

SELECT * FROM Learner WHERE City = 'Salem';
SELECT * FROM Learner WHERE Learner_ID > 102;
SELECT * FROM Course WHERE Fee > 10000;
SELECT * FROM Attendance WHERE Attendance_Status = 'Present';
SELECT * FROM Assessment_Score WHERE Score > 80;
GO

UPDATE Learner
SET City = 'Coimbatore'
WHERE Learner_ID = 104;

UPDATE Course
SET Fee = 13000
WHERE Course_ID = 201;

UPDATE Enrollment
SET Enrollment_Status = 'Completed'
WHERE Enrollment_ID = 503;
GO

DELETE FROM Learner
WHERE Learner_ID = 105;
GO

SELECT * FROM Learner ORDER BY Learner_Name ASC;
SELECT * FROM Course ORDER BY Fee DESC;
SELECT * FROM Assessment_Score ORDER BY Score DESC;
GO

SELECT COUNT(*) AS Total_Learners FROM Learner;
SELECT AVG(Score) AS Average_Score FROM Assessment_Score;
SELECT MAX(Score) AS Highest_Score FROM Assessment_Score;
SELECT MIN(Score) AS Lowest_Score FROM Assessment_Score;
SELECT SUM(Fee) AS Total_Course_Fees FROM Course;
GO

SELECT City, COUNT(*) AS Total_Learners
FROM Learner
GROUP BY City;

SELECT Attendance_Status, COUNT(*) AS Total_Count
FROM Attendance
GROUP BY Attendance_Status;

SELECT Enrollment_Status, COUNT(*) AS Total_Enrollments
FROM Enrollment
GROUP BY Enrollment_Status;
GO

SELECT City, COUNT(*) AS Total_Learners
FROM Learner
GROUP BY City
HAVING COUNT(*) > 1;
GO

SELECT * FROM Assessment_Score
WHERE Score > (SELECT AVG(Score) FROM Assessment_Score);

SELECT * FROM Course
WHERE Fee > (SELECT AVG(Fee) FROM Course);
GO

INSERT INTO Enrollment
(Enrollment_ID, Learner_ID, Batch_ID, Enrollment_Date, Enrollment_Status)
VALUES
(599, 999, 401, '2026-12-20', 'Active');
GO

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

SELECT
    name,
    OBJECT_NAME(parent_object_id) AS Child_Table,
    OBJECT_NAME(referenced_object_id) AS Parent_Table
FROM sys.foreign_keys;
GO
