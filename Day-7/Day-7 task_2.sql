USE TMS_Practice_Final;
Go;
--Part - A - EQUI JOIN
--Q1
SELECT L.Learner_Name, L.Learner_ID,E.Enrollment_ID,E.Enrollment_Date FROM Learner L
INNER JOIN Enrollment E ON L.Learner_ID = E.Learner_ID;

--Q2
SELECT C.Course_Name,C.Fee,E.Enrollment_ID FROM Course C
INNER JOIN Enrollment E ON C.Course_ID = E.Course_ID;

--Q3
SELECT B.Batch_Name,T.Trainer_Name FROM Batch B
INNER JOIN Trainer T ON B.Trainer_ID = T.Trainer_ID;

--Q4
SELECT L.Learner_Name,C.Course_Name,T.Trainer_Name FROM Learner L
INNER JOIN Enrollment E ON L.Learner_ID = E.Learner_ID
INNER JOIN Batch B ON E.Batch_ID = B.Batch_ID
INNER JOIN Course C ON B.Course_ID = C.Course_ID
INNER JOIN Trainer T ON B.Trainer_ID = T.Trainer_ID;

--Part - B - SELF JOIN
--Q5

SELECT B1.Batch_Name AS Batch_1,B2.Batch_Name AS Batch_2,B1.Course_ID FROM Batch B1
INNER JOIN Batch B2 ON B1.Course_ID = B2.Course_ID WHERE B1.Batch_ID < B2.Batch_ID;

--Q6

SELECT B1.Batch_Name AS Batch_1,B2.Batch_Name AS Batch_2,B1.Trainer_ID FROM Batch B1
INNER JOIN Batch B2 ON B1.Trainer_ID = B2.Trainer_ID WHERE B1.Batch_ID < B2.Batch_ID;

-- Part - C - single and multi row subquery
--Q7
SELECT Course_Name, Fee FROM Course WHERE Fee > (SELECT AVG(Fee) FROM Course);

--Q8
SELECT Learner_ID, Learner_Name, Age FROM Learner WHERE Age > (SELECT AVG(Age) FROM Learner);

--Q9
SELECT Learner_ID, Learner_Name FROM Learner WHERE Learner_ID IN (SELECT Learner_ID FROM Enrollment );

--Q10
SELECT Course_ID, Course_Name FROM Course C WHERE NOT EXISTS (SELECT 1 FROM Batch B
INNER JOIN Enrollment E ON B.Batch_ID = E.Batch_ID WHERE B.Course_ID = C.Course_ID);

-- Part - D - ANY & ALL
--Q11

SELECT Course_ID, Course_Name, Fee FROM Course WHERE Fee > ANY ( SELECT Fee FROM Course);

--Q12
SELECT Course_ID, Course_Name, Fee FROM Course WHERE Fee >= ALL (SELECT Fee FROM Course);

--Part E – Nested and Correlated Subqueries
--Q13

SELECT L.Learner_ID, L.Learner_Name, C.Course_Name, C.Fee FROM Learner L
INNER JOIN Enrollment E ON L.Learner_ID = E.Learner_ID
INNER JOIN Batch B ON E.Batch_ID = B.Batch_ID
INNER JOIN Course C ON B.Course_ID = C.Course_ID WHERE C.Fee = (SELECT MAX(Fee) FROM Course);

--Q14
SELECT L.Learner_ID,L.Learner_Name,A.Score FROM Learner L
INNER JOIN Assessment_Score A ON L.Learner_ID = A.Learner_ID WHERE A.Score > 
(SELECT AVG(Score) FROM Assessment_Score );

--Q15
SELECT T.Trainer_ID,T.Trainer_Name,COUNT(B.Batch_ID) AS Batch_Count FROM Trainer T
INNER JOIN Batch B ON T.Trainer_ID = B.Trainer_ID
GROUP BY T.Trainer_ID, T.Trainer_Name
HAVING COUNT(B.Batch_ID) > (SELECT AVG(CAST(Batch_Count AS DECIMAL(10,2)))FROM (SELECT COUNT(B2.Batch_ID) AS Batch_Count FROM Trainer T2
LEFT JOIN Batch B2 ON T2.Trainer_ID = B2.Trainer_ID GROUP BY T2.Trainer_ID) AS Trainer_Batches);