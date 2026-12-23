--Query -1
SELECT L.Learner_ID,L.Learner_Name,C.Course_Name,C.Fee FROM Learner L
INNER JOIN Enrollment E ON L.Learner_ID = E.Learner_ID
INNER JOIN Course C ON E.Course_ID = C.Course_ID
WHERE C.Fee =( SELECT MAX(Fee) FROM Course);

--Query - 2
ALTER TABLE Attendance ADD Batch_ID INT;

ALTER TABLE Attendance ADD CONSTRAINT FK_Attendance_Batch
FOREIGN KEY (Batch_ID) REFERENCES Batch(Batch_ID);

ALTER TABLE Attendance ADD Status VARCHAR(20);
UPDATE Attendance SET Status = 'Present' WHERE Attendance_ID IN (601, 603);
UPDATE Attendance SET Status = 'Absent' WHERE Attendance_ID IN (602);

SELECT * FROM Attendance; 
UPDATE Attendance SET Status = 'Absent' WHERE Attendance_ID IN (3, 5);



SELECT L.Learner_Name, COUNT(A.Attendance_ID) AS Total_Present_Attendance FROM Learner L
INNER JOIN Enrollment E ON L.Learner_ID = E.Learner_ID
INNER JOIN Attendance A ON E.Batch_ID = A.Batch_ID
WHERE A.Status = 'Present' GROUP BY L.Learner_ID, L.Learner_Name
HAVING COUNT(A.Attendance_ID) > (
SELECT AVG(Total_Attendance)FROM (
SELECT E.Learner_ID, COUNT(A.Attendance_ID) AS Total_Attendance FROM Enrollment E
INNER JOIN Attendance A ON E.Batch_ID = A.Batch_ID WHERE A.Status = 'Present' GROUP BY E.Learner_ID) AS AttendanceSummary);

--Query -3

SELECT T.Trainer_ID, T.Trainer_Name,COUNT(B.Batch_ID) AS Total_Batches FROM Trainer T
INNER JOIN Batch B ON T.Trainer_ID = B.Trainer_ID
GROUP BY T.Trainer_ID, T.Trainer_Name
HAVING COUNT(B.Batch_ID) > (SELECT AVG(Batch_Count) FROM (
SELECT Trainer_ID, COUNT(Batch_ID) AS Batch_Count FROM Batch GROUP BY Trainer_ID) AS TrainerSummary);

