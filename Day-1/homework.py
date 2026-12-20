#select learner by course

learners = [
    {"id": 101, "name": "Amit", "course": "Python"},
    {"id": 102, "name": "Neha", "course": "Java"},
    {"id": 103, "name": "Raj", "course": "Python"},
    {"id": 104, "name": "Priya", "course": "SQL"},
    {"id": 105, "name": "Karan", "course": "Python"}
]

def search_by_course(learners, course_name):
    result = []
    for learner in learners:
        if learner["course"] == course_name:
            result.append(learner)

    return result

print("Serach by course:")
print(search_by_course(learners, "Python"))

#order learner by score

learners = [
    {"id": 101, "name": "Amit", "score": 75},
    {"id": 102, "name": "Neha", "score": 92},
    {"id": 103, "name": "Raj", "score": 68},
    {"id": 104, "name": "Priya", "score": 85},
    {"id": 105, "name": "Karan", "score": 92}
]


def sort_by_score(learners):
    result = learners.copy()
    for i in range(1, len(result)):
        key = result[i]
        j = i - 1
        while j >= 0 and result[j]["score"] < key["score"]:

            result[j + 1] = result[j]
            j -= 1
        result[j + 1] = key

    return result

sorted_learners = sort_by_score(learners)
print("Order by score")
for learner in sorted_learners:
    print(learner)

#find a duplicate 

enrollments = [
    (101, "Python"),
    (102, "Java"),
    (103, "Python"),
    (101, "Python"),
    (104, "SQL"),
    (102, "Java"),
    (105, "Python")
]


def find_duplicate_enrollments(enrollments):

    seen = set()
    duplicate_seen = set()
    duplicates = []

    for enrollment in enrollments:
        if enrollment in seen:

            if enrollment not in duplicate_seen:

                duplicates.append(enrollment)
                duplicate_seen.add(enrollment)
        else:
            seen.add(enrollment)
    return duplicates

print("Duplicate found:")
print(find_duplicate_enrollments(enrollments))

#calculate attendance

attendance = [
    {"id": 101, "name": "Amit", "present": 18, "total": 20},
    {"id": 102, "name": "Neha", "present": 15, "total": 20},
    {"id": 103, "name": "Raj", "present": 20, "total": 20},
    {"id": 104, "name": "Priya", "present": 12, "total": 20}
]


def calculate_attendance_percentage(attendance):

    result = {}

    for learner in attendance:

        name = learner["name"]
        present = learner["present"]
        total = learner["total"]

        if total == 0:
            percentage = 0

        else:
            percentage = (present / total) * 100

        result[name] = percentage

    return result

print("Attendance :")
print(calculate_attendance_percentage(attendance))

#find top two learners

learners = [
    {"id": 101, "name": "Amit", "score": 75},
    {"id": 102, "name": "Neha", "score": 92},
    {"id": 103, "name": "Raj", "score": 68},
    {"id": 104, "name": "Priya", "score": 85},
    {"id": 105, "name": "Karan", "score": 88}
]


def find_top_two(learners):

    first = None
    second = None

    for learner in learners:
        if first is None or learner["score"] > first["score"]:
            second = first
            first = learner
        elif second is None or learner["score"] > second["score"]:
            second = learner
    result = []

    if first is not None:
        result.append(first)

    if second is not None:
        result.append(second)

    return result

print("Find top two learners :")
print(find_top_two(learners))




