-- Q1. Display learner name, enrollment ID and enrollment date using INNER JOIN

SELECT L.Learner_Name,E.Enrollment_ID,E.Enrollment_Date FROM Learner L
INNER JOIN Enrollment E ON L.Learner_ID = E.Learner_ID;


-- Q2. Display course name and total enrollment count using JOIN and GROUP BY

SELECT C.Course_Name,COUNT(E.Enrollment_ID) AS Total_Enrollments FROM Course C
INNER JOIN Batch B ON C.Course_ID = B.Course_ID
INNER JOIN Enrollment E ON B.Batch_ID = E.Batch_ID GROUP BY C.Course_Name;


-- Q3. Display batch name with trainer name using Equi Join

SELECT B.Batch_Name, T.Trainer_Name FROM Batch B, Trainer T WHERE B.Trainer_ID = T.Trainer_ID;


-- Q4. Use Self Join to find batches belonging to the same course

SELECT B1.Batch_Name AS Batch1, B2.Batch_Name AS Batch2, B1.Course_ID FROM Batch B1
INNER JOIN Batch B2 ON B1.Course_ID = B2.Course_ID AND B1.Batch_ID < B2.Batch_ID;


-- Q5. Find courses whose fees are greater than the average course fee using a single-row subquery

SELECT Course_Name,Fee FROM Course WHERE Fee > ( SELECT AVG(Fee) FROM Course);


-- Q6. Find learners who have enrolled using IN

SELECT Learner_ID, Learner_Name FROM Learner WHERE Learner_ID IN (SELECT Learner_ID FROM Enrollment);


-- Q7. Find learners who have never enrolled using NOT EXISTS

SELECT L.Learner_ID,L.Learner_Name FROM Learner L WHERE NOT EXISTS (SELECT 1 FROM Enrollment E WHERE E.Learner_ID = L.Learner_ID);


-- Q8. Find learners whose assessment scores are greater than the overall average score

SELECT DISTINCT L.Learner_ID, L.Learner_Name FROM Learner L
INNER JOIN Assessment_Score A ON L.Learner_ID = A.Learner_ID WHERE A.Score > ( SELECT AVG(Score) FROM Assessment_Score);


-- Q9. Find the highest-fee course using a nested subquery

SELECT Course_ID, Course_Name, Fee FROM Course WHERE Fee = (SELECT MAX(Fee)FROM Course);