def two_pointer(scores,target):
    left =0
    right = len(scores)-1
    while left<right:
        total = scores[left]+scores[right]
        if total == target:
            return left,right
        elif total<target:
            left+=1
        else:
            right-=1
    return -1

scores = [20,18,40,50]
result = two_pointer(scores,60)
if result != -1:
    print(result)
else:
    print("-1")