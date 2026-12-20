"""Challenge 2: Duplicate Learner Detection
learner_ids = [101, 102, 103, 101, 104, 102, 105]
 
 
Task:
- Use a Set.
- Identify duplicate learner IDs.
- Do not use nested loops.
Expected output:
[101, 102]
"""

def find_duplicate(ids):
    seen=()
    duplicate = set()
    for id in ids:
        if id not in duplicate:
            seen.add(id)
        else:
            duplicate.add(id)
    return duplicate

ids = [101, 102, 103, 101, 104, 102, 105]
print(find_duplicate(ids))