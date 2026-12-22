--DAY 06 Practice_Question 2
USE TMS_Practice_Final;
Go;
ALTER TABLE Attendance
ADD Learner_ID INT;

ALTER TABLE Attendance
ADD CONSTRAINT FK_Attendance_Learner
FOREIGN KEY (Learner_ID)
REFERENCES Learner(Learner_ID);

EXEC sp_help Attendance;

--1) Learner enrollment details
SELECT L.Learner_ID,L.Learner_Name,E.Enrollment_ID,B.Batch_Name,C.Course_Name FROM Learner L
INNER JOIN Enrollment E ON E.Learner_ID = L.Learner_ID 
INNER JOIN Batch B ON B.Batch_ID = E.Batch_ID
INNER JOIN Course C ON C.Course_ID  = B.Course_ID;

--2) Course-wise enrollment count
SELECT C.Course_ID,C.Course_Name,COUNT(E.Enrollment_ID) AS Total_Enrollment FROM Course C
INNER JOIN Batch B ON B.Course_ID = C.Course_ID
INNER JOIN Enrollment E ON E.Batch_ID = B.Batch_ID GROUP BY C.Course_ID,C.Course_Name;

--3) Learners without enrollment
SELECT L.Learner_ID,L.Learner_Name FROM Learner L 
INNER JOIN Enrollment E ON L.Learner_ID = E.Learner_ID WHERE E.Enrollment_ID IS NULL;

--4) Attendance report with learner names
SELECT L.Learner_ID,L.Learner_Name,A.Attendance_Date,A.Attendance_Status FROM Learner L INNER JOIN Attendance A ON L.Learner_ID = A.Learner_ID;

--5. Learner-wise attendance summary
SELECT L.Learner_ID,L.Learner_Name,Count(L.Learner_ID) AS Total_Records,
SUM(CASE 
      WHEN A.Attendance_Status = 'Present' THEN 1 ELSE 0 END) AS Total_Present,
SUM(CASE 
      WHEN A.Attendance_Status = 'Absent' THEN 1 ELSE 0 END) AS Toatl_Absent FROM Learner L
LEFT JOIN Attendance A ON L.learner_ID = A.Learner_ID GROUP BY L.Learner_ID,L.Learner_Name;

SELECT * FROM Attendance;