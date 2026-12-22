USE TMS_Practice_Final;
Go
---- TASK 1:
Alter table Enrollment Add completion_status varchar(50);

INSERT INTO Enrollment
(Enrollment_ID, Learner_ID, Batch_ID, Enrollment_Date, Status, completion_status)
VALUES
(504, 104, 401, '2026-12-15', 'Active', 'Completed'),
(505, 105, 402, '2026-12-16', 'Active', 'In Progress');

UPDATE Enrollment
SET completion_status = 'Completed'
WHERE Enrollment_ID IN (501, 503);

UPDATE Enrollment
SET completion_status = 'In Progress'
WHERE Enrollment_ID = 502;
SELECT * FROM Enrollment;

SELECT TOP 5 C.Course_ID,C.Course_Name,COUNT(E.Enrollment_ID) AS completed_learners FROM Enrollment E 
INNER JOIN Batch B ON B.Batch_ID = E.Enrollment_ID INNER JOIN Course C ON Course_ID = B.Batch_ID Where completion_status ='Completed'
GROUP BY C.Course_ID,C.Course_Name ORDER BY cmpletion_status DESC;

---- TASK 2:
SELECT
    YEAR(Attendance_Date) AS Attendance_Year,
    MONTH(Attendance_Date) AS Attendance_Month,
    COUNT(*) AS Total_Sessions,
    SUM(CASE WHEN Status = 'Present' THEN 1 ELSE 0 END)
        AS Present_Sessions,
    CAST(
        100.0 * SUM(CASE WHEN Status = 'Present' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS Attendance_Percentage
FROM Attendance
GROUP BY
    YEAR(Attendance_Date),
    MONTH(Attendance_Date)
ORDER BY
    Attendance_Year,
    Attendance_Month;


---- TASK 3:

WITH TrainerLoad AS
(
    SELECT
        T.Trainer_ID,
        T.Trainer_Name,
        COUNT(B.Batch_ID) AS Total_Batches
    FROM Trainer T
    LEFT JOIN Batch B
        ON T.Trainer_ID = B.Trainer_ID
    GROUP BY T.Trainer_ID, T.Trainer_Name
)
SELECT *
FROM TrainerLoad
WHERE Total_Batches >
(
    SELECT AVG(CAST(Total_Batches AS DECIMAL(10,2)))
    FROM TrainerLoad
);