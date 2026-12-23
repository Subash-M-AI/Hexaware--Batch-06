
// Q1. Insert these sample documents if they are not already present.

db.learner_feedback.insertMany([
    {
        learner_id: 101,
        learner_name: "Amit",
        course: "Python",
        rating: 5
    },
    {
        learner_id: 102,
        learner_name: "Bhavi",
        course: "Java",
        rating: 4
    },
    {
        learner_id: 103,
        learner_name: "Ravi",
        course: "Python",
        rating: 3
    },
    {
        learner_id: 104,
        learner_name: "Neha",
        course: "Java",
        rating: 5
    }
]);


// Q2. Find all learners who gave a rating of 5 using $match.

db.learner_feedback.aggregate([
    {
        $match: {
            rating: 5
        }
    }
]);


// Q3. Calculate average rating course-wise using $group.

db.learner_feedback.aggregate([
    {
        $group: {
            _id: "$course",
            Average_Rating: {
                $avg: "$rating"
            }
        }
    }
]);


// Q4. Display feedback sorted by rating using $sort.

db.learner_feedback.aggregate([
    {
        $sort: {
            rating: 1
        }
    }
]);


// Q5. Display only learner name, course and rating using $project.

db.learner_feedback.aggregate([
    {
        $project: {
            _id: 0,
            learner_name: 1,
            course: 1,
            rating: 1
        }
    }
]);