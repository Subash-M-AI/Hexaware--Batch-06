-- display learner and batch name part 1 task 1
SELECT L.Learner_Name,B.Batch_Name From Learner L 
INNER JOIN Enrollment E ON E.Learner_ID = L.Learner_ID 
INNER JOIN Batch B ON E.Batch_ID = B.Batch_ID;

--multi join part 1 task 2
SELECT B.Batch_Name,C.Course_Name,T.Trainer_Name FROM Batch B 
INNER JOIN Course C ON B.Course_ID = C.Course_ID 
INNER JOIN Trainer T ON T.Trainer_ID = B.Trainer_ID; 

--part 1 task 3
SELECT L.Learner_ID,L.Learner_Name,E.Enrollment_ID,B.Batch_Name FROM Learner L LEFT JOIN Enrollment E ON E.Learner_ID = L.Learner_ID
LEFT JOIN Batch B ON B.Batch_ID = E.Batch_ID;

--part 1 task 4
SELECT
 C.Course_ID,C.Course_Name,B.Batch_ID,B.Batch_Name FROM Course C
LEFT JOIN Batch B
ON C.Course_ID = B.Course_ID;

--part 1 task 5 
SELECT B.Batch_ID,B.Batch_Name,L.Learner_ID,L.Learner_Name FROM Batch B
LEFT JOIN Enrollment E ON B.Batch_ID = E.Batch_ID
LEFT JOIN Learner L ON E.Learner_ID = L.Learner_ID;

SELECT B.Batch_ID,B.Batch_Name,L.Learner_ID,L.Learner_Name FROM Enrollment E
RIGHT JOIN Batch B ON E.Batch_ID = B.Batch_ID
LEFT JOIN Learner L ON E.Learner_ID = L.Learner_ID;

-- part 1 task 6
SELECT B.Batch_ID,B.Batch_Name,COUNT(DISTINCT E.Learner_ID) AS Total_Learners FROM Batch B
LEFT JOIN Enrollment E ON B.Batch_ID = E.Batch_ID
GROUP BY B.Batch_ID,B.Batch_Name;

-- part 1 task 7
SELECT L.Learner_ID,L.Learner_Name,A.Attendance_Date,A.Attendance_Status FROM Learner L
INNER JOIN Enrollment E ON L.Learner_ID = E.Learner_ID
INNER JOIN Attendance A ON E.Enrollment_ID = A.Enrollment_ID WHERE A.Attendance_Status = 'Absent';

-- part 2 task 8
SELECT C.Course_Name AS CourseName,B.Batch_Name AS BatchName,COUNT(DISTINCT E.Learner_ID) AS TotalLearners,
SUM(CASE WHEN A.Attendance_Status = 'Present' THEN 1 ELSE 0 END) AS TotalPresent,
SUM(CASE WHEN A.Attendance_Status = 'Absent' THEN 1 ELSE 0 END) AS TotalAbsent
FROM Batch B INNER JOIN Course C ON B.Course_ID = C.Course_ID
LEFT JOIN Enrollment E ON B.Batch_ID = E.Batch_ID
LEFT JOIN Attendance A ON E.Enrollment_ID = A.Enrollment_ID GROUP BY C.Course_Name,B.Batch_Name;