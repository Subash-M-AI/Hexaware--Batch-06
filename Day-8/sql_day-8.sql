use TMS_Practice_Final;
Go;

with CourseWiseEnrollment as(
select C.Course_ID, C.Course_Name, Count(E. Enrollment_ID)
as Total_enrollments from Course C left join Enrollment E
on C.Course_ID = E.Course_ID group by C.Course_ID, C.Course_Name)

select * from CourseWiseEnrollment order by Total_enrollments DESC;

--trainer performance report
WITH TrainerPerformance AS (
SELECT T.Trainer_ID,T.Trainer_Name,COUNT(DISTINCT B.Batch_ID) AS Total_Batches,COUNT(DISTINCT E.Learner_ID) AS Total_Learners,
AVG(CAST(A.Score AS FLOAT)) AS Average_Score FROM Trainer T
LEFT JOIN Batch B ON T.Trainer_ID = B.Trainer_ID
LEFT JOIN Enrollment E ON B.Batch_ID = E.Batch_ID
LEFT JOIN Assessment_Score A ON E.Learner_ID = A.Learner_ID
GROUP BY T.Trainer_ID, T.Trainer_Name)

SELECT * FROM TrainerPerformance ORDER BY Average_Score DESC;

--1) Coursewise enrollment summery

WITH CoureseWiseEnrollement AS (
SELECT C.Course_ID,C.Course_Name, COUNT(E.Enrollment_ID) AS Total_Enrollment FROM Course C
LEFT JOIN Enrollment E ON E.Course_ID = C.Course_ID GROUP BY C.Course_ID,C.Course_Name)

SELECT * FROM CoureseWiseEnrollement ORDER BY Total_Enrollment DESC;

--2) Trainer wise batch summary
WITH Trainerwisebatch AS (
SELECT T.Trainer_ID,T.Trainer_Name, COUNT(B.Batch_ID) AS Total_Batch FROM Trainer T
LEFT JOIN Batch B ON T.Batch_ID= B.Batch_ID GROUP BY T.Trainer_ID,T.Trainer_Name)

SELECT * FROM Trainerwisebatch ORDER BY Total_Batch DESC;

-- 3) Learner-wise average assessment score

WITH LearnerAverageScore AS( SELECT L.Learner_ID,L.Learner_Name,
AVG(CAST(A.Score AS FLOAT)) AS Average_Score FROM Learner L
LEFT JOIN Assessment_Score A ON L.Learner_ID = A.Learner_ID
GROUP BY L.Learner_ID, L.Learner_Name)

SELECT * FROM LearnerAverageScore ORDER BY Average_Score DESC;

--RANK

select L. Learner_Name, A. Score, Rank() over(order by A.Score DESC)
as Rank from Learner L join Enrollment E on
L.Learner_ID = E.Learner_ID join Assessment_Score A
on E. Enrollment_ID=A.Enrollment_ID;

select L.Learner_Name, A. Score, DENSE_RANK() over(order by A. Score DESC)
as DENSE_RANK from Learner L join Enrollment E on
L.Learner_ID = E. Learner_ID join Assessment_Score A
on E. Enrollment_ID=A. Enrollment_ID;

--partition by

select C. Course_Name, L. Learner_Name, A. Score, DENSE_RANK() Over(
Partition by C.Course_ID order by A. Score DESC) as Course_Rank
from Learner L join Enrollment E
on L. Learner_ID=E. Learner_ID join Course C on E.Course_ID = C.Course_ID
join Assessment_Score A on E. Enrollment_ID=A. Enrollment_ID;

--to add Trainer name also
SELECT C.Course_Name,L.Learner_Name,T.Trainer_Name,A.Score,DENSE_RANK() OVER(
PARTITION BY C.Course_ID ORDER BY A.Score DESC) AS Course_Rank FROM Learner L
JOIN Enrollment E ON L.Learner_ID = E.Learner_ID
JOIN Course C ON E.Course_ID = C.Course_ID
JOIN Assessment_Score A ON E.Enrollment_ID = A.Enrollment_ID
JOIN Batch B ON E.Batch_ID = B.Batch_ID
JOIN Trainer T ON B.Trainer_ID = T.Trainer_ID;

--take out top 3 learner per course
WITH CourseRanking AS(
SELECT C.Course_ID,C.Course_Name, L.Learner_ID, L.Learner_Name, A.Score,
DENSE_RANK() OVER
(PARTITION BY C.Course_ID ORDER BY A.Score DESC) AS Course_Rank FROM Learner L
INNER JOIN Enrollment E ON L.Learner_ID = E.Learner_ID
INNER JOIN Course C  ON E.Course_ID = C.Course_ID
INNER JOIN Assessment_Score A ON E.Enrollment_ID = A.Enrollment_ID)
SELECT * FROM CourseRanking WHERE Course_Rank <= 3 ORDER BY Course_Name, Course_Rank;

WITH BatchPerformance AS(
SELECT B.Batch_ID,B.Batch_Name,COUNT(E.Enrollment_ID) AS Toatl_Learner FROM Batch B LEFT JOIN Enrollment E
ON E.Batch_ID = B.Batch_ID GROUP BY B.Batch_ID,B.Batch_Name;

-- add a availabe seats column on batch table
ALTER TABLE Batch
ADD Available_Seats INT NOT NULL DEFAULT 30;

UPDATE Batch SET Available_Seats =12 WHERE Batch_ID = 401;

select * from Batch;
select * from Enrollment;

SELECT *
FROM Learner;



BEGIN TRY

    BEGIN TRANSACTION;

    DECLARE @NewEnrollmentID INT;
    DECLARE @LearnerID INT = 104;
    DECLARE @BatchID INT = 401;

    -- Step 1: Check whether learner exists

    IF NOT EXISTS
    (
        SELECT 1
        FROM Learner
        WHERE Learner_ID = @LearnerID
    )
    BEGIN
        THROW 50001, 'Learner does not exist.', 1;
    END;

    -- Step 2: Check course compatibility

    IF NOT EXISTS
    (
        SELECT 1
        FROM Learner L
        JOIN Batch B
            ON L.Course_ID = B.Course_ID
        WHERE L.Learner_ID = @LearnerID
          AND B.Batch_ID = @BatchID
    )
    BEGIN
        THROW 50002, 'Learner and batch course do not match.', 1;
    END;

    -- Step 3: Prevent duplicate enrollment

    IF EXISTS
    (
        SELECT 1
        FROM Enrollment
        WHERE Learner_ID = @LearnerID
          AND Batch_ID = @BatchID
    )
    BEGIN
        THROW 50003, 'Learner is already enrolled in this batch.', 1;
    END;

    -- Step 4: Generate Enrollment ID

    SELECT @NewEnrollmentID =
        ISNULL(MAX(Enrollment_ID), 0) + 1
    FROM Enrollment WITH (UPDLOCK, HOLDLOCK);

    -- Step 5: Reserve one available seat

    UPDATE Batch
    SET Available_Seats = Available_Seats - 1
    WHERE Batch_ID = @BatchID
      AND Available_Seats > 0;

    IF @@ROWCOUNT = 0
    BEGIN
        THROW 50004, 'No seats available in this batch.', 1;
    END;

    -- Step 6: Insert enrollment details

    INSERT INTO Enrollment
    (
        Enrollment_ID,
        Learner_ID,
        Batch_ID,
        Enrollment_Date,
        Status,
        completion_status,
        Course_ID
    )
    SELECT
        @NewEnrollmentID,
        @LearnerID,
        Batch_ID,
        GETDATE(),
        'Active',
        'In Progress',
        Course_ID
    FROM Batch
    WHERE Batch_ID = @BatchID;

    -- Step 7: Commit transaction

    COMMIT TRANSACTION;

    PRINT 'Enrollment successful.';
    PRINT 'New Enrollment ID: '
        + CAST(@NewEnrollmentID AS VARCHAR(10));

END TRY

BEGIN CATCH

    -- Step 8: Rollback if an error occurs

    IF @@TRANCOUNT > 0
    BEGIN
        ROLLBACK TRANSACTION;
    END;

    PRINT 'Enrollment failed.';
    PRINT ERROR_MESSAGE();

END CATCH;


-- Step 9: Verify the results

SELECT *
FROM Batch
WHERE Batch_ID = 401;

SELECT *
FROM Enrollment
WHERE Learner_ID = 104;
