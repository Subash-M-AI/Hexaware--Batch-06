learners = [
    {"id": 101, "name": "Amit", "course": "Python"},
    {"id": 102, "name": "Neha", "course": "Java"},
    {"id": 103, "name": "Raj", "course": "Python"},
    {"id": 104, "name": "Priya", "course": "SQL"}
]
#problem 1:
#find the learner by using id
def search_learner(learners, learner_id):
    for learner in learners:
        if learner["id"] == learner_id:
            return learner
    return None

print(search_learner(learners, 103))
print(search_learner(learners, 105))

#sorted learner by score
def sort_learner(learners):
    n = len(learners)
    if n==0:
        print("No learners to sort.")
        return
    for i in range(n-1):
        for j in range(0, n-i-1):
            if learners[j]["score"] < learners[j+1]["score"]:
                learners[j], learners[j+1] = learners[j+1], learners[j]
    return learners

learners=[
    {"id": 101, "name": "Amit", "score": 75},
    {"id": 102, "name": "Neha", "score": 92},
    {"id": 103, "name": "Raj", "score": 68},
    {"id": 104, "name": "Priya", "score": 85}
]
result = sort_learner(learners)
for i in result:
    print(i["name"],"-",i["score"])


#duplicate
enrollments = [
    (101, "Python"),
    (102, "Java"),
    (103, "Python"),
    (101, "Python"),
    (104, "SQL"),
    (102, "Java")
]

def find_duplicates(enrollments):
    seen = set()
    duplicates_seen= set()
    duplicate=[]
    for enroll in enrollments:
        if enroll in seen:
            if enroll not in duplicates_seen:
                duplicate.append(enroll)
                duplicates_seen.add(enroll)
        else:
            seen.add(enroll)
    return duplicate

result =find_duplicates(enrollments)
print(result)

#attendance total
def running_attendance(attendance):
    n = len(attendance)
    i=0
    while i<n-1:
        attendance[i+1] = attendance[i]+attendance[i+1]
        i+=1
    return attendance

daily_attendance = [20, 18, 22, 19, 21]
result = running_attendance(daily_attendance)
print(result)