--1)Learners with above-average assessment scores
SELECT
    L.Learner_ID,
    L.Learner_Name,
    A.Assessment_Name,
    A.Score
FROM Learner L
INNER JOIN Assessment_Score A
ON L.Learner_ID = A.Learner_ID
WHERE A.Score >
(
    SELECT AVG(Score)
    FROM Assessment_Score
);

--2)Courses with above-average enrollment
SELECT
    C.Course_ID,
    C.Course_Name
FROM Course C
WHERE
(
    SELECT COUNT(*)
    FROM Enrollment E
    WHERE E.Course_ID = C.Course_ID
)
>
(
    SELECT AVG(CAST(Course_Count AS DECIMAL(10,2)))
    FROM
    (
        SELECT COUNT(E2.Enrollment_ID) AS Course_Count
        FROM Course C2
        LEFT JOIN Enrollment E2
        ON C2.Course_ID = E2.Course_ID
        GROUP BY C2.Course_ID
    ) AS Average_Enrollment
);

--3. Learners with attendance above the average learner attendance
SELECT
    L.Learner_ID,
    L.Learner_Name
FROM Learner L
WHERE
(
    SELECT COUNT(*)
    FROM Attendance A
    WHERE A.Learner_ID = L.Learner_ID
)
>
(
    SELECT AVG(CAST(Attendance_Count AS DECIMAL(10,2)))
    FROM
    (
        SELECT COUNT(A2.Learner_ID) AS Attendance_Count
        FROM Learner L2
        LEFT JOIN Attendance A2
        ON L2.Learner_ID = A2.Learner_ID
        GROUP BY L2.Learner_ID
    ) AS Average_Attendance
);