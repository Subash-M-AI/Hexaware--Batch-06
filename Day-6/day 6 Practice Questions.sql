use TMS_Practice_Final;
Go

--upper course name
SELECT UPPER(Course_Name) AS Course_Name FROM Course;

-- course name length

SELECT Course_Name,LEN(Course_Name) AS Len_Course From Course;

--GST
SELECT Course_Name,Fee, Fee*0.18 AS Fee_GST From Course;

--Current Date and Time
SELECT GETDATE() AS Current_date_time;

-- Enroll ID with year and month
SELECT Enrollment_ID,YEAR(Enrollment_Date) AS enroll_year,MONTH(Enrollment_Date) AS enroll_month FROM Enrollment;

--count learner
SELECT COUNT(Learner_ID) AS number_of_learner FROM Learner;

--total and avg fee
SELECT SUM(Fee) AS tatol_fee, AVG(Fee) AS Avg_fee FROM Course;

--total enrollment
SELECT Batch_ID,COUNT(*) AS Total_Enrollment FROM Enrollment Group BY Batch_ID;

--more than one
SELECT Course_ID, COUNT(*) AS Total_Enrollments
FROM Batch
WHERE Batch_ID IN (
    SELECT Batch_ID
    FROM Enrollment
)
GROUP BY Course_ID
HAVING COUNT(*) > 1;

-- max and min course fee
SELECT MIN(Fee) AS minimum_fee, MAX(Fee) AS maximum_fee FROM Course;