USE TMS_Practice_Final;
Go
ALTER TABLE Learner
ADD Age INT;

UPDATE Learner SET Age = 21 WHERE Learner_ID = 101;
UPDATE Learner SET Age = 22 WHERE Learner_ID = 102;
UPDATE Learner SET Age = 20 WHERE Learner_ID = 103;
UPDATE Learner SET Age = 23 WHERE Learner_ID = 104;
UPDATE Learner SET Age = 22 WHERE Learner_ID = 105;

ALTER TABLE Enrollment
ADD Course_ID INT;

ALTER TABLE Enrollment
ADD CONSTRAINT FK_Enrollment_Course
FOREIGN KEY (Course_ID)
REFERENCES Course(Course_ID);
-- Q1
SELECT L.Learner_ID,C.Fee FROM Learner L INNER JOIN Course C ON L.Course_ID =C.Course_ID  Where C.Fee > (SELECT AVG(Fee)FROM Course );
--Q2
SELECT * FROM Learner WHERE Age = (SELECT MAX(Age) FROM Learner);
--Q3
SELECT *
FROM Assessment_Score WHERE Score > (
    SELECT AVG(Score)
    FROM Assessment_Score
);
--Q4
SELECT *
FROM Learner L
WHERE EXISTS (
    SELECT 1
    FROM Enrollment E
    WHERE E.Learner_ID = L.Learner_ID
);

--Q5
SELECT *
FROM Course C
WHERE EXISTS (
    SELECT 1
    FROM Enrollment E
    WHERE E.Course_ID = C.Course_ID
);

--Q6
SELECT *
FROM Learner L
WHERE NOT EXISTS (
    SELECT 1
    FROM Enrollment E
    WHERE E.Learner_ID = L.Learner_ID
);

--Q7
SELECT *
FROM Learner L
WHERE EXISTS (
    SELECT 1
    FROM Enrollment E
    WHERE E.Learner_ID = L.Learner_ID
);

--Q8
SELECT *
FROM Course C
WHERE NOT EXISTS (
    SELECT 1
    FROM Enrollment E
    WHERE E.Course_ID = C.Course_ID
);

--Q9
SELECT *
FROM Course
WHERE Fee > ANY (
    SELECT Fee
    FROM Course
);

--Q9
SELECT *
FROM Course C
WHERE Fee > ALL (
    SELECT Fee
    FROM Course C2
    WHERE C2.Course_ID <> C.Course_ID
);

--Q10
SELECT *
FROM Learner L
WHERE L.Learner_ID IN (
    SELECT E.Learner_ID
    FROM Enrollment E
    WHERE E.Course_ID IN (
        SELECT Course_ID
        FROM Course
        WHERE Fee = (
            SELECT MAX(Fee)
            FROM Course
        )
    )
);

--Q11
SELECT
    A.Course_ID,
    A.Score
FROM Assessment A
WHERE A.Score = (
    SELECT MAX(A2.Score)
    FROM Assessment A2
    WHERE A2.Course_ID = A.Course_ID
);

--Q12
SELECT
    L.Learner_ID,
    (
        SELECT COUNT(*)
        FROM Attendance A
        WHERE A.Learner_ID = L.Learner_ID
    ) AS Attendance_Count
FROM Learner L
WHERE (
    SELECT COUNT(*)
    FROM Attendance A
    WHERE A.Learner_ID = L.Learner_ID
) > (
    SELECT AVG(CAST(T.Total_Attendance AS DECIMAL(10,2)))
    FROM (
        SELECT COUNT(*) AS Total_Attendance
        FROM Attendance
        GROUP BY Learner_ID
    ) T
);

--Q13
SELECT
    C.Course_Name,
    ISNULL(T.Total_Enrollments, 0) AS Total_Enrollments
FROM Course C
LEFT JOIN (
    SELECT
        Course_ID,
        COUNT(*) AS Total_Enrollments
    FROM Enrollment
    GROUP BY Course_ID
) T
ON C.Course_ID = T.Course_ID;

--Q14
WITH TrainerBatchCounts AS (
    SELECT
        T.Trainer_ID,
        T.Trainer_Name,
        COUNT(B.Batch_ID) AS Batch_Count
    FROM Trainer T
    LEFT JOIN Batch B
        ON T.Trainer_ID = B.Trainer_ID
    GROUP BY
        T.Trainer_ID,
        T.Trainer_Name
),
AverageBatchCount AS (
    SELECT AVG(CAST(Batch_Count AS DECIMAL(10,2))) AS Avg_Count
    FROM Trainer
)

--Q15
WITH TrainerBatchCounts AS
(
    SELECT
        T.Trainer_ID,
        T.Trainer_Name,
        COUNT(B.Batch_ID) AS Batch_Count
    FROM Trainer T
    LEFT JOIN Batch B
        ON T.Trainer_ID = B.Trainer_ID
    GROUP BY
        T.Trainer_ID,
        T.Trainer_Name
)
SELECT *
FROM TrainerBatchCounts
WHERE Batch_Count > (
    SELECT AVG(CAST(Batch_Count AS DECIMAL(10,2)))
    FROM TrainerBatchCounts
);
