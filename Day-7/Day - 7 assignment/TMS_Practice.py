# Day 7 - Task 1: Python Problem Solving

learners = [
    {"id": 101, "name": "Amit", "score": 85},
    {"id": 102, "name": "Bhavi", "score": 72},
    {"id": 103, "name": "Ravi", "score": 90},
    {"id": 104, "name": "Neha", "score": 65},
    {"id": 105, "name": "Karan", "score": 85}
]

#Search for learner ID 103 using Linear Search.
search_id = int(input("Enter search id :"))

for learner in learners:
    if learner["id"] == search_id:
        print("Learner Found!")
        print("ID:", learner["id"])
        print("Name:", learner["name"])
        print("Score:", learner["score"])
        break
    else:
        print("Learner not found !!!")
        break

#Sort learners by score in descending order.
sorted_learners = sorted(
    learners,
    key=lambda learner: learner["score"],
    reverse=True
)

print("\nLearners sorted by score:\n")
for learner in sorted_learners:
    print(learner)


#Find duplicate scores using a set.
seen = set()
duplicates = set()

for learner in learners:
    score = learner["score"]
    if score in seen:
        duplicates.add(score)
    else:
        seen.add(score)

print("\nDuplicate Scores:", duplicates)

#Calculate the average assessment score.
total = 0
for learner in learners:
    total = total + learner["score"]
average = total / len(learners)
print("\nAverage Assessment Score:", average)