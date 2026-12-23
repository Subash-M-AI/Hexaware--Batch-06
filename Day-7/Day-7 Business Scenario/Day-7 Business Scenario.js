Microsoft Windows [Version 10.0.26300.10251]
(c) Microsoft Corporation. All rights reserved.

C:\Users\subas>mongosh
Current Mongosh Log ID: 6b2a683d93b89428023682d0
Connecting to:          mongodb://127.0.0.1:27017/?directConnection=true&serverSelectionTimeoutMS=2000&appName=mongosh+2.8.2
Using MongoDB:          8.2.1
Using Mongosh:          2.8.2
mongosh 2.14.4 is available for download: https://www.mongodb.com/try/download/shell

For mongosh info see: https://www.mongodb.com/docs/mongodb-shell/

------
   The server generated these startup warnings when booting
   2026-12-18T09:32:07.875+05:30: Access control is not enabled for the database. Read and write access to data and configuration is unrestricted
------

test> show dbs
TMS                  224.00 KiB
TMS_Practical        300.00 KiB
admin                 48.00 KiB
ai_ethics_platform    72.00 KiB
authdb                16.00 KiB
config                36.00 KiB
crackgd                8.00 KiB
diawise                1.25 MiB
diawise_ai           240.00 KiB
local                116.00 KiB
myDatabase3           40.00 KiB
mydb                 116.00 KiB
skilltwin            576.00 KiB
student_exam_system  164.00 KiB
test> use TMS_Practical
switched to db TMS_Practical
TMS_Practical> use TMS_DB

 db.learners.aggregate([
     {
         $lookup: {
             from: "enrollments",
           localField: "learner_id",
          foreignField: "learner_id",
            as: "enrollment_details"
        }
     },
     {
         $project: {
             _id: 0,
             learner_name: 1,
             enrollment_details: 1
         }
     }
 ]);
switched to db TMS_DB
TMS_DB> use TMS_Practical
switched to db TMS_Practical
TMS_Practical> db.learners.aggregate([
    {
         $lookup: {
             from: "enrollments",
             localField: "learner_id",
             foreignField: "learner_id",
             as: "enrollment_details"
         }
     },
     {
         $project: {
             _id: 0,
             learner_name: 1,
             enrollment_details: 1
         }
     }
 ]);
[
  {
    learner_name: 'Amit',
    enrollment_details: [
      {
        _id: ObjectId('6b28f785d2d4b439663682d6'),
        enrollment_id: 1,
        learner_id: 101,
        course_name: 'Python'
      },
      {
        _id: ObjectId('6b28f785d2d4b439663682d8'),
        enrollment_id: 3,
        learner_id: 101,
        course_name: 'SQL'
      }
    ]
  },
  {
    learner_name: 'Neha',
    enrollment_details: [
      {
        _id: ObjectId('6b28f785d2d4b439663682d7'),
        enrollment_id: 2,
        learner_id: 102,
        course_name: 'Java'
      }
    ]
  },
  { learner_name: 'Raj', enrollment_details: [] }
]
TMS_Practical> db.enrollments.aggregate([
     {
         $lookup: {
             from: "learners",
             localField: "learner_id",
             foreignField: "learner_id",
             as: "learner_details"
         }
     },
     {
         $unwind: "$learner_details"
     },
    {
        $project: {
             _id: 0,
             enrollment_id: 1,
             course_name: 1,
             learner_name: "$learner_details.learner_name"
         }
     }
 ]);
[
  { enrollment_id: 1, course_name: 'Python', learner_name: 'Amit' },
  { enrollment_id: 2, course_name: 'Java', learner_name: 'Neha' },
  { enrollment_id: 3, course_name: 'SQL', learner_name: 'Amit' }
]
TMS_Practical>