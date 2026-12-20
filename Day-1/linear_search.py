def linear_search(arr,target):
    for i in range(len(arr)):
        if arr[i]==target:
            return i
    return -1

numbers = [1,2,3,4,5,6,7,8,9]
target = 7
result = linear_search(numbers,target)
if result != -1:
    print("index of target :",result)
else:
    print("Element not present !")