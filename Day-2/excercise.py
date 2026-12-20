"""Problem A: Find a pair

given sorted assessment scores:
scores = [10,20,30,40,50,60]

find whether any two scores add up to 70"""

def find_sum(scores,target):
    left=0
    right=len(scores)-1
    while left<right:
        total = scores[left]+scores[right]
        if total == target:
            print(left,right)
            left+=1
            right-=1
        elif total<target:
            left+=1
        else:
            right-=1
    return -1

scores = [10,20,30,40,50,60]
result = find_sum(scores,70)
if result != -1:
    print("There is no target")

"""Problem B: Remove duplicate
given a soreted learner ID list
ids=101,101,102,103,104,105]
create a function that returns the unique ids usng two pointer technique"""

"""def remove_duplicate(ids):
    duplicate = set()
    unique=set()
    for i in ids:
        if i not in duplicate:
            unique.add(i)
        else:
            duplicate.add(i)
    return unique

ids=[101,101,102,103,104,105]
print(remove_duplicate(ids))"""

#two pointer technique
def remove_duplicate(ids):
    seen = set()
    i = 0
    for j in range(len(ids)):
        if ids[j] not in seen:
            seen.add(ids[j])
            ids[i] = ids[j]
            i += 1
    return ids[:i]


ids=[101,101,102,103,104,105]
result = remove_duplicate(ids)

print(result)

            