# find the maximum element using recursion divide and conquer
def find_max(arr):
    if(len(arr)==1):
        return arr[0]

    mid = len(arr)//2
    l =find_max(arr[:mid])
    r =find_max(arr[mid:])
    return max(l,r)
arr =[1,2,3,4,5,3,9]
print(find_max(arr))


